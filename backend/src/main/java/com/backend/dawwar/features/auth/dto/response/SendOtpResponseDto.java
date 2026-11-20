package com.backend.dawwar.features.auth.dto.response;

import io.swagger.v3.oas.annotations.media.Schema;

public record SendOtpResponseDto(
        String message,
        @Schema(description = "How long the OTP is valid for, in seconds", example = "300")
        long expiresInSeconds
) {
}
