package com.gamestore.controller;

import com.gamestore.dao.RoleDAO;
import com.gamestore.dao.UserDAO;
import com.gamestore.entity.Role;
import com.gamestore.entity.User;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import com.gamestore.service.WalletService;

import javax.servlet.http.HttpSession;

import com.gamestore.dto.PendingRegisterDTO;
import com.gamestore.service.EmailService;

import java.time.LocalDateTime;
import java.util.Random;
@Controller
public class AuthController {
	@Autowired
	private WalletService walletService;
    @Autowired
    private UserDAO userDAO;
    @Autowired
    private EmailService emailService;
    @Autowired
    private RoleDAO roleDAO;

    private BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    @GetMapping("/login")
    public String showLoginPage(HttpSession session) {
        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser != null) {
            if (currentUser.hasRole("ROLE_ADMIN")) {
                return "redirect:/admin/dashboard";
            }

            if (currentUser.hasRole("ROLE_PUBLISHER")) {
                return "redirect:/publisher/dashboard";
            }

            return "redirect:/";
        }

        return "login";
    }

    @GetMapping("/register")
    public String showRegisterPage(HttpSession session) {
        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser != null) {
            return "redirect:/";
        }

        return "login";
    }

    @PostMapping("/login")
    public String processLogin(@RequestParam("emailOrUsername") String email,
                               @RequestParam("password") String password,
                               HttpSession session,
                               Model model) {

        User user = userDAO.findByEmail(email);

        if (user == null) {
            model.addAttribute("error", "Sai email đăng nhập hoặc mật khẩu!");
            return "login";
        }

        boolean passwordMatched = false;

        if (isBCryptHash(user.getPassword())) {
            passwordMatched = passwordEncoder.matches(password, user.getPassword());
        } else {
            // Tạm hỗ trợ tài khoản demo cũ đang lưu password dạng text thường: 123
            passwordMatched = password.equals(user.getPassword());

            // Nếu đăng nhập đúng thì tự nâng cấp password sang BCrypt
            if (passwordMatched) {
                user.setPassword(passwordEncoder.encode(password));
                userDAO.update(user);
            }
        }

        if (!passwordMatched) {
            model.addAttribute("error", "Sai email đăng nhập hoặc mật khẩu!");
            return "login";
        }

        session.setAttribute("currentUser", user);
        session.setAttribute("isAdmin", user.hasRole("ROLE_ADMIN"));
        session.setAttribute("isPublisher", user.hasRole("ROLE_PUBLISHER"));
        session.setAttribute("isUser", user.hasRole("ROLE_USER"));

        if (user.hasRole("ROLE_ADMIN")) {
            return "redirect:/admin/dashboard";
        }

        if (user.hasRole("ROLE_PUBLISHER")) {
            return "redirect:/publisher/dashboard";
        }

        return "redirect:/";
    }

    @PostMapping("/register")
    public String processRegister(@RequestParam("fullName") String fullName,
                                  @RequestParam("email") String email,
                                  @RequestParam("password") String password,
                                  @RequestParam("confirmPassword") String confirmPassword,
                                  HttpSession session,
                                  Model model) {

        if (fullName == null || fullName.trim().isEmpty()) {
            model.addAttribute("error", "Họ tên không được để trống!");
            return "login";
        }

        if (email == null || email.trim().isEmpty()) {
            model.addAttribute("error", "Email không được để trống!");
            return "login";
        }

        if (password == null || password.length() < 6) {
            model.addAttribute("error", "Mật khẩu phải có ít nhất 6 ký tự!");
            return "login";
        }

        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "Mật khẩu nhập lại không khớp!");
            return "login";
        }

        if (userDAO.findByEmail(email) != null) {
            model.addAttribute("error", "Email này đã được sử dụng!");
            return "login";
        }

        try {
            String otp = generateOtp();
            String encodedPassword = passwordEncoder.encode(password);

            PendingRegisterDTO pendingRegister = new PendingRegisterDTO(
                    fullName.trim(),
                    email.trim(),
                    encodedPassword,
                    otp,
                    LocalDateTime.now().plusMinutes(5)
            );

            session.setAttribute("pendingRegister", pendingRegister);

            emailService.sendOtpEmail(email.trim(), otp);

            model.addAttribute("email", email.trim());
            model.addAttribute("success", "Mã OTP đã được gửi đến email của bạn.");
            return "verify-otp";

        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "Không gửi được email OTP. Kiểm tra cấu hình mail.properties.");
            return "login";
        }
    }

    @GetMapping("/logout")
    public String processLogout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    private boolean isBCryptHash(String password) {
        return password != null
                && (password.startsWith("$2a$")
                || password.startsWith("$2b$")
                || password.startsWith("$2y$"));
    }
    @GetMapping("/verify-otp")
    public String showVerifyOtpPage(HttpSession session, Model model) {
        PendingRegisterDTO pendingRegister =
                (PendingRegisterDTO) session.getAttribute("pendingRegister");

        if (pendingRegister == null) {
            return "redirect:/register";
        }

        model.addAttribute("email", pendingRegister.getEmail());
        return "verify-otp";
    }

    @PostMapping("/verify-otp")
    public String processVerifyOtp(@RequestParam("otp") String otp,
                                   HttpSession session,
                                   Model model) {

        PendingRegisterDTO pendingRegister =
                (PendingRegisterDTO) session.getAttribute("pendingRegister");

        if (pendingRegister == null) {
            model.addAttribute("error", "Không tìm thấy phiên đăng ký. Vui lòng đăng ký lại.");
            return "login";
        }

        if (pendingRegister.isExpired()) {
            session.removeAttribute("pendingRegister");
            model.addAttribute("error", "Mã OTP đã hết hạn. Vui lòng đăng ký lại.");
            return "login";
        }

        if (!pendingRegister.getOtp().equals(otp)) {
            model.addAttribute("email", pendingRegister.getEmail());
            model.addAttribute("error", "Mã OTP không chính xác.");
            return "verify-otp";
        }

        Role userRole = roleDAO.findByCode("ROLE_USER");

        if (userRole == null) {
            model.addAttribute("error", "Database chưa có ROLE_USER.");
            return "login";
        }

        User newUser = new User();
        newUser.setFullName(pendingRegister.getFullName());
        newUser.setEmail(pendingRegister.getEmail());
        newUser.setPassword(pendingRegister.getEncodedPassword());
        newUser.getRoles().add(userRole);

        userDAO.save(newUser);
        walletService.getOrCreateWallet(newUser);

        session.removeAttribute("pendingRegister");

        model.addAttribute("success", "Xác thực OTP thành công. Bạn có thể đăng nhập.");
        return "login";
    }

    private String generateOtp() {
        Random random = new Random();
        int number = 100000 + random.nextInt(900000);
        return String.valueOf(number);
    }
}