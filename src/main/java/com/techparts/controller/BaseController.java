package com.techparts.controller;

import com.techparts.entity.Category;
import com.techparts.repository.CategoryRepository;
import com.techparts.service.CartService;
import com.techparts.service.UserService;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.ModelAttribute;

import java.util.List;

/**
 * Shared base for all customer-facing controllers.
 *
 * Two @ModelAttribute methods run before every controller method in any subclass:
 *  - "cartItemCount"  — navbar cart badge (count of distinct line items)
 *  - "allCategories"  — used by header.jsp and footer.jsp to build dynamic
 *                       category links without hardcoding MongoDB ObjectIds
 */
public abstract class BaseController {

    protected final UserService userService;
    protected final CartService cartService;
    protected final CategoryRepository categoryRepository;

    protected BaseController(UserService userService, CartService cartService,
                              CategoryRepository categoryRepository) {
        this.userService = userService;
        this.cartService = cartService;
        this.categoryRepository = categoryRepository;
    }

    /**
     * Injects the current user's cart item count into every model.
     * Returns 0 for anonymous (unauthenticated) users.
     */
    @ModelAttribute("cartItemCount")
    public int cartItemCount() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !auth.isAuthenticated() || "anonymousUser".equals(auth.getPrincipal())) {
            return 0;
        }
        try {
            var user = userService.findByEmail(auth.getName());
            return cartService.getCartItemCount(user);
        } catch (Exception e) {
            return 0;
        }
    }

    /**
     * Injects all categories into every model so that header.jsp and footer.jsp
     * can build dynamic navigation links using real MongoDB ObjectIds instead of
     * hardcoded numbers.
     */
    @ModelAttribute("allCategories")
    public List<Category> allCategories() {
        return categoryRepository.findAll();
    }

    /** Helper: get the currently authenticated User entity, or null if anonymous. */
    protected com.techparts.entity.User getCurrentUser() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !auth.isAuthenticated() || "anonymousUser".equals(auth.getPrincipal())) {
            return null;
        }
        return userService.findByEmail(auth.getName());
    }
}
