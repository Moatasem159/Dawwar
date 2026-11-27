package com.backend.dawwar.features.auth.service;


import com.backend.dawwar.features.auth.dto.request.RefreshTokenRequestDto;
import com.backend.dawwar.features.auth.dto.request.RequestOtpRequestDto;
import com.backend.dawwar.features.auth.dto.request.VerifyOtpRequestDto;
import com.backend.dawwar.features.auth.dto.response.SendOtpResponseDto;
import com.backend.dawwar.features.auth.dto.response.VerifyOtpResponseDto;
import com.backend.dawwar.features.user.dto.CreateUserRequestDto;
import com.backend.dawwar.features.user.dto.LoggedInUserDto;

public interface IAuthService {

    SendOtpResponseDto login(RequestOtpRequestDto request);

    VerifyOtpResponseDto verifyOtp(VerifyOtpRequestDto request);

    LoggedInUserDto createUser(CreateUserRequestDto user);

    void logout(RefreshTokenRequestDto request);
}