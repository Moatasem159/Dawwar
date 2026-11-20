package com.backend.dawwar.features.auth.dto.request;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;

public record SendOtpRequestDto(
        @Schema(description = "2-letter CLDR/ISO 3166-1 region code", example = "EG")
        @NotBlank
        @Pattern(regexp = "^[A-Z]{2}$", message = "must be a 2-letter CLDR/ISO 3166-1 region code, e.g. EG")
        String countryCode,
        @Schema(description = "Phone number as typed by the user, without the country calling code",
                example = "501234567")
        @NotBlank(message = "{validation.phone.required}")
        @Pattern(
                regexp = "^\\+[1-9]\\d{7,14}$",
                message = "{validation.phone.invalid}"
        )
        String phoneNumber
) {
}