package com.techparts.exception;

import org.springframework.http.HttpStatus;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseStatus;

/**
 * Central exception handler for the entire application.
 * Maps specific exception types to user-friendly error views.
 *
 * Using @ControllerAdvice means we do NOT need try/catch blocks in individual
 * controllers — separation of concerns in action.
 */
@ControllerAdvice
public class GlobalExceptionHandler {

    /**
     * 404 — resource (product, order, etc.) was not found.
     */
    @ExceptionHandler(ResourceNotFoundException.class)
    @ResponseStatus(HttpStatus.NOT_FOUND)
    public String handleNotFound(ResourceNotFoundException ex, Model model) {
        model.addAttribute("errorCode", "404");
        model.addAttribute("errorMessage", ex.getMessage());
        return "error/404";
    }

    /**
     * Catch-all for unexpected server errors — always returns a generic 500 page
     * rather than leaking stack traces to the browser.
     */
    @ExceptionHandler(Exception.class)
    @ResponseStatus(HttpStatus.INTERNAL_SERVER_ERROR)
    public String handleGeneric(Exception ex, Model model) {
        model.addAttribute("errorCode", "500");
        model.addAttribute("errorMessage", "An unexpected error occurred. Please try again later.");
        return "error/500";
    }
}
