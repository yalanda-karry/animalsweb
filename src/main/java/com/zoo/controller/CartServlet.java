package com.zoo.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.zoo.model.ShoppingCart;
import com.zoo.model.Ticket;
import com.zoo.model.TicketService;
import com.zoo.model.TicketServiceImpl;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private TicketService ticketService = new TicketServiceImpl();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String ticketIdStr = request.getParameter("ticketId");
        String quantityStr = request.getParameter("quantity");

        if (ticketIdStr != null && !ticketIdStr.isEmpty()) {
            try {
                int ticketId = Integer.parseInt(ticketIdStr);
                int quantity = quantityStr != null ? Integer.parseInt(quantityStr) : 1;

                Ticket ticket = ticketService.getTicketById(ticketId);
                if (ticket != null) {
                    HttpSession session = request.getSession();
                    // 将 Cart 替换为 ShoppingCart
                    ShoppingCart cart = (ShoppingCart) session.getAttribute("cart");
                    if (cart == null) {
                        cart = new ShoppingCart();
                        session.setAttribute("cart", cart);
                    }
                    cart.addItem(ticket, quantity);
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect(request.getContextPath() + "/views/cart.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        String ticketIdStr = request.getParameter("ticketId");
        String quantityStr = request.getParameter("quantity");

        System.out.println("收到请求 - action: " + action + ", ticketId: " + ticketIdStr + ", quantity: " + quantityStr);

        HttpSession session = request.getSession();
        ShoppingCart cart = (ShoppingCart) session.getAttribute("cart");
        if (cart == null) {
            cart = new ShoppingCart();
            session.setAttribute("cart", cart);
        }

        try {
            if ("update".equals(action) && quantityStr != null && !quantityStr.isEmpty()) {
                int ticketId = Integer.parseInt(ticketIdStr);
                int quantity = Integer.parseInt(quantityStr);
                if (quantity >= 1 && quantity <= 10) {
                    Ticket ticket = ticketService.getTicketById(ticketId);
                    if (ticket != null) {
                        cart.updateItem(ticket, quantity);
                        System.out.println("更新成功 - 新数量: " + quantity);
                    } else {
                        System.out.println("更新失败 - 未找到门票: " + ticketId);
                    }
                } else {
                    System.out.println("更新失败 - 数量超出范围: " + quantityStr);
                }
            } else if ("remove".equals(action) && ticketIdStr != null && !ticketIdStr.isEmpty()) {
                int ticketId = Integer.parseInt(ticketIdStr);
                cart.removeItem(ticketId);
                System.out.println("删除成功 - 门票 ID: " + ticketId);
            } else if ("clear".equals(action)) {
                cart.clear();
                System.out.println("购物车已清空");
            } else {
                System.out.println("请求参数异常，未处理");
            }
        } catch (NumberFormatException e) {
            e.printStackTrace();
            System.out.println("参数格式错误: " + e.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/views/cart.jsp");
    }
}