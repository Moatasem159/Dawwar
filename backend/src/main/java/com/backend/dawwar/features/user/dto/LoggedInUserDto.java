package com.backend.dawwar.features.user.dto;
public record LoggedInUserDto(
        String phoneNumber,
        String countryCode,
        String displayName
) {
}
