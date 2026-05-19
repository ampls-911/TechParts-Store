package com.techparts.service.impl;

import com.techparts.entity.Cart;
import com.techparts.entity.CartItem;
import com.techparts.entity.Product;
import com.techparts.entity.User;
import com.techparts.exception.ResourceNotFoundException;
import com.techparts.repository.CartRepository;
import com.techparts.repository.ProductRepository;
import com.techparts.service.CartService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.Optional;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class CartServiceImpl implements CartService {

    private final CartRepository cartRepository;
    private final ProductRepository productRepository;

    @Override
    public Cart getOrCreateCart(User user) {
        return cartRepository.findByUserId(user.getId()).orElseGet(() ->
                cartRepository.save(Cart.builder().userId(user.getId()).build())
        );
    }

    @Override
    public Cart addItem(User user, String productId, int quantity) {
        Cart cart = getOrCreateCart(user);
        Product product = productRepository.findById(productId)
                .orElseThrow(() -> new ResourceNotFoundException("Product", productId));

        // Increment quantity if already in cart
        Optional<CartItem> existing = cart.getItems().stream()
                .filter(item -> item.getProductId().equals(productId))
                .findFirst();

        if (existing.isPresent()) {
            existing.get().setQuantity(existing.get().getQuantity() + quantity);
        } else {
            CartItem newItem = CartItem.builder()
                    .id(UUID.randomUUID().toString())
                    .productId(product.getId())
                    .productName(product.getName())
                    .productBrand(product.getBrand())
                    .productImageUrl(product.getImageUrl())
                    .productPrice(product.getPrice())
                    .quantity(quantity)
                    .build();
            cart.getItems().add(newItem);
        }

        return cartRepository.save(cart);
    }

    @Override
    public Cart updateItem(User user, String itemId, int quantity) {
        Cart cart = getOrCreateCart(user);
        if (quantity <= 0) {
            cart.getItems().removeIf(item -> item.getId().equals(itemId));
        } else {
            cart.getItems().stream()
                    .filter(item -> item.getId().equals(itemId))
                    .findFirst()
                    .ifPresent(item -> item.setQuantity(quantity));
        }
        return cartRepository.save(cart);
    }

    @Override
    public Cart removeItem(User user, String itemId) {
        Cart cart = getOrCreateCart(user);
        cart.getItems().removeIf(item -> item.getId().equals(itemId));
        return cartRepository.save(cart);
    }

    @Override
    public void clearCart(User user) {
        Cart cart = getOrCreateCart(user);
        cart.getItems().clear();
        cartRepository.save(cart);
    }

    @Override
    public int getCartItemCount(User user) {
        return cartRepository.findByUserId(user.getId())
                .map(cart -> cart.getItems().size())
                .orElse(0);
    }
}
