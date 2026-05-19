package com.techparts.controller;

import com.techparts.repository.CategoryRepository;
import com.techparts.service.CartService;
import com.techparts.service.ProductService;
import com.techparts.service.UserService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController extends BaseController {

    private final ProductService productService;

    public HomeController(UserService userService, CartService cartService,
                          CategoryRepository categoryRepository,
                          ProductService productService) {
        super(userService, cartService, categoryRepository);
        this.productService = productService;
    }

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("featuredProducts", productService.findFeatured());
        // allCategories is injected by BaseController @ModelAttribute
        return "customer/home";
    }
}
