package com.backend.dawwar.features.auth.service;

import org.springframework.stereotype.Service;

@Service
public interface SmsService {

    void sendOtp(String phoneNumber, String otp);
}
