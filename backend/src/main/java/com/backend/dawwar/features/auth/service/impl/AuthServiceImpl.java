
package com.backend.dawwar.features.auth.service.impl;


import com.backend.dawwar.core.l10n.MessageService;
import com.backend.dawwar.features.auth.dto.request.SendOtpRequestDto;
import com.backend.dawwar.features.auth.dto.request.VerifyOtpRequestDto;
import com.backend.dawwar.features.auth.dto.response.TokenResponseDto;
import com.backend.dawwar.features.auth.dto.response.SendOtpResponseDto;
import com.backend.dawwar.features.auth.exception.PhoneNumberAlreadyRegisteredException;
import com.backend.dawwar.features.auth.service.IAuthService;
import com.backend.dawwar.features.auth.service.otp.IOtpService;
import com.backend.dawwar.features.auth.service.token.IRefreshTokenService;
import com.backend.dawwar.features.auth.service.phone.PhoneNumberService;
import com.backend.dawwar.features.auth.service.phone.PhoneNumberService.ParsedPhoneNumber;
import com.backend.dawwar.features.user.entity.DawwarUser;
import com.backend.dawwar.features.user.repository.DawwarUserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class AuthServiceImpl implements IAuthService {

    private final IOtpService otpService;
    private final DawwarUserRepository userRepository;
    private final IRefreshTokenService refreshTokenService;
    private final PhoneNumberService phoneNumberService;
    private final MessageService messageService;

    @Override
    public SendOtpResponseDto requestOtp(SendOtpRequestDto request) {
        ParsedPhoneNumber phone = phoneNumberService.parse(request.countryCode(), request.phoneNumber());
        assertPhoneNumberNotRegistered(phone.regionCode(), phone.nationalNumber());
        long expiresInSeconds = otpService.sendOtp(phone.regionCode(), phone.nationalNumber(), phone.e164());
        return new SendOtpResponseDto(messageService.get("auth.otp.sent"), expiresInSeconds);
    }

    @Override
    public TokenResponseDto verifyOtp(VerifyOtpRequestDto request) {
        ParsedPhoneNumber phone = phoneNumberService.parse(request.countryCode(), request.phoneNumber());
        otpService.verifyOtp(phone.regionCode(), phone.nationalNumber(), request.otp());
        DawwarUser user = userRepository.findByCountryCodeAndPhoneNumber(request.countryCode(), request.phoneNumber())
                .orElseGet(() -> createUser(request));
        return refreshTokenService.generateAuthTokens(user.getId(), UUID.randomUUID().toString());
    }
    private DawwarUser createUser(VerifyOtpRequestDto request) {
        DawwarUser user = new DawwarUser();
        user.setPhoneNumber(request.phoneNumber());
        user.setCountryCode(request.countryCode());
        user.setPhoneVerifiedAt(Instant.now());
        return userRepository.save(user);
    }


    private void assertPhoneNumberNotRegistered(String countryCode, String phoneNumber) {
        if (userRepository.existsByCountryCodeAndPhoneNumber(countryCode, phoneNumber)) {
            throw new PhoneNumberAlreadyRegisteredException("validation.phone.alreadyUsed");
        }
    }
}

