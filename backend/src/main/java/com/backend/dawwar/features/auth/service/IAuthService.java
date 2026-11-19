package com.backend.dawwar.features.auth.service;


import com.backend.dawwar.features.auth.dto.response.AuthResponse;
import com.backend.dawwar.features.auth.dto.response.OtpResponse;

public interface IAuthService {

    OtpResponse requestOtp(String phoneNumber);

    AuthResponse verifyOtp(String phoneNumber, String otp);
}