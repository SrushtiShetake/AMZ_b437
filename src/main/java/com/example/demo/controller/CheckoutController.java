
package com.example.demo.controller;

import java.time.LocalDateTime;
import java.util.List;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.model.CartItem;
import com.example.demo.model.Order;
import com.example.demo.model.OrderItem;
import com.example.demo.repo.OrderRepo;

@Controller
public class CheckoutController {

    @Autowired
    private OrderRepo orderRepo;

    // Open checkout page
    @GetMapping("/checkout")
    public String checkout(HttpSession session, Model model) {

        List<CartItem> cart =
                (List<CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            return "redirect:/cart";
        }

        double total = 0;

        for (CartItem item : cart) {
            total += item.getSubtotal();
        }

        model.addAttribute("cartItems", cart);
        model.addAttribute("total", total);

        return "checkout";
    }

    // Place order
    @PostMapping("/place-order")
    @Transactional
    public String placeOrder(
            @RequestParam String fullName,
            @RequestParam String email,
            @RequestParam String phone,
            @RequestParam String address,
            @RequestParam String city,
            @RequestParam String state,
            @RequestParam String pincode,
            HttpSession session,
            Model model) {

        List<CartItem> cart =
                (List<CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            return "redirect:/cart";
        }

        // Create order
        Order order = new Order();

        order.setFullName(fullName);
        order.setEmail(email);
        order.setPhone(phone);
        order.setAddress(address);
        order.setCity(city);
        order.setState(state);
        order.setPincode(pincode);

        order.setPaymentMethod("Cash on Delivery");
        order.setOrderStatus("Order Placed");
        order.setOrderDate(LocalDateTime.now());

        double total = 0;

        // Save each cart product as an order item
        for (CartItem cartItem : cart) {

            OrderItem orderItem = new OrderItem();

            orderItem.setProductName(
                    cartItem.getProduct().getProductName());

            orderItem.setPrice(
                    cartItem.getProduct().getPrice());

            orderItem.setQuantity(cartItem.getQuantity());

            orderItem.setSubtotal(cartItem.getSubtotal());

            orderItem.setOrder(order);

            order.getItems().add(orderItem);

            total += cartItem.getSubtotal();
        }

        order.setTotalAmount(total);

        // Save order and its items
        Order savedOrder = orderRepo.save(order);

        // Clear cart after successful order saving
        session.removeAttribute("cart");

        model.addAttribute("order", savedOrder);

        return "order-success";
    }
}
