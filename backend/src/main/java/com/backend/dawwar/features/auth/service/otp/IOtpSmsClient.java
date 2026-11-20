package com.backend.dawwar.features.auth.service.otp;

import org.springframework.stereotype.Service;

@Service
public interface IOtpSmsClient {

    void sendOtp(String phoneNumber, String otp);
}
