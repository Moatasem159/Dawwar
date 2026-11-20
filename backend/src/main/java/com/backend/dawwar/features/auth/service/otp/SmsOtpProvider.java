package com.backend.dawwar.features.auth.service.otp;

import com.backend.dawwar.features.auth.entity.OtpProperties;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;

import java.security.SecureRandom;

/** Generates a random code of {@code otp.length} digits and sends it by SMS. */
@Component
@ConditionalOnProperty(name = "otp.provider", havingValue = "sms")
@RequiredArgsConstructor
public class SmsOtpProvider implements IOtpProvider {

    private static final SecureRandom SECURE_RANDOM = new SecureRandom();
    private final OtpProperties otpProperties;
    private final IOtpSmsClient otpSmsClient;


    @Override
    public String issue(String e164PhoneNumber) {
        String otp = generateOtp();
        otpSmsClient.sendOtp(e164PhoneNumber, otp);
        return otp;
    }

    private String generateOtp() {
        int bound = (int) Math.pow(10, otpProperties.length());
        int value = SECURE_RANDOM.nextInt(bound);
        return "%06d".formatted(value);
    }
}
