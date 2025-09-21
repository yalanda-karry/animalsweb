package com.zoo.controller;

import com.zoo.model.Animal;
import com.zoo.model.AnimalService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/als")
public class AnimalListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String category = request.getParameter("category");
        AnimalService animalService = new AnimalService();
        List<Animal> animals = new ArrayList<>();

        // 获取动物列表
        if (category != null && !category.isEmpty()) {
            animals = animalService.getAnimalsByCategory(category);
            request.setAttribute("category", category);
        } else {
            animals = animalService.getAllAnimals();
        }

        // 分页逻辑修复
        int pageSize = 1;
        int totalCount = animals.size();
        int totalPages = (totalCount + pageSize - 1) / pageSize;
        int currentPage = 1;

        // 获取当前页码并校验
        String pageStr = request.getParameter("page");
        if (pageStr != null && !pageStr.isEmpty()) {
            try {
                currentPage = Integer.parseInt(pageStr);
                currentPage = Math.max(1, Math.min(currentPage, totalPages)); // 确保页码在有效范围
            } catch (NumberFormatException e) {
                currentPage = 1;
            }
        }

        // 计算分页索引
        int startIndex = (currentPage - 1) * pageSize;
        int endIndex = Math.min(startIndex + pageSize, totalCount);
        List<Animal> paginatedAnimals = new ArrayList<>();
        if (startIndex < endIndex) {
            paginatedAnimals = animals.subList(startIndex, endIndex);
        }

        StringBuilder prevUrl = new StringBuilder(request.getContextPath() + "/als");
        StringBuilder nextUrl = new StringBuilder(request.getContextPath() + "/als");
        if (category != null && !category.isEmpty()) {
            prevUrl.append("?category=").append(category);
            nextUrl.append("?category=").append(category);
        }
        if (currentPage > 1) {
            prevUrl.append(prevUrl.toString().contains("?") ? "&" : "?").append("page=").append(currentPage - 1);
        }
        if (currentPage < totalPages) {
            nextUrl.append(nextUrl.toString().contains("?") ? "&" : "?").append("page=").append(currentPage + 1);
        }

        // 计算页码显示范围
        int startPage = Math.max(1, currentPage - 2);
        int endPage = Math.min(totalPages, currentPage + 2);

        request.setAttribute("animals", paginatedAnimals); // 修复：使用分页数据
        request.setAttribute("currentPage", currentPage);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("total", totalCount);
        request.setAttribute("prevUrl", prevUrl.toString());
        request.setAttribute("nextUrl", nextUrl.toString());
        request.setAttribute("startPage", startPage);
        request.setAttribute("endPage", endPage);

        request.getRequestDispatcher("/views/animals.jsp").forward(request, response);
    }
}