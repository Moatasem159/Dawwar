package com.backend.dawwar.features.auth.service.phone;
import com.backend.dawwar.features.auth.exception.InvalidPhoneNumberException;
import com.backend.dawwar.features.auth.exception.InvalidRegionWithPhoneNumberException;
import com.google.i18n.phonenumbers.NumberParseException;
import com.google.i18n.phonenumbers.PhoneNumberUtil;
import com.google.i18n.phonenumbers.Phonenumber.PhoneNumber;
import org.springframework.stereotype.Service;

import java.util.Locale;

@Service
public class PhoneNumberService {

    private final PhoneNumberUtil phoneNumberUtil = PhoneNumberUtil.getInstance();

    public ParsedPhoneNumber parse(String regionCode, String rawNumber) {
        String region = regionCode == null ? "" : regionCode.toUpperCase(Locale.ROOT);
        if (!phoneNumberUtil.getSupportedRegions().contains(region)) {
            throw new InvalidPhoneNumberException("validation.region.invalid");
        }

        PhoneNumber parsed;
        try {
            parsed = phoneNumberUtil.parse(rawNumber, region);
        } catch (NumberParseException e) {
            throw new InvalidPhoneNumberException("could not parse phone number: " + e.getMessage());
        }

        if (!phoneNumberUtil.isValidNumberForRegion(parsed, region)) {
            throw new InvalidRegionWithPhoneNumberException("phone.invalidWithCountry-code" , region);
        }

        String nationalNumber = phoneNumberUtil.getNationalSignificantNumber(parsed);
        String e164 = phoneNumberUtil.format(parsed, PhoneNumberUtil.PhoneNumberFormat.E164);

        return new ParsedPhoneNumber(region, nationalNumber, e164);
    }

    public record ParsedPhoneNumber(String regionCode, String nationalNumber, String e164) {
    }
}
