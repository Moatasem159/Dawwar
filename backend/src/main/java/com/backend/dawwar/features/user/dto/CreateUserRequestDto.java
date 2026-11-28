package com.backend.dawwar.features.user.dto;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

public record CreateUserRequestDto(
        @Schema(description = "2-letter CLDR/ISO 3166-1 region code", example = "eg")
        @NotBlank
        @Pattern(regexp = "^[A-Z]{2}$", message = "{country-code.invalid}")
        String countryCode,
        @Schema(description = "Phone number as typed by the user, without the country calling code",
                example = "01111111111")
        @NotBlank(message = "{phone.required}")
        @Pattern(regexp = "^[0-9](?:[0-9 ()-]*[0-9]){6,14}$", message = "{validation.phone.invalid}")
        String phoneNumber,
        @NotBlank(message = "{name.required}")
        @Size(min = 4, max = 50, message = "{name.invalidLength}")
        @Pattern(regexp = "^[\\u0621-\\u0652\\u0670a-zA-Z]+(?:[ '\\u2019-][\\u0621-\\u0652\\u0670a-zA-Z]+)*$",
                message = "{name.invalidCharacters}")
        String name,
        @Email(message = "{email.invalid}")
        String email) {
}
