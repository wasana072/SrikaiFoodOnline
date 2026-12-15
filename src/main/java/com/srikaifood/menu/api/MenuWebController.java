package com.srikaifood.menu.api;

import com.srikaifood.menu.internal.MenuRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class MenuWebController {

    private final MenuRepository menuRepository;

    public MenuWebController(MenuRepository menuRepository) {
        this.menuRepository = menuRepository;
    }

    @GetMapping("/menus")
    public String showMenuList(Model model) {
        model.addAttribute("menus", menuRepository.findAllAvailable());
        return "menu-list"; // จะไปเรียก /WEB-INF/views/menu-list.jsp
    }
}