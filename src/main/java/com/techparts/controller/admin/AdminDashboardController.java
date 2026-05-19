package com.techparts.controller.admin;

import com.techparts.service.OrderService;
import com.techparts.service.ProductService;
import com.techparts.service.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

/**
 * Admin dashboard — aggregated store stats and recent orders.
 * All /admin/** routes are restricted to ROLE_ADMIN in SecurityConfig.
 */
@Controller
@RequestMapping("/admin")
@RequiredArgsConstructor
public class AdminDashboardController {

    private final ProductService productService;
    private final OrderService orderService;
    private final UserService userService;

    @GetMapping({"/", "/dashboard"})
    public String dashboard(Model model) {
        model.addAttribute("totalProducts",  productService.count());
        model.addAttribute("totalOrders",    orderService.count());
        model.addAttribute("totalCustomers", userService.countCustomers());
        model.addAttribute("totalRevenue",   orderService.getTotalRevenue());
        model.addAttribute("recentOrders",   orderService.findRecentOrders());
        return "admin/dashboard";
    }
}
