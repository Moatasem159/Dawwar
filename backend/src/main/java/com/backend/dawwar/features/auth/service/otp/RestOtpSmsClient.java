//package com.backend.dawwar.features.auth.service.otp;
//
//import com.backend.dawwar.features.auth.service.otp.OtpProperties;
//import lombok.RequiredArgsConstructor;
//import org.springframework.stereotype.Component;
//import org.springframework.web.client.RestClient;
//
///*
//This class is the production implementation of an SMS gateway client for sending one-time passwords (OTPs)
//during user signup. Its only job is to take a phone number and an OTP code
//and deliver the code to the user as a text message through an external SMS provider’s HTTP API.
//*/
//@Component
//@RequiredArgsConstructor
//public class RestOtpSmsClient implements IOtpSmsClient {
//
//    private final OtpProperties otpProperties;
//    private final RestClient restClient;
//
//    @Override
//    public void sendOtp(String e164PhoneNumber, String otp) {
//        restClient.post()
//                .uri(otpProperties.sms().sendPath())
//                .header("Authorization", "Bearer " + otpProperties.sms().apiKey())
//                .body(new SendSmsRequest(e164PhoneNumber, "Your verification code is " + otp))
//                .retrieve()
//                .toBodilessEntity();
//    }
//
//    private record SendSmsRequest(String to, String message) {
//    }
//}
