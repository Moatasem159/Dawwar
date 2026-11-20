package com.backend.dawwar.features.auth.service.otp;

import com.backend.dawwar.features.auth.dto.request.VerifyOtpRequestDto;

public interface IOtpService {

     long sendOtp(String phoneNumber, String countryCode, String e164PhoneNumber);

    void verifyOtp(String phoneNumber, String countryCode, String otp);
     void redeemOtp(String countryCode, String phoneNumber, String otp);
}
