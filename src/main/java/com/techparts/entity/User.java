package com.techparts.entity;

import lombok.*;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;

import java.time.LocalDateTime;

/**
 * Represents a registered user — either a CUSTOMER or an ADMIN.
 * Stored in the "users" MongoDB collection.
 *
 * Password is always stored BCrypt-encoded (never plaintext).
 * The email field is indexed and unique, as it serves as the Spring Security username.
 */
@Document(collection = "users")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class User {

    /** MongoDB auto-generates a unique ObjectId stored as a hex String. */
    @Id
    private String id;

    private String firstName;
    private String lastName;

    /** Unique index — used as the Spring Security username. */
    @Indexed(unique = true)
    private String email;

    /** BCrypt-encoded password. */
    private String password;

    private Role role;

    private String phone;
    private String address;

    /** Set automatically on first insert via @EnableMongoAuditing. */
    @CreatedDate
    private LocalDateTime createdAt;
}
