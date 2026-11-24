package com.backend.dawwar.features.auth.service;


import com.backend.dawwar.features.auth.dto.request.RefreshTokenRequestDto;
import com.backend.dawwar.features.auth.dto.request.RequestOtpRequestDto;
import com.backend.dawwar.features.auth.dto.request.VerifyOtpRequestDto;
import com.backend.dawwar.features.auth.dto.response.SendOtpResponseDto;
import com.backend.dawwar.features.auth.dto.response.VerifyOtpResponseDto;

public interface IAuthService {

    SendOtpResponseDto login(RequestOtpRequestDto request);

    VerifyOtpResponseDto verifyOtp(VerifyOtpRequestDto request);

    void logout(RefreshTokenRequestDto request);
}