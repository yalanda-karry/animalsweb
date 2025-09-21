package com.zoo.controller;

import com.zoo.model.ShoppingCart;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        // 获取购物车
        ShoppingCart cart = (ShoppingCart) session.getAttribute("cart");

        // 检查购物车是否为空
        if (cart == null || cart.getItems().isEmpty()) {
            // 如果购物车为空，重定向回购物车页面
            response.sendRedirect(request.getContextPath() + "/views/cart.jsp");
            return;
        }

        // 将购物车对象传递到订单确认页面
        request.setAttribute("cart", cart);
        request.getRequestDispatcher("/views/checkout.jsp").forward(request, response);
    }
}
