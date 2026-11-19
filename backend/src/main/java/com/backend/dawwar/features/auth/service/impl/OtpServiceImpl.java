package com.backend.dawwar.features.auth.service.impl;
import com.backend.dawwar.features.auth.entity.OtpChallenge;
import com.backend.dawwar.features.auth.repository.OtpChallengeRepository;
import com.backend.dawwar.features.auth.service.IOtpService;
import com.backend.dawwar.features.auth.service.SmsService;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.HexFormat;


@Service
@RequiredArgsConstructor
public class OtpServiceImpl  implements IOtpService {

    private static final SecureRandom SECURE_RANDOM = new SecureRandom();

    private static final String HMAC_ALGORITHM = "HmacSHA256";

    private final OtpChallengeRepository otpRepository;
    private final SmsService smsService;

    @Value("${security.otp.expiration-seconds}")
    private  int expirationSeconds;
    @Value("${security.otp.resend-cooldown-seconds}")
    private  int resendCooldownSeconds;
    @Value("${security.otp.max-attempts}")
    private  int maxAttempts;
    @Value("${OTP_PEPPER}")
    private  byte[] pepper;


    @Override
    @Transactional
    public void  requestOtp(String phoneNumber) {

        Instant now = Instant.now();

        // Enforce resend cooldown.
        otpRepository.findTopByPhoneNumberOrderByCreatedAtDesc(phoneNumber)
                .ifPresent(lastChallenge -> {

                    Instant nextAllowedTime = lastChallenge.getCreatedAt()
                            .plus(resendCooldownSeconds, ChronoUnit.SECONDS);

                    if (now.isBefore(nextAllowedTime)) {
                        throw new ResponseStatusException(
                                HttpStatus.TOO_MANY_REQUESTS,
                                "Please wait before requesting another OTP"
                        );
                    }
                });

        String otp = generateOtp();

        String otpHash = hashOtp(phoneNumber, otp);

        Instant expiresAt = now.plus(
                expirationSeconds,
                ChronoUnit.SECONDS
        );

        OtpChallenge challenge = new OtpChallenge();
        challenge.setPhoneNumber(phoneNumber);
        challenge.setOtpHash(otpHash);
        challenge.setExpiresAt(expiresAt);
        otpRepository.save(challenge);
        // Development implementation logs the OTP.
        smsService.sendOtp(phoneNumber, otp);
    }

    @Override
    @Transactional
    public boolean verifyOtp(String phoneNumber, String otp) {

        OtpChallenge challenge = otpRepository
                .findTopByPhoneNumberOrderByCreatedAtDesc(phoneNumber)
                .orElse(null);

        if (challenge == null
                || challenge.isVerified()
                || challenge.isExpired()
                || challenge.getAttempts() >= maxAttempts) {
            return false;
        }

        String suppliedHash = hashOtp(phoneNumber, otp);

        boolean matches = MessageDigest.isEqual(
                suppliedHash.getBytes(StandardCharsets.UTF_8),
                challenge.getOtpHash().getBytes(StandardCharsets.UTF_8)
        );

        if (!matches) {
            challenge.incrementAttempts();
            otpRepository.save(challenge);
            return false;
        }

        challenge.markVerified();
        otpRepository.save(challenge);

        return true;
    }

    private String generateOtp() {

        int value = SECURE_RANDOM.nextInt(1_000_000);

        return "%06d".formatted(value);
    }

    private String hashOtp(String phoneNumber, String otp) {

        try {
            Mac mac = Mac.getInstance(HMAC_ALGORITHM);

            SecretKeySpec key = new SecretKeySpec(
                    pepper,
                    HMAC_ALGORITHM
            );

            mac.init(key);

            // Bind the OTP to the phone number.
            byte[] input = (phoneNumber + ":" + otp)
                    .getBytes(StandardCharsets.UTF_8);

            byte[] hash = mac.doFinal(input);

            return HexFormat.of().formatHex(hash);

        } catch (Exception exception) {
            throw new IllegalStateException(
                    "Could not hash OTP",
                    exception
            );
        }
    }
}
