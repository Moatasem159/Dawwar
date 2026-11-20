package com.backend.dawwar.core.web;

import com.backend.dawwar.features.auth.entity.OtpProperties;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.MediaType;
import org.springframework.http.client.JdkClientHttpRequestFactory;
import org.springframework.web.client.RestClient;
import org.springframework.web.servlet.config.annotation.ApiVersionConfigurer;
import org.springframework.web.servlet.config.annotation.PathMatchConfigurer;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import java.net.http.HttpClient;

@Configuration
@RequiredArgsConstructor
public class WebConfig implements WebMvcConfigurer {
    private final OtpProperties otpProperties;
    @Override
    public void configureApiVersioning(ApiVersionConfigurer configurer) {
        configurer.useMediaTypeParameter(MediaType.parseMediaType("application/vnd.eazyapp+json"), "v")
                .addSupportedVersions("1.0","2.0","3.0").setDefaultVersion("1.0");
    }

    @Override
    public void configurePathMatch(PathMatchConfigurer configurer) {
        configurer.addPathPrefix("/api",_ -> true);
    }
//    @Bean
//    public RestClient otpSmsRestClient() {
//        // Pinned to HTTP/1.1: the JDK client's h2c upgrade against WireMock's
//        // Jetty server intermittently gets the stream reset (RST_STREAM).
//        HttpClient httpClient = HttpClient.newBuilder()
//                .version(HttpClient.Version.HTTP_1_1)
//                .build();
//
//        return RestClient.builder()
//                .baseUrl(otpProperties.sms().baseUrl())
//                .requestFactory(new JdkClientHttpRequestFactory(httpClient))
//                .build();
//    }
}