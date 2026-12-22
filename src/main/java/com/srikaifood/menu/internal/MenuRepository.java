package com.srikaifood.menu.internal;

import com.srikaifood.menu.dto.MenuItemDto;
import com.srikaifood.menu.dto.MenuItemForm;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class MenuRepository {

    private final JdbcTemplate jdbcTemplate;

    public MenuRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<MenuItemDto> findAllAvailable() {
        String sql = "SELECT id, name, category, price, is_available FROM menu_items WHERE is_available = TRUE ORDER BY id";

        return jdbcTemplate.query(sql, (rs, rowNum) -> new MenuItemDto(
            rs.getLong("id"),
            rs.getString("name"),
            rs.getString("category"),
            rs.getBigDecimal("price"),
            rs.getBoolean("is_available")
        ));
    }

    public void save(MenuItemForm form) {
        String sql = """
                INSERT INTO menu_items (name, category, price, is_available)
                VALUES (?, ?, ?, ?)
                """;

        jdbcTemplate.update(
                sql,
                form.getName().trim(),
                form.getCategory().trim(),
                form.getPrice(),
                form.isAvailable()
        );
    }

}
