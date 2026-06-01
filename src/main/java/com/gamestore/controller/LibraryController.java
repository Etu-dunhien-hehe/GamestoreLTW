package com.gamestore.controller;

import com.gamestore.dao.LibraryItemDAO;
import com.gamestore.entity.LibraryItem;
import com.gamestore.entity.User;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class LibraryController {

    @Autowired
    private LibraryItemDAO libraryItemDAO;

    @GetMapping("/library")
    public String myLibrary(HttpSession session, Model model) {
        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser == null) {
            return "redirect:/login";
        }

        List<LibraryItem> items = libraryItemDAO.findByUserId(currentUser.getId());
        model.addAttribute("items", items);

        return "library/index";
    }
}