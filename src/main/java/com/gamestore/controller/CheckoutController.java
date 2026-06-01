package com.gamestore.controller;

import com.gamestore.entity.Order;
import com.gamestore.entity.User;
import com.gamestore.service.CheckoutService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import javax.servlet.http.HttpSession;

@Controller
public class CheckoutController {

    @Autowired
    private CheckoutService checkoutService;

    @GetMapping("/checkout/buy/{gameId}")
    public String buyNow(@PathVariable("gameId") Long gameId,
                         HttpSession session,
                         Model model) {

        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser == null) {
            return "redirect:/login";
        }

        try {
            Order order = checkoutService.buyGame(currentUser, gameId);
            return "redirect:/checkout/success/" + order.getId();

        } catch (IllegalArgumentException e) {
            model.addAttribute("statusCode", 400);
            model.addAttribute("errorTitle", "Không thể mua game");
            model.addAttribute("errorMessage", e.getMessage());
            return "error/error";
        }
    }

    @GetMapping("/checkout/success/{orderId}")
    public String checkoutSuccess(@PathVariable("orderId") Long orderId,
                                  Model model) {
        model.addAttribute("orderId", orderId);
        return "checkout/success";
    }
}