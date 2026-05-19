package com.techparts.entity;

import lombok.*;

import java.math.BigDecimal;

/**
 * A single line inside a shopping cart — embedded inside Cart document.
 * Product data is fully embedded (denormalized) so there are no cross-document
 * reference resolution issues at read time.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CartItem {

    /** Client-generated UUID to identify this line item for update/remove. */
    private String id;

    /** Product ObjectId — used to look up the product when needed. */
    private String productId;

    /** Denormalized product fields — snapshot at time of add-to-cart. */
    private String productName;
    private String productBrand;
    private String productImageUrl;
    private BigDecimal productPrice;

    private int quantity;

    public BigDecimal getSubtotal() {
        return productPrice.multiply(BigDecimal.valueOf(quantity));
    }
}
