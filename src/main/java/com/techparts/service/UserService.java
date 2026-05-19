package com.techparts.service;

import com.techparts.dto.RegisterDTO;
import com.techparts.entity.User;
import org.springframework.security.core.userdetails.UserDetailsService;

import java.util.List;

/**
 * Contract for user-account operations.
 * Extends UserDetailsService so the same bean satisfies Spring Security's
 * authentication requirement without a separate class.
 *
 * IDs are Strings (MongoDB ObjectId hex).
 */
public interface UserService extends UserDetailsService {

    /** Register a new CUSTOMER account from the registration form. */
    User register(RegisterDTO dto);

    /** Find a user by their primary key — throws ResourceNotFoundException if absent. */
    User findById(String id);

    /** Find a user by email — throws ResourceNotFoundException if absent. */
    User findByEmail(String email);

    /** All users with role CUSTOMER (used on admin customers page). */
    List<User> findAllCustomers();

    /**
     * Returns rows for the admin customer table.
     * Each Object[] row: [userId, firstName, lastName, email, phone, orderCount].
     */
    List<Object[]> findCustomersWithOrderCount();

    /** Count of registered customers (for admin dashboard stat card). */
    long countCustomers();
}
