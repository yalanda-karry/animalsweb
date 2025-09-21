package com.zoo.model;

import java.util.HashMap;
import java.util.Map;

/**
 * 购物车管理类，用于存储和管理购物车中的商品项
 */
public class ShoppingCart {
    private Map<Integer, CartItem> items = new HashMap<>();
    private int totalItems;
    private double totalPrice;

    /**
     * 添加商品到购物车（若已存在则更新数量）
     */
    public void addItem(Ticket ticket, int quantity) {
        if (ticket == null || quantity <= 0) {
            return;
        }

        int ticketId = ticket.getId();
        if (items.containsKey(ticketId)) {
            CartItem existingItem = items.get(ticketId);
            existingItem.setQuantity(existingItem.getQuantity() + quantity);
        } else {
            items.put(ticketId, new CartItem(ticket, quantity));
        }
        updateTotal();
    }

    /**
     * 更新购物车中商品的数量
     */
    public void updateItem(Ticket ticket, int quantity) {
        if (ticket == null || quantity <= 0) {
            return;
        }

        int ticketId = ticket.getId();
        if (items.containsKey(ticketId)) {
            CartItem item = items.get(ticketId);
            item.setQuantity(quantity);
            updateTotal();
        }
    }

    /**
     * 从购物车中删除商品
     */
    public void removeItem(int ticketId) {
        if (items.containsKey(ticketId)) {
            items.remove(ticketId);
            updateTotal();
        }
    }

    /**
     * 清空购物车
     */
    public void clear() {
        items.clear();
        updateTotal();
    }

    /**
     * 计算并更新商品总数和总价
     */
    private void updateTotal() {
        totalItems = 0;
        totalPrice = 0.0;

        for (CartItem item : items.values()) {
            totalItems += item.getQuantity();
            totalPrice += item.getSubtotal();
        }
    }

    public Map<Integer, CartItem> getItems() {
        return items;
    }

    public int getTotalItems() {
        return totalItems;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    /**
     * 判断购物车是否为空
     */
    public boolean isEmpty() {
        return items.isEmpty();
    }
}