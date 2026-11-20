package com.backend.dawwar.features.auth.service.token;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.boot.context.properties.bind.DefaultValue;

import java.time.Duration;

@ConfigurationProperties(prefix = "token")
public record TokenProperties(
        @DefaultValue("15m")
        Duration accessTokenExpiry,
        @DefaultValue("45d") Duration refreshTokenExpiry,
        @DefaultValue("${JWT_SECRET}") String secret
) {
}
