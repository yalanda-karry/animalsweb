package com.zoo.model;

/**
 * 门票类
 */
public class Ticket {
    private int id;
    private String type;
    private double price;
    private String description;

    // 构造方法
    public Ticket() {}

    public Ticket(int id, String type, double price, String description) {
        this.id = id;
        this.type = type;
        this.price = price;
        this.description = description;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}