package com.techparts.service;

import com.techparts.entity.Cart;
import com.techparts.entity.User;

/**
 * Contract for shopping-cart operations.
 * IDs are Strings (MongoDB ObjectId hex for products, UUID for embedded CartItems).
 */
public interface CartService {

    Cart getOrCreateCart(User user);

    /**
     * Add the given product to the cart.
     * If the product is already in the cart, increment the quantity instead
     * of creating a duplicate line item.
     */
    Cart addItem(User user, String productId, int quantity);

    /**
     * Update the quantity of a specific cart item.
     * If the new quantity is 0 or less the item is removed from the cart.
     */
    Cart updateItem(User user, String itemId, int quantity);

    Cart removeItem(User user, String itemId);

    /** Remove all items from the cart (called after a successful checkout). */
    void clearCart(User user);

    /** Count of distinct line items in the user's cart (for the navbar badge). */
    int getCartItemCount(User user);
}
