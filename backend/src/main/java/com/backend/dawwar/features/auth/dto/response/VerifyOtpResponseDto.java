package com.backend.dawwar.features.auth.dto.response;

public record VerifyOtpResponseDto(String signupToken, long expiresInSeconds) {
}
