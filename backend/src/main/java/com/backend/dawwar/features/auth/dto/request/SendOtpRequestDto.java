package com.backend.dawwar.features.auth.dto.request;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;

public record SendOtpRequestDto(

        @Schema(
                description = "2-letter CLDR/ISO 3166-1 region code",
                example = "EG"
        )
        @NotBlank(message = "{validation.country-code.required}")
        @Pattern(
                regexp = "^[A-Z]{2}$",
                message = "{validation.country-code.invalid}"
        )
        String countryCode,

        @Schema(
                description = "Phone number as typed by the user, without the country calling code",
                example = "01115487956"
        )
        @NotBlank(message = "{validation.phone.required}")
        @Pattern( regexp = "^[0-9](?:[0-9 ()-]*[0-9]){6,14}$", message = "{validation.phone.invalid}")
        String phoneNumber
) {
}