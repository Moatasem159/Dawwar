package com.backend.dawwar.features.auth.service;

public interface IOtpService {

    void requestOtp(String phoneNumber);

    boolean verifyOtp(String phoneNumber, String otp);
}
