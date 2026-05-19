package com.techparts.controller.admin;

import com.techparts.dto.ProductFormDTO;
import com.techparts.entity.Product;
import com.techparts.repository.CategoryRepository;
import com.techparts.service.ProductService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

/**
 * Admin CRUD for the product catalogue.
 * Product IDs are MongoDB ObjectId strings.
 */
@Controller
@RequestMapping("/admin/products")
@RequiredArgsConstructor
public class AdminProductController {

    private static final int PAGE_SIZE = 15;

    private final ProductService productService;
    private final CategoryRepository categoryRepository;

    @GetMapping
    public String list(@RequestParam(defaultValue = "0") int page, Model model) {
        var productPage = productService.findAllPaginated(
                PageRequest.of(page, PAGE_SIZE, Sort.by("name").ascending()));

        model.addAttribute("products",    productPage.getContent());
        model.addAttribute("currentPage", productPage.getNumber());
        model.addAttribute("totalPages",  productPage.getTotalPages());
        model.addAttribute("hasNext",     productPage.hasNext());
        model.addAttribute("hasPrevious", productPage.hasPrevious());
        return "admin/products";
    }

    @GetMapping("/new")
    public String newForm(Model model) {
        model.addAttribute("productForm", new ProductFormDTO());
        model.addAttribute("categories",  categoryRepository.findAll());
        model.addAttribute("editMode",    false);
        return "admin/product-form";
    }

    @PostMapping("/new")
    public String create(@Valid @ModelAttribute("productForm") ProductFormDTO dto,
                         BindingResult bindingResult,
                         Model model,
                         RedirectAttributes redirectAttributes) {

        if (bindingResult.hasErrors()) {
            model.addAttribute("categories", categoryRepository.findAll());
            model.addAttribute("editMode",   false);
            return "admin/product-form";
        }

        productService.create(dto);
        redirectAttributes.addFlashAttribute("successMessage", "Product created successfully.");
        return "redirect:/admin/products";
    }

    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable String id, Model model) {
        Product product = productService.findById(id);

        ProductFormDTO dto = new ProductFormDTO();
        dto.setId(product.getId());
        dto.setName(product.getName());
        dto.setBrand(product.getBrand());
        dto.setModel(product.getModel());
        dto.setDescription(product.getDescription());
        dto.setPrice(product.getPrice());
        dto.setStockQuantity(product.getStockQuantity());
        dto.setImageUrl(product.getImageUrl());
        dto.setCategoryId(product.getCategory().getId());
        dto.setFeatured(product.isFeatured());

        model.addAttribute("productForm", dto);
        model.addAttribute("categories",  categoryRepository.findAll());
        model.addAttribute("editMode",    true);
        return "admin/product-form";
    }

    @PostMapping("/edit/{id}")
    public String update(@PathVariable String id,
                         @Valid @ModelAttribute("productForm") ProductFormDTO dto,
                         BindingResult bindingResult,
                         Model model,
                         RedirectAttributes redirectAttributes) {

        if (bindingResult.hasErrors()) {
            model.addAttribute("categories", categoryRepository.findAll());
            model.addAttribute("editMode",   true);
            return "admin/product-form";
        }

        productService.update(id, dto);
        redirectAttributes.addFlashAttribute("successMessage", "Product updated successfully.");
        return "redirect:/admin/products";
    }

    @PostMapping("/delete/{id}")
    public String delete(@PathVariable String id, RedirectAttributes redirectAttributes) {
        productService.delete(id);
        redirectAttributes.addFlashAttribute("successMessage", "Product deleted.");
        return "redirect:/admin/products";
    }
}
