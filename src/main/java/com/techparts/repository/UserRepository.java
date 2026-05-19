package com.techparts.repository;

import com.techparts.entity.Role;
import com.techparts.entity.User;
import org.springframework.data.mongodb.repository.MongoRepository;

import java.util.List;
import java.util.Optional;

/**
 * MongoDB repository for User documents.
 * Spring Data derives queries from method names — no JPQL needed.
 */
public interface UserRepository extends MongoRepository<User, String> {

    /** Used by UserDetailsService to load a user by their login email. */
    Optional<User> findByEmail(String email);

    /** Check for duplicate email during registration. */
    boolean existsByEmail(String email);

    /** Fetch all users with a given role (e.g. all CUSTOMERs). */
    List<User> findByRole(Role role);
}
