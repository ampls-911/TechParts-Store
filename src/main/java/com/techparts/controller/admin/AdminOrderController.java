package com.techparts.controller.admin;

import com.techparts.entity.OrderStatus;
import com.techparts.service.OrderService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

/**
 * Admin view and management for all orders.
 * Order IDs are MongoDB ObjectId strings.
 */
@Controller
@RequestMapping("/admin/orders")
@RequiredArgsConstructor
public class AdminOrderController {

    private final OrderService orderService;

    @GetMapping
    public String list(@RequestParam(required = false) String status, Model model) {
        if (status != null && !status.isBlank() && !status.equalsIgnoreCase("ALL")) {
            try {
                OrderStatus orderStatus = OrderStatus.valueOf(status.toUpperCase());
                model.addAttribute("orders",         orderService.findByStatus(orderStatus));
                model.addAttribute("selectedStatus", orderStatus);
            } catch (IllegalArgumentException e) {
                model.addAttribute("orders",         orderService.findAll());
                model.addAttribute("selectedStatus", null);
            }
        } else {
            model.addAttribute("orders",         orderService.findAll());
            model.addAttribute("selectedStatus", null);
        }

        model.addAttribute("allStatuses", OrderStatus.values());
        return "admin/orders";
    }

    @PostMapping("/{id}/status")
    public String updateStatus(@PathVariable String id,
                               @RequestParam String status,
                               RedirectAttributes redirectAttributes) {
        try {
            OrderStatus newStatus = OrderStatus.valueOf(status.toUpperCase());
            orderService.updateStatus(id, newStatus);
            redirectAttributes.addFlashAttribute("successMessage",
                    "Order #" + id + " status updated to " + newStatus + ".");
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Invalid status value.");
        }
        return "redirect:/admin/orders";
    }
}
