package com.backend.dawwar.features.auth.service.otp;


import java.time.Instant;

import com.backend.dawwar.core.util.TransactionLocks;
import com.backend.dawwar.features.auth.entity.OtpProperties;
import com.backend.dawwar.features.auth.entity.OtpVerification;
import com.backend.dawwar.features.auth.exception.OtpGenerationRateLimitExceededException;
import com.backend.dawwar.features.auth.repository.OtpVerificationRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * The limit on how often a code can be requested for a phone number: a cooldown between requests and
 * a maximum per window.
 */
@Service
@RequiredArgsConstructor
public class OtpRequestLimiter {

    /** Stored in place of a code's hash until the code has been issued; no code can ever match it. */
    static final String NOT_ISSUED = "not-issued";

    private final OtpVerificationRepository otpVerificationRepository;
    private final TransactionLocks transactionLocks;
    private final OtpProperties otpProperties;

    /**
     * Checks the limits and records the request, as one step that can't interleave with another
     * request for the same phone number. The row is created before the code is issued (issuing may
     * mean sending an SMS, which is slow): checking first and recording afterward would let any
     * number of simultaneous requests through. Until {@code activate} fills it in, the row has no
     * usable code and is already expired.
     *
     * @throws OtpGenerationRateLimitExceededException if a limit is hit; nothing is recorded
     */
    @Transactional
    public OtpVerification reserve(String countryCode, String phoneNumber, Instant now) {
        transactionLocks.lock("otp:" + countryCode + ":" + phoneNumber);

        OtpProperties.Generation generation = otpProperties.generation();
        otpVerificationRepository.findFirstByCountryCodeAndPhoneNumberOrderByCreatedAtDesc(countryCode, phoneNumber)
                .ifPresent(latest -> {
                    if (latest.getCreatedAt() != null
                            && latest.getCreatedAt().isAfter(now.minus(generation.cooldown()))) {
                        throw new OtpGenerationRateLimitExceededException("auth.otp.cooldown");
                    }
                });
        long recentCount = otpVerificationRepository.countByCountryCodeAndPhoneNumberAndCreatedAtAfter(
                countryCode, phoneNumber, now.minus(generation.window()));
        if (recentCount >= generation.maxPerWindow()) {
            throw new OtpGenerationRateLimitExceededException("auth.otp.requestLimitExceeded");
        }

        return otpVerificationRepository.save(OtpVerification.builder()
                .countryCode(countryCode)
                .phoneNumber(phoneNumber)
                .otpHash(NOT_ISSUED)
                .expiresAt(now)
                .attemptCount(0)
                .createdAt(now)
                .build());
    }

    /** Removes a reservation whose code could not be issued, so it doesn't count against the limits. */
    @Transactional
    public void release(OtpVerification reservation) {
        otpVerificationRepository.deleteById(reservation.getId());
    }
}
