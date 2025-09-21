package com.zoo.model;

public class CartItem {
    private Ticket ticket;  // 门票信息
    private int quantity;   // 数量

    public CartItem(Ticket ticket, int quantity) {
        this.ticket = ticket;
        this.quantity = quantity;
    }

    /**
     * 计算小计金额
     * @return 小计金额
     */
    public double getSubtotal() {
        return ticket.getPrice() * quantity;
    }

    // getter和setter方法
    public Ticket getTicket() {
        return ticket;
    }

    public void setTicket(Ticket ticket) {
        this.ticket = ticket;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
}
