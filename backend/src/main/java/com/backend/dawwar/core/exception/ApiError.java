package com.backend.dawwar.core.exception;

import java.util.Map;

public record ApiError(
        int status,
        String message,
        Map<String, String> validationErrors
) {
}
