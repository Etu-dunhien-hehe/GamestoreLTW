package com.gamestore.controller;

import com.gamestore.dto.PageResult;
import com.gamestore.dto.WalletActionForm;
import com.gamestore.entity.User;
import com.gamestore.entity.Wallet;
import com.gamestore.entity.WalletTransaction;
import com.gamestore.service.WalletService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

@Controller
public class WalletController {

    @Autowired
    private WalletService walletService;

    @GetMapping("/wallet")
    public String walletPage(@RequestParam(value = "page", defaultValue = "1") int page,
                             @RequestParam(value = "type", required = false) String type,
                             @RequestParam(value = "status", required = false) String status,
                             HttpSession session,
                             Model model) {

        User currentUser = getCurrentUser(session);

        if (currentUser == null) {
            return "redirect:/login";
        }

        loadWalletModel(currentUser, model, page, type, status, null);

        return "wallet/index";
    }

    @PostMapping("/wallet/deposit")
    public String deposit(@Valid @ModelAttribute WalletActionForm form,
                          BindingResult bindingResult,
                          HttpSession session,
                          Model model) {

        User currentUser = getCurrentUser(session);

        if (currentUser == null) {
            return "redirect:/login";
        }

        if (bindingResult.hasErrors()) {
            loadWalletModel(currentUser, model, 1, null, null, firstError(bindingResult));
            return "wallet/index";
        }

        walletService.deposit(currentUser, form.getAmount());

        return "redirect:/wallet";
    }

    @PostMapping("/wallet/withdraw")
    public String withdraw(@Valid @ModelAttribute WalletActionForm form,
                           BindingResult bindingResult,
                           HttpSession session,
                           Model model) {

        User currentUser = getCurrentUser(session);

        if (currentUser == null) {
            return "redirect:/login";
        }

        if (bindingResult.hasErrors()) {
            loadWalletModel(currentUser, model, 1, null, null, firstError(bindingResult));
            return "wallet/index";
        }

        try {
            walletService.withdraw(currentUser, form.getAmount());
            return "redirect:/wallet";
        } catch (IllegalArgumentException e) {
            loadWalletModel(currentUser, model, 1, null, null, e.getMessage());
            return "wallet/index";
        }
    }

    @PostMapping("/wallet/test-purchase")
    public String testPurchase(@Valid @ModelAttribute WalletActionForm form,
                               BindingResult bindingResult,
                               HttpSession session,
                               Model model) {

        User currentUser = getCurrentUser(session);

        if (currentUser == null) {
            return "redirect:/login";
        }

        if (bindingResult.hasErrors()) {
            loadWalletModel(currentUser, model, 1, null, null, firstError(bindingResult));
            return "wallet/index";
        }

        try {
            walletService.purchase(currentUser, form.getAmount(), "TEST_ORDER");
            return "redirect:/wallet";
        } catch (IllegalArgumentException e) {
            loadWalletModel(currentUser, model, 1, null, null, e.getMessage());
            return "wallet/index";
        }
    }

    @PostMapping("/wallet/test-refund")
    public String testRefund(@Valid @ModelAttribute WalletActionForm form,
                             BindingResult bindingResult,
                             HttpSession session,
                             Model model) {

        User currentUser = getCurrentUser(session);

        if (currentUser == null) {
            return "redirect:/login";
        }

        if (bindingResult.hasErrors()) {
            loadWalletModel(currentUser, model, 1, null, null, firstError(bindingResult));
            return "wallet/index";
        }

        walletService.refund(currentUser, form.getAmount(), "TEST_REFUND");

        return "redirect:/wallet";
    }

    private void loadWalletModel(User currentUser,
                                 Model model,
                                 int page,
                                 String type,
                                 String status,
                                 String error) {

        Wallet wallet = walletService.getOrCreateWallet(currentUser);

        PageResult<WalletTransaction> transactionPage =
                walletService.getTransactionsPaged(
                        wallet.getId(),
                        normalize(type),
                        normalize(status),
                        page,
                        10
                );

        model.addAttribute("wallet", wallet);
        model.addAttribute("transactionPage", transactionPage);
        model.addAttribute("transactions", transactionPage.getItems());
        model.addAttribute("selectedType", normalize(type));
        model.addAttribute("selectedStatus", normalize(status));

        if (error != null && !error.trim().isEmpty()) {
            model.addAttribute("error", error);
        }
    }

    private User getCurrentUser(HttpSession session) {
        return (User) session.getAttribute("currentUser");
    }

    private String firstError(BindingResult bindingResult) {
        if (bindingResult.hasErrors()) {
            return bindingResult.getAllErrors().get(0).getDefaultMessage();
        }

        return "Dữ liệu không hợp lệ.";
    }

    private String normalize(String value) {
        if (value == null || value.trim().isEmpty()) {
            return null;
        }

        return value.trim();
    }
}