package com.example.demo.controller;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.model.CartItem;
import com.example.demo.model.Product;
import com.example.demo.service.ProductService;

@Controller
public class CartController {

    @Autowired
    private ProductService productService;

    // Add product to cart
    @PostMapping("/cart/add")
    public String addToCart(
            @RequestParam int pid,
            HttpSession session) {

        Product product = productService.getProductById(pid);

        if (product == null) {
            return "redirect:/products";
        }

        List<CartItem> cart =
                (List<CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        boolean found = false;

        for (CartItem item : cart) {

            if (item.getProduct().getPid() == pid) {

                item.setQuantity(item.getQuantity() + 1);

                found = true;
                break;
            }
        }

        if (!found) {
            cart.add(new CartItem(product, 1));
        }

        session.setAttribute("cart", cart);

        return "redirect:/cart";
    }

    // Display cart
    @GetMapping("/cart")
    public String viewCart(
            HttpSession session,
            Model model) {

        List<CartItem> cart =
                (List<CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        double total = 0;

        for (CartItem item : cart) {
            total = total + item.getSubtotal();
        }

        model.addAttribute("cartItems", cart);
        model.addAttribute("total", total);

        return "cart";
    }

    // Update quantity
    @PostMapping("/cart/update")
    public String updateCart(
            @RequestParam int pid,
            @RequestParam int quantity,
            HttpSession session) {

        List<CartItem> cart =
                (List<CartItem>) session.getAttribute("cart");

        if (cart != null) {

            for (CartItem item : cart) {

                if (item.getProduct().getPid() == pid) {

                    if (quantity > 0) {
                        item.setQuantity(quantity);
                    }

                    break;
                }
            }

            session.setAttribute("cart", cart);
        }

        return "redirect:/cart";
    }

    // Remove product
    @GetMapping("/cart/remove")
    public String removeFromCart(
            @RequestParam int pid,
            HttpSession session) {

        List<CartItem> cart =
                (List<CartItem>) session.getAttribute("cart");

        if (cart != null) {

            Iterator<CartItem> iterator = cart.iterator();

            while (iterator.hasNext()) {

                CartItem item = iterator.next();

                if (item.getProduct().getPid() == pid) {
                    iterator.remove();
                    break;
                }
            }

            session.setAttribute("cart", cart);
        }

        return "redirect:/cart";
    }
}