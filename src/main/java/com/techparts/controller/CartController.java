package com.techparts.controller;

import com.techparts.repository.CategoryRepository;
import com.techparts.service.CartService;
import com.techparts.service.UserService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/cart")
public class CartController extends BaseController {

    public CartController(UserService userService, CartService cartService,
                          CategoryRepository categoryRepository) {
        super(userService, cartService, categoryRepository);
    }

    @GetMapping
    public String viewCart(Model model) {
        model.addAttribute("cart", cartService.getOrCreateCart(getCurrentUser()));
        return "customer/cart";
    }

    @PostMapping("/add")
    public String addToCart(@RequestParam String productId,
                            @RequestParam(defaultValue = "1") int quantity,
                            RedirectAttributes redirectAttributes) {
        cartService.addItem(getCurrentUser(), productId, quantity);
        redirectAttributes.addFlashAttribute("cartMessage", "Item added to cart!");
        return "redirect:/cart";
    }

    @PostMapping("/update")
    public String updateItem(@RequestParam String itemId,
                             @RequestParam int quantity) {
        cartService.updateItem(getCurrentUser(), itemId, quantity);
        return "redirect:/cart";
    }

    @PostMapping("/remove/{itemId}")
    public String removeItem(@PathVariable String itemId) {
        cartService.removeItem(getCurrentUser(), itemId);
        return "redirect:/cart";
    }

    @PostMapping("/clear")
    public String clearCart() {
        cartService.clearCart(getCurrentUser());
        return "redirect:/cart";
    }
}
