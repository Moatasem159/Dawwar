package com.backend.dawwar.features.auth.service;


import com.backend.dawwar.features.auth.dto.request.SendOtpRequestDto;
import com.backend.dawwar.features.auth.dto.request.VerifyOtpRequestDto;
import com.backend.dawwar.features.auth.dto.response.TokenResponseDto;
import com.backend.dawwar.features.auth.dto.response.SendOtpResponseDto;

public interface IAuthService {

    SendOtpResponseDto requestOtp(SendOtpRequestDto request);

    TokenResponseDto verifyOtp(VerifyOtpRequestDto request);
}