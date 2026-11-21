package com.backend.dawwar.features.auth.exception;

public class InvalidRegionWithPhoneNumberException extends RuntimeException {

    public final String countryCode;
    public InvalidRegionWithPhoneNumberException(String message,String countryCode) {
        this.countryCode = countryCode;
        super(message);
    }
}
