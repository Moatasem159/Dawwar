package com.backend.dawwar.features.auth.service.otp;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;

/**
 * Stand-in used until a real OTP provider is integrated: every phone number gets the same code and
 * nothing is sent. Let's test accounts be created without an SMS provider.
 *
 * <p>This means phone numbers are NOT verified: anyone who knows the code can sign up with any
 * number. Switch to a real provider ({@code otp.provider=sms}) before real users sign up;
 */
@Slf4j
@Component
@ConditionalOnProperty(name = "otp.provider", havingValue = "fixed", matchIfMissing = true)
public class FixedOtpProvider implements IOtpProvider {

    public static final String CODE = "123456";

    public FixedOtpProvider() {
        log.warn("OTP provider is 'fixed': every phone number gets the same code and no SMS is sent. "
                + "Phone numbers are not verified. Set otp.provider=sms once an SMS provider is integrated.");
    }

    @Override
    public String issue(String e164PhoneNumber) {
        return CODE;
    }
}