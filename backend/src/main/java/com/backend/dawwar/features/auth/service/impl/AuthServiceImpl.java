package com.backend.dawwar.features.auth.service.impl;

import com.backend.dawwar.core.l10n.MessageService;
import com.backend.dawwar.core.util.AppConstants;
import com.backend.dawwar.features.auth.dto.request.RefreshTokenRequestDto;
import com.backend.dawwar.features.auth.dto.request.SendOtpRequestDto;
import com.backend.dawwar.features.auth.dto.request.VerifyOtpRequestDto;
import com.backend.dawwar.features.auth.dto.response.TokenResponseDto;
import com.backend.dawwar.features.auth.dto.response.SendOtpResponseDto;
import com.backend.dawwar.features.auth.dto.response.VerifyOtpResponseDto;
import com.backend.dawwar.features.auth.entity.Role;
import com.backend.dawwar.features.auth.repository.RoleRepository;
import com.backend.dawwar.features.auth.service.IAuthService;
import com.backend.dawwar.features.auth.service.otp.IOtpService;
import com.backend.dawwar.features.auth.service.token.IRefreshTokenService;
import com.backend.dawwar.features.auth.service.phone.PhoneNumberService;
import com.backend.dawwar.features.auth.service.phone.PhoneNumberService.ParsedPhoneNumber;
import com.backend.dawwar.features.user.dto.UserDto;
import com.backend.dawwar.features.user.entity.DawwarUser;
import com.backend.dawwar.features.user.repository.DawwarUserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.util.Optional;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class AuthServiceImpl implements IAuthService {

    private final IOtpService otpService;
    private final DawwarUserRepository userRepository;
    private  final RoleRepository roleRepository;
    private final IRefreshTokenService refreshTokenService;
    private final PhoneNumberService phoneNumberService;
    private final MessageService messageService;

    @Override
    public SendOtpResponseDto login(SendOtpRequestDto request) {
        ParsedPhoneNumber phone = phoneNumberService.parse(request.countryCode(), request.phoneNumber());
        long expiresInSeconds = otpService.sendOtp(phone.nationalNumber(), phone.regionCode(), phone.e164());
        return new SendOtpResponseDto(messageService.get("otp.sent"), expiresInSeconds);
    }

    @Override
    public VerifyOtpResponseDto verifyOtp(VerifyOtpRequestDto request) {
        ParsedPhoneNumber phone = phoneNumberService.parse(request.countryCode(), request.phoneNumber());
        otpService.verifyOtp(phone.nationalNumber(), phone.regionCode(), request.otp());
        Optional<DawwarUser> existing = userRepository
                .findByCountryCodeAndPhoneNumber(request.countryCode(), request.phoneNumber());
        boolean isNewUser = existing.isEmpty();
        DawwarUser user = existing.orElseGet(() -> createUser(request));
        TokenResponseDto tokens = refreshTokenService
                .generateAuthTokens(user, UUID.randomUUID().toString());
        return new VerifyOtpResponseDto(
                isNewUser,
                tokens.refreshToken(),
                tokens.accessToken(),
                new UserDto(
                        user.getPhoneNumber(),
                        user.getCountryCode(),
                        Optional.ofNullable(user.getDisplayName()),
                        Optional.ofNullable(user.getEmail()))
        );
    }

    @Override
    public void logout(RefreshTokenRequestDto request) {
        refreshTokenService.revoke(request.refreshToken());
    }

    private DawwarUser createUser(VerifyOtpRequestDto request) {
        Role role = roleRepository.findRoleByName(AppConstants.ROLE_USER)
                .orElseThrow(() -> new IllegalArgumentException("Role not found: " +
                        AppConstants.ROLE_USER));
        DawwarUser user = new DawwarUser();
        user.setPhoneNumber(request.phoneNumber());
        user.setCountryCode(request.countryCode());
        user.setPhoneVerifiedAt(Instant.now());
        user.setRole(role);
        return userRepository.save(user);
    }
}

