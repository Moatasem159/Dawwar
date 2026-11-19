package com.backend.dawwar.features.auth.service;

import com.backend.dawwar.features.auth.dto.response.AuthResponse;
import org.springframework.stereotype.Service;

import java.util.UUID;

@Service
public interface IRefreshTokenService {
    public AuthResponse issueTokens(UUID userId);
    public AuthResponse refresh(String rawRefreshToken);
    public void revoke(String rawRefreshToken);

}
