package com.techparts.controller;

import com.techparts.repository.CategoryRepository;
import com.techparts.service.CartService;
import com.techparts.service.ProductService;
import com.techparts.service.UserService;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class ProductController extends BaseController {

    private static final int PAGE_SIZE = 9;

    private final ProductService productService;

    public ProductController(UserService userService, CartService cartService,
                             CategoryRepository categoryRepository,
                             ProductService productService) {
        super(userService, cartService, categoryRepository);
        this.productService = productService;
    }

    @GetMapping("/shop")
    public String shop(@RequestParam(required = false) String search,
                       @RequestParam(required = false) String categoryId,
                       @RequestParam(defaultValue = "0") int page,
                       Model model) {

        Pageable pageable = PageRequest.of(page, PAGE_SIZE, Sort.by("name").ascending());
        var productPage = productService.searchProducts(search, categoryId, pageable);

        model.addAttribute("products",           productPage.getContent());
        model.addAttribute("currentPage",        productPage.getNumber());
        model.addAttribute("totalPages",         productPage.getTotalPages());
        model.addAttribute("totalItems",         productPage.getTotalElements());
        model.addAttribute("hasNext",            productPage.hasNext());
        model.addAttribute("hasPrevious",        productPage.hasPrevious());
        model.addAttribute("search",             search);
        model.addAttribute("selectedCategoryId", categoryId);
        // allCategories already in model via BaseController — used by header + sidebar

        return "customer/shop";
    }

    @GetMapping("/product/{id}")
    public String productDetail(@PathVariable String id, Model model) {
        var product = productService.findById(id);
        var related = productService.findRelated(id, product.getCategory().getId());

        model.addAttribute("product",         product);
        model.addAttribute("relatedProducts", related);

        return "customer/product-detail";
    }
}
