package com.backend.dawwar.features.auth.controller.v1;


import com.backend.dawwar.core.exception.ApiError;
import com.backend.dawwar.features.auth.dto.request.RefreshTokenRequestDto;
import com.backend.dawwar.features.auth.dto.request.SendOtpRequestDto;
import com.backend.dawwar.features.auth.dto.request.VerifyOtpRequestDto;
import com.backend.dawwar.features.auth.dto.response.TokenResponseDto;
import com.backend.dawwar.features.auth.dto.response.SendOtpResponseDto;
import com.backend.dawwar.features.auth.service.IAuthService;
import com.backend.dawwar.features.auth.service.token.IRefreshTokenService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@Tag(name = "Auth", description = "Authentication end points")
@RestController
@RequestMapping(value = "/auth", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
@RequiredArgsConstructor
public class AuthController {

    private final IRefreshTokenService refreshTokenService;

    private final IAuthService authService;


    @PostMapping(value = "/otp/request", version = "1.0", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    @ResponseStatus(HttpStatus.ACCEPTED)
    @Operation(
            summary = "Send a signup/signin OTP",
            description = "Generates a one-time code and sends it by SMS to the given phone number. "
                    + "Fails if the phone number is already registered. Call again to resend."
    )
    @ApiResponses({
            @ApiResponse(responseCode = "202", description = "OTP sent",
                    content = @Content(mediaType = MediaType.APPLICATION_JSON_VALUE,
                            schema = @Schema(implementation = SendOtpResponseDto.class))),
            @ApiResponse(responseCode = "400", description = "Invalid phone number or region code",
                    content = @Content(mediaType = MediaType.APPLICATION_JSON_VALUE,
                            schema = @Schema(implementation = ApiError.class))),
            @ApiResponse(responseCode = "409", description = "Phone number is already registered",
                    content = @Content(mediaType = MediaType.APPLICATION_JSON_VALUE,
                            schema = @Schema(implementation = ApiError.class))),
            @ApiResponse(responseCode = "429", description = "Too many OTP requests for this phone number",
                    content = @Content(mediaType = MediaType.APPLICATION_JSON_VALUE,
                            schema = @Schema(implementation = ApiError.class)))
    })
    public ResponseEntity<SendOtpResponseDto> requestOtp(
            @Valid @RequestBody SendOtpRequestDto request
    ) {
        return ResponseEntity.ok(authService.requestOtp(request));
    }

    @PostMapping(value = "/otp/verify", version = "1", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    @Operation(
            summary = "Verify a  signup/signin OTP",
            description = "Checks the OTP sent to the phone number and, on success, issues a Access token and refresh token"
    )
    @ApiResponses({
            @ApiResponse(responseCode = "200", description = "OTP verified, signup token issued",
                    content = @Content(mediaType = MediaType.APPLICATION_JSON_VALUE,
                            schema = @Schema(implementation = TokenResponseDto.class))),
            @ApiResponse(responseCode = "400", description = "Incorrect or expired OTP",
                    content = @Content(mediaType = MediaType.APPLICATION_JSON_VALUE,
                            schema = @Schema(implementation = ApiError.class))),
            @ApiResponse(responseCode = "429", description = "Too many failed attempts, request a new OTP",
                    content = @Content(mediaType = MediaType.APPLICATION_JSON_VALUE,
                            schema = @Schema(implementation = ApiError.class)))
    })
    public ResponseEntity<TokenResponseDto> verifyOtp(
            @Valid @RequestBody VerifyOtpRequestDto request
    ) {
        return ResponseEntity.ok(authService.verifyOtp(request));
    }

    @PostMapping(value = "/token/refresh", version = "1", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    @Operation(
            summary = "Ask for new access token",
            description = "Invalidate the old refresh token and generate access token and refresh token"
    )
    @ApiResponses({
            @ApiResponse(responseCode = "200", description = "Access token and Refresh token issued",
                    content = @Content(mediaType = MediaType.APPLICATION_JSON_VALUE,
                            schema = @Schema(implementation = TokenResponseDto.class))),
    })
    public ResponseEntity<TokenResponseDto> refresh(
            @Valid @RequestBody RefreshTokenRequestDto request
    ) {
        return ResponseEntity.ok(refreshTokenService.refresh(request.refreshToken()));
    }

    @PostMapping(value = "/logout", version = "1")
    public ResponseEntity<Void> logout(
            @Valid @RequestBody RefreshTokenRequestDto request
    ) {
        refreshTokenService.revoke(request.refreshToken());

        return ResponseEntity.noContent().build();
    }
}
