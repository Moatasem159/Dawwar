package com.backend.dawwar.features.auth.controller.v1;


import com.backend.dawwar.features.auth.dto.request.RefreshTokenRequestDto;
import com.backend.dawwar.features.auth.dto.request.RequestOtpRequestDto;
import com.backend.dawwar.features.auth.dto.request.VerifyOtpRequestDto;
import com.backend.dawwar.features.auth.dto.response.AuthResponse;
import com.backend.dawwar.features.auth.dto.response.OtpResponse;
import com.backend.dawwar.features.auth.service.IAuthService;
import com.backend.dawwar.features.auth.service.IRefreshTokenService;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@Tag(name = "Auth", description = "Authentication end points")
@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
public class AuthController {

    private final IRefreshTokenService refreshTokenService;

    private final IAuthService authService;


    @PostMapping(value = "/otp/request", version = "1.0")
    public ResponseEntity<OtpResponse> requestOtp(
            @Valid @RequestBody RequestOtpRequestDto request
    ) {
        OtpResponse response = authService.requestOtp(request.phoneNumber());
        return ResponseEntity.ok(response);
    }

    // Verify OTP and issue tokens
    @PostMapping(value = "/otp/verify", version = "1")
    public ResponseEntity<AuthResponse> verifyOtp(
            @Valid @RequestBody VerifyOtpRequestDto request
    ) {

        AuthResponse response = authService.verifyOtp(
                request.phoneNumber(),
                request.otp()
        );

        return ResponseEntity.ok(response);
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
