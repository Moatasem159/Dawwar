package com.backend.dawwar.core.security;

import com.backend.dawwar.core.exception.ApiError;
import com.backend.dawwar.core.l10n.MessageService;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.jspecify.annotations.NonNull;
import org.springframework.context.MessageSource;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.web.access.AccessDeniedHandler;
import tools.jackson.databind.ObjectMapper;

import java.io.IOException;

@Component
@RequiredArgsConstructor
public class RestAccessDeniedHandler implements AccessDeniedHandler {

    private final ObjectMapper objectMapper;
    private final MessageService messageService;

    @Override
    public void handle(
            @NonNull HttpServletRequest request,
            HttpServletResponse response,
            @NonNull AccessDeniedException exception
    ) throws IOException, ServletException {
        String message = messageService.get("access-denied");
        ApiError apiError = new ApiError(
                HttpStatus.FORBIDDEN.value(),
                message,
                null
        );
        objectMapper.writeValue(
                response.getOutputStream(),
                apiError
        );
    }
}
