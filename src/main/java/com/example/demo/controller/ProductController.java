package com.example.demo.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.model.Product;
import com.example.demo.service.ProductService;

@Controller
public class ProductController {

    @Autowired
    private ProductService productService;

    // Display all products, search and category filter
    @GetMapping("/products")
    public String getProducts(
            @RequestParam(required = false) String category,
            @RequestParam(required = false) String keyword,
            Model model) {

        List<Product> products;

        if (category != null && !category.isBlank()
                && keyword != null && !keyword.isBlank()) {

            products = productService.searchByCategoryAndName(
                    category, keyword);
        }
        else if (category != null && !category.isBlank()) {

            products = productService.getProductsByCategory(category);
        }
        else if (keyword != null && !keyword.isBlank()) {

            products = productService.searchProduct(keyword);
        }
        else {

            products = productService.getAllProducts();
        }

        model.addAttribute("products", products);
        model.addAttribute("selectedCategory", category);
        model.addAttribute("keyword", keyword);

        return "products";
    }

    // Display individual product details
    @GetMapping("/product/{pid}")
    public String getProductDetails(
            @PathVariable int pid, Model model) {

        Product product = productService.getProductById(pid);

        if (product == null) {
            return "redirect:/products";
        }

        model.addAttribute("product", product);

        return "product-details";
    }
}