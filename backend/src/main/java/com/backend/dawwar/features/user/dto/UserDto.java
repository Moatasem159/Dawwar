package com.backend.dawwar.features.user.dto;

import java.util.Optional;

public record UserDto(
        String phoneNumber,
        Optional<String> displayName
        ) {
}
