package com.backend.dawwar.features.auth.dto.response;
import com.backend.dawwar.features.user.dto.UserDto;
import io.swagger.v3.oas.annotations.media.Schema;
public record VerifyOtpResponseDto(
        @Schema(description = "Check if new user login or existing user.")
        boolean isNewUser,
        @Schema(description = "Single-use token. Store it securely on the device.")
        String refreshToken,
        @Schema(description = "JWT to send as \"Authorization: Bearer <token>\"")
        String accessToken,
        @Schema(description = "User logged in data")
        UserDto user
) {
}
