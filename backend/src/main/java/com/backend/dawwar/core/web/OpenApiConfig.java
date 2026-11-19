package com.backend.dawwar.core.web;

import org.springdoc.core.models.GroupedOpenApi;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenApiConfig {

    @Bean
    public GroupedOpenApi dawwarV1() {
        return GroupedOpenApi.builder()
                .group("API 1.0")
                .packagesToScan(
                        "com.backend.dawwar.features.auth.controller.v1"
                )
                .build();
    }
}
