/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.remedies.servlet;

import com.remidies.dao.RatingDAO;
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

//@WebServlet("/rating")
public class RatingServlet extends HttpServlet {
    
    private RatingDAO ratingDAO;
    private Gson gson;
    
    @Override
    public void init() throws ServletException {
        ratingDAO = new RatingDAO();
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
        String ratingParam = request.getParameter("rating");
        
        if (remedyIdParam == null || ratingParam == null) {
            result.put("success", false);
            result.put("message", "Missing parameters");
            response.getWriter().write(gson.toJson(result));
            return;
        }
        
        try {
            int remedyId = Integer.parseInt(remedyIdParam);
            int rating = Integer.parseInt(ratingParam);
            Integer userId = (Integer) session.getAttribute("userId");
            
            // Validate rating range
            if (rating < 1 || rating > 5) {
                result.put("success", false);
                result.put("message", "Rating must be between 1 and 5");
                response.getWriter().write(gson.toJson(result));
                return;
            }
            
            boolean success = ratingDAO.addOrUpdateRating(userId, remedyId, rating);
            
            if (success) {
                // Get updated average rating
                double averageRating = ratingDAO.getAverageRating(remedyId);
                
                result.put("success", true);
                result.put("message", "Rating submitted successfully");
                result.put("averageRating", averageRating);
            } else {
                result.put("success", false);
                result.put("message", "Failed to submit rating");
            }
            
        } catch (NumberFormatException e) {
            result.put("success", false);
            result.put("message", "Invalid parameters");
        }
        
        response.getWriter().write(gson.toJson(result));
    }
}