package com.techparts.service.impl;

import com.techparts.dto.RegisterDTO;
import com.techparts.entity.Role;
import com.techparts.entity.User;
import com.techparts.exception.ResourceNotFoundException;
import com.techparts.repository.OrderRepository;
import com.techparts.repository.UserRepository;
import com.techparts.service.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

/**
 * Implements both UserService (business logic) and UserDetailsService
 * (Spring Security authentication) in a single bean.
 *
 * Note: @Transactional is not required here because each MongoDB operation
 * is a single-document write and is atomic by default.
 */
@Service
@RequiredArgsConstructor
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;
    private final OrderRepository orderRepository;
    private final PasswordEncoder passwordEncoder;

    // ── Spring Security ──────────────────────────────────────────────────────

    @Override
    public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new UsernameNotFoundException("No account found for: " + email));

        return new org.springframework.security.core.userdetails.User(
                user.getEmail(),
                user.getPassword(),
                Collections.singletonList(new SimpleGrantedAuthority("ROLE_" + user.getRole().name()))
        );
    }

    // ── Business logic ───────────────────────────────────────────────────────

    @Override
    public User register(RegisterDTO dto) {
        if (userRepository.existsByEmail(dto.getEmail())) {
            throw new IllegalArgumentException("An account with this email already exists.");
        }

        User user = User.builder()
                .firstName(dto.getFirstName())
                .lastName(dto.getLastName())
                .email(dto.getEmail())
                .password(passwordEncoder.encode(dto.getPassword()))
                .role(Role.CUSTOMER)
                .phone(dto.getPhone())
                .address(dto.getAddress())
                .build();

        return userRepository.save(user);
    }

    @Override
    public User findById(String id) {
        return userRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("User", id));
    }

    @Override
    public User findByEmail(String email) {
        return userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("No user with email: " + email));
    }

    @Override
    public List<User> findAllCustomers() {
        return userRepository.findByRole(Role.CUSTOMER);
    }

    /**
     * Builds the admin customer table data.
     * For each customer we issue a count query to OrderRepository.
     * This is intentionally simple for an academic project — in production
     * you would use a MongoDB aggregation pipeline for efficiency.
     *
     * Each row: [userId(String), firstName, lastName, email, phone, orderCount(Long)]
     */
    @Override
    public List<Object[]> findCustomersWithOrderCount() {
        return userRepository.findByRole(Role.CUSTOMER).stream()
                .map(u -> new Object[]{
                        u.getId(),
                        u.getFirstName(),
                        u.getLastName(),
                        u.getEmail(),
                        u.getPhone(),
                        orderRepository.countByUserId(u.getId())
                })
                .collect(Collectors.toList());
    }

    @Override
    public long countCustomers() {
        return userRepository.findByRole(Role.CUSTOMER).size();
    }
}
