
package com.example.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.model.Customer;
import com.example.demo.service.CustomerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class CustomerController {

    @Autowired
    private CustomerService customerService;

    // LOGIN
    @PostMapping("/verify-login")
    public String verifyLoginCred(
            @RequestParam String username,
            @RequestParam String password,
            Model model,
            HttpSession session) {

        Customer customer =
                customerService.verifyLoginCred(
                        username, password);

        if (customer != null) {

            session.setAttribute("cid", customer.getCid());

            if ("admin".equals(customer.getUsername())) {
                session.setAttribute("role", "admin");
            } else {
                session.setAttribute("role", "user");
            }

            return "redirect:/profile";
        }

        model.addAttribute("msg",
                "Invalid username or password!");

        return "login";
    }

    // REGISTER CUSTOMER
    @PostMapping("/register-customer")
    public String registerCustomer(

            @RequestParam String username,
            @RequestParam String password,
            @RequestParam String confirmPassword,
            @RequestParam String name,
            @RequestParam String address,
            @RequestParam String email,
            @RequestParam String mobile,

            Model model) {

        // Confirm Password Validation
        if (!password.equals(confirmPassword)) {

            model.addAttribute("msg",
                    "Password and Confirm Password do not match!");

            return "register";
        }

        Customer customer =
                customerService.registerCustomer(
                        username,
                        password,
                        name,
                        address,
                        email,
                        mobile);

        if (customer != null) {

            model.addAttribute("msg",
                    "Registration successful! Please login.");

            return "login";
        }

        model.addAttribute("msg",
                "Registration failed!");

        return "register";
    }

    // CUSTOMER PROFILE
    @GetMapping("/profile")
    public String getProfile(
            HttpSession session,
            Model model) {

        Integer cid =
                (Integer) session.getAttribute("cid");

        if (cid == null) {
            return "redirect:/login";
        }

        Customer customer =
                customerService.getCustomerById(cid);

        if (customer == null) {

            session.invalidate();

            return "redirect:/login";
        }

        model.addAttribute("customer", customer);

        return "profile";
    }

    // LOGOUT
    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "redirect:/";
    }

}
