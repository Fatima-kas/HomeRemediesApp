/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.remedies.servlet;

import com.remidies.dao.RemedyDAO;
import com.remidies.dao.RemedyDAO.Remedy;
import com.remidies.dao.CommentDAO;
import com.remidies.dao.CommentDAO.Comment;
import com.remidies.dao.RatingDAO;
import com.remidies.dao.FavoriteDAO;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

public class AddRemedyServlet extends HttpServlet {
    
    private RemedyDAO remedyDAO;
    private CommentDAO commentDAO;
    private RatingDAO ratingDAO;
    private FavoriteDAO favoriteDAO;
    
    @Override
    public void init() throws ServletException {
        remedyDAO = new RemedyDAO();
        commentDAO = new CommentDAO();
        ratingDAO = new RatingDAO();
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
        
        String remedyIdParam = request.getParameter("id");
        
        if (remedyIdParam == null || remedyIdParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }
        
        try {
            int remedyId = Integer.parseInt(remedyIdParam);
            
            // Get remedy details
            Remedy remedy = remedyDAO.getRemedyById(remedyId);
            
            if (remedy == null) {
                request.setAttribute("error", "Remedy not found");
                request.getRequestDispatcher("/error.jsp").forward(request, response);
                return;
            }
            
            // Get comments for this remedy
            List<Comment> comments = commentDAO.getRemedyComments(remedyId);
            
            // Get user's rating for this remedy (if any)
            Integer userId = (Integer) session.getAttribute("userId");
            if (userId != null) {
                RatingDAO.Rating userRating = ratingDAO.getUserRating(userId, remedyId);
                request.setAttribute("userRating", userRating);
                
                // Check if remedy is in user's favorites
                boolean isFavorite = favoriteDAO.isFavorite(userId, remedyId);
                request.setAttribute("isFavorite", isFavorite);
            }
            
            // Get additional statistics
            int commentCount = commentDAO.getCommentCount(remedyId);
            int ratingCount = ratingDAO.getRatingCount(remedyId);
            
            // Set attributes
            request.setAttribute("remedy", remedy);
            request.setAttribute("comments", comments);
            request.setAttribute("commentCount", commentCount);
            request.setAttribute("ratingCount", ratingCount);
            
            // Forward to JSP
            request.getRequestDispatcher("/remedy.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/home");
        }
    }
}