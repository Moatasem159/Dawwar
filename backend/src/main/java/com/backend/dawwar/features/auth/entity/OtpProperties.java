package com.backend.dawwar.features.auth.entity;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.boot.context.properties.bind.DefaultValue;
import org.springframework.context.annotation.Configuration;

import java.time.Duration;

@ConfigurationProperties(prefix = "otp")
public record OtpProperties(
        @DefaultValue("6") int length,
        @DefaultValue("3m") Duration expiry,
        @DefaultValue("5") int maxAttempts,
        @DefaultValue("${OTP_PEPPER}") String pepper,
        Sms sms,
        Generation generation
) {

    public record Sms(String baseUrl, String sendPath, String apiKey) {
    }

    public record Generation(
            @DefaultValue("3m") Duration cooldown,
            @DefaultValue("5") int maxPerWindow,
            @DefaultValue("1h") Duration window
    ) {
    }
}