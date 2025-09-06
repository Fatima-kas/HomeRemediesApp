/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.remidies.dao;

import com.remidies.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CommentDAO {
    
    public static class Comment {
        private int id;
        private int userId;
        private int remedyId;
        private String comment;
        private String createdAt;
        private String userName;
        
        // Constructors
        public Comment() {}
        
        public Comment(int userId, int remedyId, String comment) {
            this.userId = userId;
            this.remedyId = remedyId;
            this.comment = comment;
        }
        
        // Getters and Setters
        public int getId() { return id; }
        public void setId(int id) { this.id = id; }
        
        public int getUserId() { return userId; }
        public void setUserId(int userId) { this.userId = userId; }
        
        public int getRemedyId() { return remedyId; }
        public void setRemedyId(int remedyId) { this.remedyId = remedyId; }
        
        public String getComment() { return comment; }
        public void setComment(String comment) { this.comment = comment; }
        
        public String getCreatedAt() { return createdAt; }
        public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }
        
        public String getUserName() { return userName; }
        public void setUserName(String userName) { this.userName = userName; }
    }
    
    public boolean addComment(int userId, int remedyId, String comment) {
        var sql = "INSERT INTO comments (user_id, remedy_id, comment) VALUES (?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            stmt.setInt(2, remedyId);
            stmt.setString(3, comment);
            
            return stmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Comment> getRemedyComments(int remedyId) {
        var comments = new ArrayList<Comment>();
        var sql = """
            SELECT c.*, u.name as user_name 
            FROM comments c 
            JOIN users u ON c.user_id = u.id 
            WHERE c.remedy_id = ? 
            ORDER BY c.created_at DESC
            """;
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, remedyId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Comment comment = new Comment();
                comment.setId(rs.getInt("id"));
                comment.setUserId(rs.getInt("user_id"));
                comment.setRemedyId(rs.getInt("remedy_id"));
                comment.setComment(rs.getString("comment"));
                comment.setCreatedAt(rs.getString("created_at"));
                comment.setUserName(rs.getString("user_name"));
                
                comments.add(comment);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return comments;
    }
    
    public boolean deleteComment(int commentId, int userId) {
        var sql = "DELETE FROM comments WHERE id = ? AND user_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, commentId);
            stmt.setInt(2, userId);
            
            return stmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public int getCommentCount(int remedyId) {
        var sql = "SELECT COUNT(*) as count FROM comments WHERE remedy_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, remedyId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt("count");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return 0;
    }
}
