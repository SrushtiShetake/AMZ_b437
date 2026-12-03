package com.example.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

import com.example.demo.service.ProductService;
import org.springframework.web.bind.annotation.GetMapping;



@Controller
public class ProductController {

	
	@Autowired
	ProductService productService;
	
	@GetMapping("/products")
	public String getProducts() {
		return "products";
	}
	
	
}
