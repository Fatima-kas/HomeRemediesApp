/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.remedies.servlet;

import com.remidies.dao.RemedyDAO;
import com.remidies.dao.RemedyDAO.Remedy;
import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

//@WebServlet("/search")
public class SearchServlet extends HttpServlet {
    
    private RemedyDAO remedyDAO;
    
    @Override
    public void init() throws ServletException {
        remedyDAO = new RemedyDAO();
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
        
        String query = request.getParameter("q");
        
        if (query != null && !query.trim().isEmpty()) {
            // Perform search
            List<Remedy> remedies = remedyDAO.searchRemedies(query.trim());
            request.setAttribute("remedies", remedies);
            request.setAttribute("searchQuery", query);
            request.setAttribute("searchPerformed", true);
        } else {
            // No search query, show all remedies
            List<Remedy> remedies = remedyDAO.getAllRemedies();
            request.setAttribute("remedies", remedies);
            request.setAttribute("searchPerformed", false);
        }
        
        // Forward to search JSP
        request.getRequestDispatcher("/search.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}