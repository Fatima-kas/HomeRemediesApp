/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.remedies.servlet;

import com.remidies.dao.FavoriteDAO;
import com.remidies.dao.RemedyDAO.Remedy;
import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

//@WebServlet("/favorites")
public class FavoritesServlet extends HttpServlet {
    
    private FavoriteDAO favoriteDAO;
    
    @Override
    public void init() throws ServletException {
        favoriteDAO = new FavoriteDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        // Check if user is logged in
        if (session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        Integer userId = (Integer) session.getAttribute("userId");
        
        // Get user's favorite remedies
        List<Remedy> favorites = favoriteDAO.getUserFavorites(userId);
        request.setAttribute("favorites", favorites);
        
        // Forward to JSP
        request.getRequestDispatcher("/favorites.jsp").forward(request, response);
    }
}