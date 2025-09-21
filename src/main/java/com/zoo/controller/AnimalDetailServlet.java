package com.zoo.controller;

import com.zoo.model.Animal;
import com.zoo.model.AnimalService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/als/detail")
public class AnimalDetailServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr != null &&!idStr.isEmpty()) {
            int id = Integer.parseInt(idStr);
            AnimalService animalService = new AnimalService();
            Animal animal = animalService.getAnimalById(id);
            request.setAttribute("animal", animal);
            request.getRequestDispatcher("/views/animal_detail.jsp").forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/als");
        }
    }
}