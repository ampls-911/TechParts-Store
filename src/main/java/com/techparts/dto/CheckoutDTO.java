package com.techparts.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

/**
 * Form-backing object for the checkout / shipping-address page.
 * All address fields are mandatory — validated before order creation.
 */
@Data
public class CheckoutDTO {

    @NotBlank(message = "First name is required")
    private String firstName;

    @NotBlank(message = "Last name is required")
    private String lastName;

    @NotBlank(message = "Street address is required")
    private String address;

    @NotBlank(message = "City is required")
    private String city;

    @NotBlank(message = "ZIP / Postal code is required")
    private String zip;

    @NotBlank(message = "Country is required")
    private String country;

    /** Builds the full shipping address string stored on the Order entity. */
    public String toFullAddress() {
        return firstName + " " + lastName + ", " +
               address + ", " + city + " " + zip + ", " + country;
    }
}
