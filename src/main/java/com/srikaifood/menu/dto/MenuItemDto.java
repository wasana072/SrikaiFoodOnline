package com.srikaifood.menu.dto;

import java.math.BigDecimal;

public record MenuItemDto(
    Long id,
    String name,
    String category,
    BigDecimal price,
    boolean available
){}
