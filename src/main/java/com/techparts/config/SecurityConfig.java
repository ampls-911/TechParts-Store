package com.techparts.config;

import com.techparts.service.UserService;
import jakarta.servlet.DispatcherType;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.util.matcher.AntPathRequestMatcher;

@Configuration
@EnableWebSecurity
@RequiredArgsConstructor
public class SecurityConfig {

    private final UserService userService;
    private final PasswordEncoder passwordEncoder;

    @Bean
    public DaoAuthenticationProvider authenticationProvider() {
        DaoAuthenticationProvider provider = new DaoAuthenticationProvider();
        provider.setUserDetailsService(userService);
        provider.setPasswordEncoder(passwordEncoder);
        return provider;
    }

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            // Disable HTTP Basic — prevents the browser popup
            .httpBasic(AbstractHttpConfigurer::disable)

            .authenticationProvider(authenticationProvider())

            .authorizeHttpRequests(auth -> auth
                // Internal forwards and includes of the JSP views, and error pages: the original request
                // was already authorized, so the forward itself does not need a check
                .dispatcherTypeMatchers(DispatcherType.FORWARD, DispatcherType.INCLUDE, DispatcherType.ERROR).permitAll()

                // ── Fully public — no login needed ─────────────────────────
                .requestMatchers(
                    "/",
                    "/shop",
                    "/shop/**",
                    "/product/**",
                    "/auth/**",
                    "/static/**"
                ).permitAll()

                // ── Requires login ──────────────────────────────────────────
                // Cart, checkout, orders → CUSTOMER only
                .requestMatchers("/cart/**", "/checkout/**", "/orders/**")
                    .hasRole("CUSTOMER")

                // Admin panel → ADMIN only
                .requestMatchers("/admin/**")
                    .hasRole("ADMIN")

                // Everything else just needs to be authenticated
                .anyRequest().authenticated()
            )

            // Custom form login — shows OUR JSP page, not the browser popup
            .formLogin(form -> form
                .loginPage("/auth/login")
                .loginProcessingUrl("/auth/login")
                .usernameParameter("email")
                .passwordParameter("password")
                .successHandler((request, response, authentication) -> {
                    boolean isAdmin = authentication.getAuthorities().stream()
                            .anyMatch(a -> a.getAuthority().equals("ROLE_ADMIN"));
                    response.sendRedirect(request.getContextPath() +
                            (isAdmin ? "/admin/dashboard" : "/"));
                })
                .failureUrl("/auth/login?error")
                .permitAll()
            )

            .logout(logout -> logout
                .logoutRequestMatcher(new AntPathRequestMatcher("/auth/logout", "POST"))
                .logoutSuccessUrl("/auth/login?logout")
                .invalidateHttpSession(true)
                .deleteCookies("JSESSIONID")
                .permitAll()
            )

            // When an unauthenticated user tries to access a protected page
            // (e.g. /cart), redirect to login instead of showing the popup
            .exceptionHandling(ex -> ex
                .authenticationEntryPoint((request, response, authException) ->
                    response.sendRedirect(request.getContextPath() + "/auth/login")
                )
            );

        return http.build();
    }
}
