package com.backend.dawwar.core.exception;
import com.backend.dawwar.core.l10n.MessageService;
import lombok.RequiredArgsConstructor;
import org.springframework.core.annotation.Order;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import java.util.LinkedHashMap;
import java.util.Map;
@Order()
@RestControllerAdvice(name = "globalExceptionHandler")
@RequiredArgsConstructor
public class GlobalExceptionHandler {
    private final MessageService messageService;

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ApiError> handleValidationException(MethodArgumentNotValidException exception) {
        Map<String, String> validationErrors = new LinkedHashMap<>();
        exception.getBindingResult().getFieldErrors().forEach(error ->
                validationErrors.putIfAbsent(error.getField(), messageService.get(error)));
        return buildErrorResponse(
                HttpStatus.BAD_REQUEST,
                messageService.get("error.validation"),
                validationErrors
        );
    }
    @ExceptionHandler(RuntimeException.class)
    public ResponseEntity<ApiError> handleRunTimeException(RuntimeException exception) {
        return buildErrorResponse(
                HttpStatus.NOT_ACCEPTABLE,
                messageService.get(exception.getMessage()),
                null
        );
    }
    @ExceptionHandler(Exception.class)
    public ResponseEntity<ApiError> handleGeneralException(Exception exception) {
        return buildErrorResponse(
                HttpStatus.INTERNAL_SERVER_ERROR,
                exception.getMessage(),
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
