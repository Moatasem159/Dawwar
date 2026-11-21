package com.backend.dawwar.features.auth.dto.response;

import io.swagger.v3.oas.annotations.media.Schema;

public record TokenResponseDto(
        @Schema(description = "Single-use token. Store it securely on the device.")
        String refreshToken,
        @Schema(description = "JWT to send as \"Authorization: Bearer <token>\"")
        String accessToken
) {
}