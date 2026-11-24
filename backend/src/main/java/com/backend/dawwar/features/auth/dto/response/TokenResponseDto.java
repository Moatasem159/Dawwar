package com.backend.dawwar.features.auth.dto.response;

import io.swagger.v3.oas.annotations.media.Schema;

import java.time.Duration;

public record TokenResponseDto(
        @Schema(description = "JWT Authorization Bearer token")
        String accessToken,

        @Schema(description = "Seconds until the access token expires", example = "900")
        Duration accessTokenExpiresIn,

        @Schema(description = "Single-use token for refresh. Store it securely on the device.")
        String refreshToken,

        @Schema(description = "Seconds until the refresh token expires", example = "2592000")
        Duration refreshTokenExpiresIn
) {
}