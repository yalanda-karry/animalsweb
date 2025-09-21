package com.zoo.controller;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
@WebServlet("/p/*")
public class PhotoServlet extends HttpServlet {
    private static final String PHOTO_DIR = "/photo";
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String photoName = request.getPathInfo().substring(1);
        String filePath = getServletContext().getRealPath(PHOTO_DIR) + File.separator + photoName;
        File photoFile = new File(filePath);
        if (!photoFile.exists() || !photoFile.isFile()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        String contentType = getServletContext().getMimeType(photoFile.getName());
        if (contentType == null) {
            contentType = "application/octet-stream";
        }
        response.setContentType(contentType);
        try (FileInputStream fis = new FileInputStream(photoFile);
             OutputStream os = response.getOutputStream()) {
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }
        }
    }
}