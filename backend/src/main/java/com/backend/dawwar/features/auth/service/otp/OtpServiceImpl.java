package com.backend.dawwar.features.auth.service.otp;
import com.backend.dawwar.features.auth.entity.OtpProperties;
import com.backend.dawwar.features.auth.entity.OtpVerification;
import com.backend.dawwar.features.auth.exception.InvalidOtpException;
import com.backend.dawwar.features.auth.exception.OtpRateLimitExceededException;
import com.backend.dawwar.features.auth.repository.OtpVerificationRepository;
import io.jsonwebtoken.io.Decoders;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.time.Instant;
import java.util.HexFormat;
import java.util.Optional;


@Service
@RequiredArgsConstructor
public class OtpServiceImpl implements IOtpService {
    private static final String HMAC_ALGORITHM = "HmacSHA256";
    private final OtpVerificationRepository otpRepository;
    private final OtpRequestLimiter otpRequestLimiter;
    private final IOtpProvider otpProvider;
    private final OtpProperties otpProperties;
    @Override
    @Transactional
    public long sendOtp(String phoneNumber, String countryCode, String e164PhoneNumber) {
        Instant now = Instant.now();
        OtpVerification reservation = otpRequestLimiter.reserve(countryCode, phoneNumber, now);
        String otp;
        try {
            otp = otpProvider.issue(e164PhoneNumber);
        } catch (RuntimeException e) {
            otpRequestLimiter.release(reservation);
            throw e;
        }
        String otpHash = hashOtp(phoneNumber, otp);
        Instant expiresAt = now.plus(otpProperties.expiry());
        otpRepository.activate(reservation.getId(), otpHash, expiresAt, now);
        return otpProperties.expiry().toSeconds();
    }
    @Override
    @Transactional
    public void verifyOtp(String phoneNumber, String countryCode, String otp) {
        OtpVerification otpVerification = latestFor(countryCode, phoneNumber)
                .orElseThrow(() -> new InvalidOtpException("auth.otp.noRequestOtp"));
        Instant now = Instant.now();
        if (otpVerification.isExpired(now)) {
            throw new InvalidOtpException("auth.otp.expired");
        }
        if (otpRepository.takeAttempt(otpVerification.getId(), otpProperties.maxAttempts(), now) == 0) {
            throw new OtpRateLimitExceededException("auth.otp.attemptLimitExceeded");
        }
        String suppliedHash = hashOtp(phoneNumber, otp);
        boolean matches = MessageDigest.isEqual(
                suppliedHash.getBytes(StandardCharsets.UTF_8),
                otpVerification.getOtpHash().getBytes(StandardCharsets.UTF_8)
        );
        if (!matches) {
            throw new InvalidOtpException("auth.otp.invalid");
        }
        otpRepository.markVerified(otpVerification.getId(), now);
    }
    public void redeemOtp(String countryCode, String phoneNumber, String otp) {
        OtpVerification otpVerification = latestFor(countryCode, phoneNumber)
                .orElseThrow(() -> new InvalidOtpException("auth.otp.noRequestOtp"));

        Instant now = Instant.now();

        if (otpVerification.isExpired(now)) {
            throw new InvalidOtpException("auth.otp.invalid");
        }
        if (otpRepository.takeAttempt(otpVerification.getId(), otpProperties.maxAttempts(), now) == 0) {
            throw new OtpRateLimitExceededException("auth.otp.attemptLimitExceeded");
        }
        String suppliedHash = hashOtp(phoneNumber, otp);
        boolean matches = MessageDigest.isEqual(
                suppliedHash.getBytes(StandardCharsets.UTF_8),
                otpVerification.getOtpHash().getBytes(StandardCharsets.UTF_8)
        );
        if (!matches) {
            throw new InvalidOtpException("auth.otp.invalid");
        }
        if (otpRepository.spend(otpVerification.getId(), now) == 0) {
            throw new InvalidOtpException("auth.otp.used");
        }
    }


    private Optional<OtpVerification> latestFor(String countryCode, String phoneNumber) {
        return otpRepository.findFirstByCountryCodeAndPhoneNumberOrderByCreatedAtDesc(
                countryCode, phoneNumber);
    }

    private String hashOtp(String phoneNumber, String otp) {
        try {
            Mac mac = Mac.getInstance(HMAC_ALGORITHM);
            SecretKeySpec key = new SecretKeySpec(
                    Decoders.BASE64.decode(otpProperties.pepper()),
                    HMAC_ALGORITHM
            );
            mac.init(key);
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
