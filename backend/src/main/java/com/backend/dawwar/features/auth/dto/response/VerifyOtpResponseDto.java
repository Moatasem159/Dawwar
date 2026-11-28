package com.backend.dawwar.features.auth.dto.response;
import com.backend.dawwar.features.user.dto.LoggedInUserDto;
import io.swagger.v3.oas.annotations.media.Schema;
public record VerifyOtpResponseDto(
        @Schema(description = "User logged in tokens")
        TokenResponseDto tokens,
        @Schema(description = "User logged in data")
        LoggedInUserDto userData
) {
}
