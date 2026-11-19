
package com.backend.dawwar.features.auth.service.impl;


import com.backend.dawwar.features.auth.dto.response.AuthResponse;
import com.backend.dawwar.features.auth.dto.response.OtpResponse;
import com.backend.dawwar.features.auth.service.IAuthService;
import com.backend.dawwar.features.auth.service.IOtpService;
import com.backend.dawwar.features.auth.service.IRefreshTokenService;
import com.backend.dawwar.features.user.entity.DawwarUser;
import com.backend.dawwar.features.user.repository.DawwarUserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.time.Instant;

@Service
@RequiredArgsConstructor
public class AuthServiceImpl implements IAuthService {

    private final IOtpService otpService;
    private final DawwarUserRepository userRepository;
    private final IRefreshTokenService refreshTokenService;

    @Override
    public OtpResponse requestOtp(String phoneNumber) {

        otpService.requestOtp(phoneNumber);

        return new OtpResponse(
                "OTP has been sent successfully"
        );
    }

    @Override
    public AuthResponse verifyOtp(String phoneNumber, String otp) {

        boolean verified = otpService.verifyOtp(phoneNumber, otp);

        if (!verified) {
            throw new ResponseStatusException(
                    HttpStatus.UNAUTHORIZED,
                    "Invalid or expired OTP"
            );
        }

        DawwarUser user = userRepository
                .findByPhoneNumber(phoneNumber)
                .orElseGet(() -> createUser(phoneNumber));

        // Ensure the phone number is verified.
        if (user.getPhoneVerifiedAt() == null) {
            user.setPhoneVerifiedAt(Instant.now());
            userRepository.save(user);
        }

        return refreshTokenService.issueTokens(user.getId());
    }

    private DawwarUser createUser(String phoneNumber) {

        DawwarUser user = new DawwarUser();

        user.setPhoneNumber(phoneNumber);
        user.setPhoneVerifiedAt(Instant.now());

        return userRepository.save(user);
    }
}

