package com.backend.dawwar.features.auth.controller;


import com.backend.dawwar.features.auth.dto.request.RefreshTokenRequestDto;
import com.backend.dawwar.features.auth.dto.response.AuthResponse;
import com.backend.dawwar.features.auth.service.RefreshTokenService;
import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/auth")
public class AuthController {

    private final RefreshTokenService refreshTokenService;

    public AuthController(
            RefreshTokenService refreshTokenService
    ) {
        this.refreshTokenService = refreshTokenService;
    }

    @PostMapping(value = "/token/refresh", version = "1")
    public ResponseEntity<AuthResponse> refresh(
            @Valid @RequestBody RefreshTokenRequestDto request
    ) {
        AuthResponse response =
                refreshTokenService.refresh(request.refreshToken());

        return ResponseEntity.ok(response);
    }

    @PostMapping(value = "/logout", version = "1")
    public ResponseEntity<Void> logout(
            @Valid @RequestBody RefreshTokenRequestDto request
    ) {
        refreshTokenService.revoke(request.refreshToken());

        return ResponseEntity.noContent().build();
    }
}
