package com.techparts.controller;

import com.techparts.dto.CheckoutDTO;
import com.techparts.repository.CategoryRepository;
import com.techparts.service.CartService;
import com.techparts.service.OrderPdfService;
import com.techparts.service.OrderService;
import com.techparts.service.UserService;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

@Controller
public class OrderController extends BaseController {

    private final OrderService    orderService;
    private final OrderPdfService orderPdfService;

    public OrderController(UserService userService, CartService cartService,
                           CategoryRepository categoryRepository,
                           OrderService orderService,
                           OrderPdfService orderPdfService) {
        super(userService, cartService, categoryRepository);
        this.orderService    = orderService;
        this.orderPdfService = orderPdfService;
    }

    @GetMapping("/checkout")
    public String checkoutForm(Model model) {
        var user = getCurrentUser();
        var cart = cartService.getOrCreateCart(user);

        if (cart.getItems().isEmpty()) {
            return "redirect:/cart";
        }

        CheckoutDTO dto = new CheckoutDTO();
        dto.setFirstName(user.getFirstName());
        dto.setLastName(user.getLastName());
        if (user.getAddress() != null && !user.getAddress().isBlank()) {
            dto.setAddress(user.getAddress());
        }

        model.addAttribute("checkoutDTO", dto);
        model.addAttribute("cart", cart);
        return "customer/checkout";
    }

    @PostMapping("/checkout/confirm")
    public String placeOrder(@Valid @ModelAttribute("checkoutDTO") CheckoutDTO dto,
                             BindingResult bindingResult,
                             Model model) {
        var user = getCurrentUser();

        if (bindingResult.hasErrors()) {
            model.addAttribute("cart", cartService.getOrCreateCart(user));
            return "customer/checkout";
        }

        try {
            var order = orderService.placeOrder(user, dto);
            return "redirect:/orders/confirmation/" + order.getId();
        } catch (IllegalStateException e) {
            model.addAttribute("cart", cartService.getOrCreateCart(user));
            model.addAttribute("stockError", e.getMessage());
            return "customer/checkout";
        }
    }

    @GetMapping("/orders/confirmation/{orderId}")
    public String confirmation(@PathVariable String orderId, Model model) {
        var user  = getCurrentUser();
        var order = orderService.findById(orderId);

        if (!order.getUserId().equals(user.getId())) {
            return "redirect:/";
        }

        model.addAttribute("order", order);
        return "customer/order-confirmation";
    }

    @GetMapping("/orders/my-orders")
    public String myOrders(Model model) {
        model.addAttribute("orders", orderService.findByUser(getCurrentUser()));
        return "customer/my-orders";
    }

    @GetMapping("/orders/{orderId}/pdf")
    public void downloadPdf(@PathVariable String orderId, HttpServletResponse response) throws Exception {
        var user  = getCurrentUser();
        var order = orderService.findById(orderId);

        if (!order.getUserId().equals(user.getId())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        byte[] pdf = orderPdfService.generateOrderPdf(order);
        String shortId = orderId.length() > 8
                ? orderId.substring(orderId.length() - 8).toUpperCase()
                : orderId.toUpperCase();

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=\"order-" + shortId + ".pdf\"");
        response.setContentLength(pdf.length);
        response.getOutputStream().write(pdf);
    }
}
