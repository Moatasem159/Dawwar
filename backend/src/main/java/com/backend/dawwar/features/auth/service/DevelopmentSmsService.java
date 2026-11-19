package com.backend.dawwar.features.auth.service;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

@Slf4j
@Service
public class DevelopmentSmsService implements SmsService {

    @Override
    public void sendOtp(String phoneNumber, String otp) {

        log.info(
                "[DEV SMS] OTP for {} is: {}",
                phoneNumber,
                otp
        );
    }
}
