package com.backend.dawwar.features.user.dto;

import java.util.Optional;

public record UserDto(String phoneNumber, String countryCode,Optional<String> displayName, Optional<String> email) {
}
