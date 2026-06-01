package com.gamestore.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class ErrorController {

    @GetMapping("/access-denied")
    public String accessDenied(Model model) {
        model.addAttribute("statusCode", 403);
        model.addAttribute("errorTitle", "Không có quyền truy cập");
        model.addAttribute("errorMessage", "Tài khoản của bạn không có quyền truy cập chức năng này.");
        return "error/error";
    }

    @GetMapping("/error/404")
    public String notFound(Model model) {
        model.addAttribute("statusCode", 404);
        model.addAttribute("errorTitle", "Không tìm thấy trang");
        model.addAttribute("errorMessage", "Trang bạn đang truy cập không tồn tại hoặc đã bị di chuyển.");
        return "error/error";
    }

    @GetMapping("/error/500")
    public String serverError(Model model) {
        model.addAttribute("statusCode", 500);
        model.addAttribute("errorTitle", "Lỗi hệ thống");
        model.addAttribute("errorMessage", "Máy chủ gặp lỗi trong quá trình xử lý yêu cầu.");
        return "error/error";
    }
}