package com.techparts.entity;

import lombok.*;

import java.math.BigDecimal;

/**
 * A fully embedded snapshot of a product at the time an order was placed.
 * No @DocumentReference — all product data is copied in at order creation time.
 * This ensures order history is accurate even if a product is later edited/deleted.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class OrderItem {

    /** Reference kept so we can link back to the product page if still exists. */
    private String productId;

    /** Denormalized product snapshot. */
    private String productName;
    private String productBrand;
    private String productImageUrl;

    private int quantity;

    /** Price at the exact moment the order was placed — never changes. */
    private BigDecimal priceAtPurchase;

    public BigDecimal getLineTotal() {
        return priceAtPurchase.multiply(BigDecimal.valueOf(quantity));
    }
}
