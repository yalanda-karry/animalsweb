package com.zoo.controller;

import com.zoo.model.Review;
import com.zoo.model.ReviewStore;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@WebServlet("/submitReview")
public class SubmitReviewServlet extends HttpServlet {
    private static final String UPLOAD_DIR = "/photo";
    private String uploadPath;
    private ServletFileUpload upload;

    @Override
    public void init() throws ServletException {
        super.init();
        uploadPath = getServletContext().getRealPath(UPLOAD_DIR);
        System.out.println("图片存储路径：" + uploadPath);
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }
        DiskFileItemFactory factory = new DiskFileItemFactory();
        factory.setRepository(uploadDir);
        upload = new ServletFileUpload(factory);
        upload.setFileSizeMax(5 * 1024 * 1024); // 5MB限制
        System.out.println("实际存储路径：" + uploadPath);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json; charset=UTF-8");

        Map<String, Object> result = new HashMap<>();

        if (!ServletFileUpload.isMultipartContent(request)) {
            result.put("success", false);
            result.put("message", "请求不是文件上传类型");
            sendJsonResponse(response, result);
            return;
        }

        try {
            List<FileItem> formItems = upload.parseRequest(request);
            if (formItems != null && !formItems.isEmpty()) {
                String username = null;
                int rating = 0;
                String content = null;
                String avatarFileName = null;

                Review review = new Review();

                for (FileItem item : formItems) {
                    if (item.isFormField()) {
                        String fieldName = item.getFieldName();
                        if ("username".equals(fieldName)) {
                            username = item.getString("UTF-8");
                        } else if ("rating".equals(fieldName)) {
                            rating = Integer.parseInt(item.getString());
                        } else if ("content".equals(fieldName)) {
                            content = item.getString("UTF-8");
                        }
                    } else {
                        if (!item.getName().isEmpty()) {
                            String fileName = UUID.randomUUID().toString() + getFileExtension(item.getName());
                            String filePath = uploadPath + File.separator + fileName;
                            File storeFile = new File(filePath);
                            try {
                                item.write(storeFile);
                                avatarFileName = fileName;
                                System.out.println("文件上传成功: " + filePath);
                            } catch (Exception e) {
                                e.printStackTrace();
                                result.put("success", false);
                                result.put("message", "文件上传失败: " + e.getMessage());
                                sendJsonResponse(response, result);
                                return;
                            }
                        }
                    }
                }
                review.setAvatar(avatarFileName);
                review.setUsername(username);
                review.setRating(rating);
                review.setContent(content);
                review.setCreateTime(new java.util.Date());
                ReviewStore.addReview(review);
                result.put("success", true);
                result.put("message", "评价提交成功");
                result.put("avatarUrl", request.getContextPath() + "/p/" + avatarFileName);
                System.out.println("文件已保存至：" + uploadPath);
                sendJsonResponse(response, result);
            }
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "提交评价失败: " + e.getMessage());
            sendJsonResponse(response, result);
        }
    }

    private void sendJsonResponse(HttpServletResponse response, Map<String, Object> result) throws IOException {
        PrintWriter out = response.getWriter();
        out.print("{");
        int i = 0;
        for (Map.Entry<String, Object> entry : result.entrySet()) {
            if (i > 0) out.print(",");
            out.print("\"" + entry.getKey() + "\":");
            if (entry.getValue() instanceof String) {
                out.print("\"" + entry.getValue().toString().replace("\"", "\\\"") + "\"");
            } else {
                out.print(entry.getValue());
            }
            i++;
        }
        out.print("}");
        out.flush();
    }

    private String getFileExtension(String fileName) {
        if (fileName == null || !fileName.contains(".")) {
            return ".jpg";
        }
        return fileName.substring(fileName.lastIndexOf("."));
    }
}