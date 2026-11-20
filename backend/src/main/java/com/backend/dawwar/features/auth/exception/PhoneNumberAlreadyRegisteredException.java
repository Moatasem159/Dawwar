package com.backend.dawwar.features.auth.exception;

public class PhoneNumberAlreadyRegisteredException extends RuntimeException {

    public PhoneNumberAlreadyRegisteredException(String message) {
        super(message);
    }
}
