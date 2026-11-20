package com.backend.dawwar.features.auth.dto.request;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record RefreshTokenRequestDto(
        @Schema(description = "Refresh token from the most recent login or refresh")
        @NotBlank(message = "{validation.refresh-token.required}")
        @Size(max = 128)
        String refreshToken
) {
}