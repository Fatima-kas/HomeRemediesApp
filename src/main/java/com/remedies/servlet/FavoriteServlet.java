/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.remedies.servlet;

import com.remidies.dao.FavoriteDAO;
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

//@WebServlet("/favorite")
public class FavoriteServlet extends HttpServlet {
    
    private FavoriteDAO favoriteDAO;
    private Gson gson;
    
    @Override
    public void init() throws ServletException {
        favoriteDAO = new FavoriteDAO();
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
        String action = request.getParameter("action");
        
        if (remedyIdParam == null || action == null) {
            result.put("success", false);
            result.put("message", "Missing parameters");
            response.getWriter().write(gson.toJson(result));
            return;
        }
        
        try {
            int remedyId = Integer.parseInt(remedyIdParam);
            Integer userId = (Integer) session.getAttribute("userId");
            
            boolean success = false;
            
            if ("add".equals(action)) {
                success = favoriteDAO.addToFavorites(userId, remedyId);
            } else if ("remove".equals(action)) {
                success = favoriteDAO.removeFromFavorites(userId, remedyId);
            }
            
            result.put("success", success);
            if (success) {
                result.put("message", "add".equals(action) ? "Added to favorites" : "Removed from favorites");
            } else {
                result.put("message", "Operation failed");
            }
            
        } catch (NumberFormatException e) {
            result.put("success", false);
            result.put("message", "Invalid remedy ID");
        }
        
        response.getWriter().write(gson.toJson(result));
    }
}