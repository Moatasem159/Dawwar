package com.backend.dawwar.features.auth.dto.request;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;

public record VerifyOtpRequestDto(

        @Schema(description = "2-letter CLDR/ISO 3166-1 region code", example = "eg")
        @NotBlank
        @Pattern(regexp = "^[A-Z]{2}$", message = "must be a 2-letter CLDR/ISO 3166-1 region code, e.g. EG")
        String countryCode,

        @Schema(description = "Phone number as typed by the user, without the country calling code",
                example = "01111111111")
        @NotBlank(message = "validation.phone.required")
        @Pattern(regexp = "^[0-9+()\\-\\s]{4,20}$", message = "validation.phone.invalid")
        String phoneNumber,

        @Schema(description = "The 6-digit verification code issued for this phone number", example = "123456")
        @NotBlank
        @Pattern(regexp = "^\\d{6}$", message = "must be a 6-digit code")
        String otp

) {
}