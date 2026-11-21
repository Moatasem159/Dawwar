package com.backend.dawwar.features.auth.exception;

import com.backend.dawwar.core.exception.ApiError;
import com.backend.dawwar.core.l10n.MessageService;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.context.MessageSource;
import org.springframework.core.Ordered;
import org.springframework.core.annotation.Order;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import java.util.Locale;
import java.util.Map;
@Order(Ordered.HIGHEST_PRECEDENCE)
@RestControllerAdvice(name = "authExceptionHandler")
@RequiredArgsConstructor
public class AuthExceptionHandler {
    private final MessageService messageService;

    @ExceptionHandler(InvalidRegionWithPhoneNumberException.class)
    public ResponseEntity<ApiError> handleInvalidRegionWithPhoneNumberException(InvalidRegionWithPhoneNumberException exception) {

        return buildErrorResponse(
                HttpStatus.BAD_REQUEST,
                messageService.get(exception.getMessage(), exception.countryCode),
                null
        );
    }
    private ResponseEntity<ApiError> buildErrorResponse(
            HttpStatus status,
            String message,
            Map<String, String> validationErrors
    ) {
        ApiError response = new ApiError(status.value(), message, validationErrors);
        return ResponseEntity
                .status(status)
                .body(response);
    }

}
