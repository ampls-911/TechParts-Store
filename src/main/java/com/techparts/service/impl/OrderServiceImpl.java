package com.techparts.service.impl;

import com.techparts.dto.CheckoutDTO;
import com.techparts.entity.*;
import com.techparts.exception.ResourceNotFoundException;
import com.techparts.repository.OrderRepository;
import com.techparts.repository.ProductRepository;
import com.techparts.service.CartService;
import com.techparts.service.OrderService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@Service
@RequiredArgsConstructor
public class OrderServiceImpl implements OrderService {

    private final OrderRepository orderRepository;
    private final ProductRepository productRepository;
    private final CartService cartService;

    @Override
    public Order placeOrder(User user, CheckoutDTO checkoutDTO) {
        Cart cart = cartService.getOrCreateCart(user);

        if (cart.getItems().isEmpty()) {
            throw new IllegalStateException("Cannot place an order with an empty cart.");
        }

        // Validate stock for all items before modifying anything
        for (CartItem cartItem : cart.getItems()) {
            Product product = productRepository.findById(cartItem.getProductId())
                    .orElseThrow(() -> new ResourceNotFoundException("Product", cartItem.getProductId()));
            if (product.getStockQuantity() < cartItem.getQuantity()) {
                throw new IllegalStateException(
                        "Insufficient stock for: " + product.getName() +
                        ". Available: " + product.getStockQuantity());
            }
        }

        List<OrderItem> orderItems = new ArrayList<>();
        BigDecimal total = BigDecimal.ZERO;

        for (CartItem cartItem : cart.getItems()) {
            Product product = productRepository.findById(cartItem.getProductId())
                    .orElseThrow(() -> new ResourceNotFoundException("Product", cartItem.getProductId()));

            OrderItem orderItem = OrderItem.builder()
                    .productId(cartItem.getProductId())
                    .productName(cartItem.getProductName())
                    .productBrand(cartItem.getProductBrand())
                    .productImageUrl(cartItem.getProductImageUrl())
                    .quantity(cartItem.getQuantity())
                    .priceAtPurchase(cartItem.getProductPrice())
                    .build();

            orderItems.add(orderItem);
            total = total.add(orderItem.getLineTotal());

            product.setStockQuantity(product.getStockQuantity() - cartItem.getQuantity());
            productRepository.save(product);
        }

        Order order = Order.builder()
                .userId(user.getId())
                .customerFirstName(user.getFirstName())
                .customerLastName(user.getLastName())
                .customerEmail(user.getEmail())
                .status(OrderStatus.PENDING)
                .shippingAddress(checkoutDTO.toFullAddress())
                .totalPrice(total)
                .items(orderItems)
                .build();

        Order savedOrder = orderRepository.save(order);
        cartService.clearCart(user);
        return savedOrder;
    }

    @Override
    public Order findById(String id) {
        return orderRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Order", id));
    }

    @Override
    public List<Order> findByUser(User user) {
        return orderRepository.findByUserId(
                user.getId(),
                Sort.by(Sort.Direction.DESC, "orderDate"));
    }

    @Override
    public List<Order> findAll() {
        return orderRepository.findAll(Sort.by(Sort.Direction.DESC, "orderDate"));
    }

    @Override
    public List<Order> findByStatus(OrderStatus status) {
        return orderRepository.findByStatus(status);
    }

    @Override
    public Order updateStatus(String orderId, OrderStatus newStatus) {
        Order order = findById(orderId);
        order.setStatus(newStatus);
        return orderRepository.save(order);
    }

    @Override
    public List<Order> findRecentOrders() {
        return orderRepository.findTop5ByOrderByOrderDateDesc();
    }

    @Override
    public BigDecimal getTotalRevenue() {
        return orderRepository.findAll().stream()
                .map(Order::getTotalPrice)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    @Override
    public long count() {
        return orderRepository.count();
    }
}
