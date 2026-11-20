package com.backend.dawwar;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.ConfigurationPropertiesScan;

@SpringBootApplication
@ConfigurationPropertiesScan
public class DawwarApplication {

	public static void main(String[] args) {
		SpringApplication.run(DawwarApplication.class, args);
	}

}
