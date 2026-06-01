package com.gamestore.controller;

import com.gamestore.dao.OrderDAO;
import com.gamestore.dao.OrderItemDAO;
import com.gamestore.entity.Order;
import com.gamestore.entity.OrderItem;
import com.gamestore.entity.User;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class OrderController {

    @Autowired
    private OrderDAO orderDAO;

    @Autowired
    private OrderItemDAO orderItemDAO;

    @GetMapping("/orders")
    public String myOrders(HttpSession session, Model model) {
        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser == null) {
            return "redirect:/login";
        }

        List<Order> orders = orderDAO.findByUserId(currentUser.getId());
        model.addAttribute("orders", orders);

        return "orders/index";
    }

    @GetMapping("/orders/{id}")
    public String orderDetail(@PathVariable("id") Long orderId,
                              HttpSession session,
                              Model model) {

        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser == null) {
            return "redirect:/login";
        }

        Order order = orderDAO.findByIdAndUserId(orderId, currentUser.getId());

        if (order == null) {
            model.addAttribute("statusCode", 404);
            model.addAttribute("errorTitle", "Không tìm thấy đơn hàng");
            model.addAttribute("errorMessage", "Đơn hàng không tồn tại hoặc không thuộc về tài khoản của bạn.");
            return "error/error";
        }

        List<OrderItem> items = orderItemDAO.findByOrderId(order.getId());

        model.addAttribute("order", order);
        model.addAttribute("items", items);

        return "orders/detail";
    }
}