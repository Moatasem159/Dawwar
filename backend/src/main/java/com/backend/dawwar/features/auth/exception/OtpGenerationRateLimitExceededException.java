package com.backend.dawwar.features.auth.exception;

public class OtpGenerationRateLimitExceededException extends RuntimeException {

    public OtpGenerationRateLimitExceededException(String message) {
        super(message);
    }
}
