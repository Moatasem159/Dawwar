package com.backend.dawwar.features.auth.service.otp;
public interface IOtpService {
     long sendOtp(String phoneNumber, String countryCode, String e164PhoneNumber);
    void verifyOtp(String phoneNumber, String countryCode, String otp);
}
