package com.techparts.controller.admin;

import com.techparts.service.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

/**
 * Admin read-only view of all registered customers.
 * Displays each customer alongside their total order count.
 */
@Controller
@RequestMapping("/admin/customers")
@RequiredArgsConstructor
public class AdminCustomerController {

    private final UserService userService;

    @GetMapping
    public String list(Model model) {
        // Each row: [userId, firstName, lastName, email, phone, orderCount]
        model.addAttribute("customerRows", userService.findCustomersWithOrderCount());
        return "admin/customers";
    }
}
