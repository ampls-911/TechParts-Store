package com.techparts;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.security.servlet.UserDetailsServiceAutoConfiguration;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;
import org.springframework.data.mongodb.config.EnableMongoAuditing;

/**
 * Excludes UserDetailsServiceAutoConfiguration to prevent Spring Boot from
 * creating a default in-memory user and enabling HTTP Basic auth — which is
 * what causes the browser popup. Our SecurityConfig + UserServiceImpl handle
 * authentication entirely.
 */
@SpringBootApplication(exclude = {UserDetailsServiceAutoConfiguration.class})
@EnableMongoAuditing
public class TechPartsApplication extends SpringBootServletInitializer {

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder builder) {
        return builder.sources(TechPartsApplication.class);
    }

    public static void main(String[] args) {
        SpringApplication.run(TechPartsApplication.class, args);
    }
}
