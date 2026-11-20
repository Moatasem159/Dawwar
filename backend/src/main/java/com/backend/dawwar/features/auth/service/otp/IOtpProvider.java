package com.backend.dawwar.features.auth.service.otp;

/**
 * Issues one-time codes for phone verification. Which implementation is used is chosen by the
 * {@code otp.provider} property: {@code fixed} ({@link FixedOtpProvider}) or {@code sms}
 * ({@link SmsOtpProvider}).
 */
public interface IOtpProvider {

    /**
     * Issues a code for the phone number and gets it to its owner by whatever means the provider uses.
     *
     * @return the code, so the caller can store its hash and later check what the user submits
     */
    String issue(String e164PhoneNumber);
}
