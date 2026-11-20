package com.backend.dawwar.features.auth.exception;

public class OtpRateLimitExceededException extends RuntimeException {

    public OtpRateLimitExceededException(String message) {
        super(message);
    }
}
