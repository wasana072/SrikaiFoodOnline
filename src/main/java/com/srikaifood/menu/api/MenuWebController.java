package com.srikaifood.menu.api;

import com.srikaifood.menu.dto.MenuItemForm;
import com.srikaifood.menu.internal.MenuRepository;

import java.math.BigDecimal;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;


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

    @GetMapping("/menus/new")
    public String showCreateForm(Model model) {
        MenuItemForm form = new MenuItemForm();
        form.setAvailable(true); // ค่าเริ่มต้นให้พร้อมขาย
        model.addAttribute("menuForm", form);
        return "menu-form";
    }

    @PostMapping("/menus")
    public String createMenu(
            @ModelAttribute("menuForm") MenuItemForm form,
            Model model,
            RedirectAttributes redirectAttributes
    ) {
        // ตรวจสอบข้อมูลเบื้องต้นก่อนบันทึกลงฐานข้อมูล
        if (form.getName() == null || form.getName().isBlank()) {
            model.addAttribute("errorMessage", "กรุณาระบุชื่อเมนูอาหาร");
            return "menu-form";
        }
        if (form.getCategory() == null || form.getCategory().isBlank()) {
            model.addAttribute("errorMessage", "กรุณาเลือกหมวดหมู่");
            return "menu-form";
        }
        if (form.getPrice() == null || form.getPrice().compareTo(BigDecimal.ZERO) <= 0) {
            model.addAttribute("errorMessage", "ราคาต้องมากกว่า 0 บาท");
            return "menu-form";
        }

        menuRepository.save(form);
        redirectAttributes.addFlashAttribute("successMessage", "เพิ่มเมนู \"" + form.getName().trim() + "\" เรียบร้อยแล้ว");
        return "redirect:/menus";
    }

}