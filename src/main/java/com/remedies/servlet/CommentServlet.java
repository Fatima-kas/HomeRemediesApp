/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.remedies.servlet;

import com.remidies.dao.CommentDAO;
import com.google.gson.Gson;
import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

//@WebServlet("/comment")
public class CommentServlet extends HttpServlet {
    
    private CommentDAO commentDAO;
    private Gson gson;
    
    @Override
    public void init() throws ServletException {
        commentDAO = new CommentDAO();
        gson = new Gson();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        Map<String, Object> result = new HashMap<>();
        
        // Check if user is logged in
        if (session.getAttribute("user") == null) {
            result.put("success", false);
            result.put("message", "User not logged in");
            response.getWriter().write(gson.toJson(result));
            return;
        }
        
        String remedyIdParam = request.getParameter("remedyId");
        String comment = request.getParameter("comment");
        
        if (remedyIdParam == null || comment == null || comment.trim().isEmpty()) {
            result.put("success", false);
            result.put("message", "Missing or empty comment");
            response.getWriter().write(gson.toJson(result));
            return;
        }
        
        try {
            int remedyId = Integer.parseInt(remedyIdParam);
            Integer userId = (Integer) session.getAttribute("userId");
            
            boolean success = commentDAO.addComment(userId, remedyId, comment.trim());
            
            if (success) {
                result.put("success", true);
                result.put("message", "Comment added successfully");
            } else {
                result.put("success", false);
                result.put("message", "Failed to add comment");
            }
            
        } catch (NumberFormatException e) {
            result.put("success", false);
            result.put("message", "Invalid remedy ID");
        }
        
        response.getWriter().write(gson.toJson(result));
    }
    
    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        Map<String, Object> result = new HashMap<>();
        
        // Check if user is logged in
        if (session.getAttribute("user") == null) {
            result.put("success", false);
            result.put("message", "User not logged in");
            response.getWriter().write(gson.toJson(result));
            return;
        }
        
        String commentIdParam = request.getParameter("commentId");
        
        if (commentIdParam == null) {
            result.put("success", false);
            result.put("message", "Missing comment ID");
            response.getWriter().write(gson.toJson(result));
            return;
        }
        
        try {
            int commentId = Integer.parseInt(commentIdParam);
            Integer userId = (Integer) session.getAttribute("userId");
            
            boolean success = commentDAO.deleteComment(commentId, userId);
            
            if (success) {
                result.put("success", true);
                result.put("message", "Comment deleted successfully");
            } else {
                result.put("success", false);
                result.put("message", "Failed to delete comment or unauthorized");
            }
            
        } catch (NumberFormatException e) {
            result.put("success", false);
            result.put("message", "Invalid comment ID");
        }
        
        response.getWriter().write(gson.toJson(result));
    }
}