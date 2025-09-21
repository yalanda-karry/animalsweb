package com.zoo.model;

import java.util.HashMap;
import java.util.Map;

public class Cart {
    // 存储购物车项，key为门票ID
    private Map<Integer, CartItem> items = new HashMap<>();

    /**
     * 添加商品到购物车
     */
    public void addItem(Ticket ticket, int quantity) {
        if (items.containsKey(ticket.getId())) {
            // 商品已存在，更新数量
            CartItem item = items.get(ticket.getId());
            item.setQuantity(item.getQuantity() + quantity);
        } else {
            // 新增商品
            items.put(ticket.getId(), new CartItem(ticket, quantity));
        }
    }

    /**
     * 更新商品数量
     */
    public void updateItem(Ticket ticket, int quantity) {
        if (quantity <= 0) {
            removeItem(ticket.getId());
            return;
        }

        if (items.containsKey(ticket.getId())) {
            CartItem item = items.get(ticket.getId());
            item.setQuantity(quantity);
        } else {
            // 如果商品不存在，添加它
            addItem(ticket, quantity);
        }
    }

    /**
     * 从购物车移除商品
     */
    public void removeItem(int ticketId) {
        items.remove(ticketId);
    }

    /**
     * 清空购物车
     */
    public void clear() {
        items.clear();
    }

    /**
     * 计算购物车总金额
     */
    public double getTotalPrice() {
        double total = 0;
        for (CartItem item : items.values()) {
            total += item.getSubtotal();
        }
        return total;
    }

    /**
     * 获取商品总数量
     */
    public int getTotalItems() {
        int total = 0;
        for (CartItem item : items.values()) {
            total += item.getQuantity();
        }
        return total;
    }

    public Map<Integer, CartItem> getItems() {
        return items;
    }
}
