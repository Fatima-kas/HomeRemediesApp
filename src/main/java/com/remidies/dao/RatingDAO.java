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

public class RatingDAO {
    
    public static class Rating {
        private int id;
        private int userId;
        private int remedyId;
        private int rating;
        private String createdAt;
        
        // Constructors
        public Rating() {}
        
        public Rating(int userId, int remedyId, int rating) {
            this.userId = userId;
            this.remedyId = remedyId;
            this.rating = rating;
        }
        
        // Getters and Setters
        public int getId() { return id; }
        public void setId(int id) { this.id = id; }
        
        public int getUserId() { return userId; }
        public void setUserId(int userId) { this.userId = userId; }
        
        public int getRemedyId() { return remedyId; }
        public void setRemedyId(int remedyId) { this.remedyId = remedyId; }
        
        public int getRating() { return rating; }
        public void setRating(int rating) { this.rating = rating; }
        
        public String getCreatedAt() { return createdAt; }
        public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }
    }
    
    public boolean addOrUpdateRating(int userId, int remedyId, int rating) {
        // Check if rating already exists
        var checkSql = "SELECT id FROM ratings WHERE user_id = ? AND remedy_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
            
            checkStmt.setInt(1, userId);
            checkStmt.setInt(2, remedyId);
            
            ResultSet rs = checkStmt.executeQuery();
            
            if (rs.next()) {
                // Update existing rating
                var updateSql = "UPDATE ratings SET rating = ? WHERE user_id = ? AND remedy_id = ?";
                
                try (PreparedStatement updateStmt = conn.prepareStatement(updateSql)) {
                    updateStmt.setInt(1, rating);
                    updateStmt.setInt(2, userId);
                    updateStmt.setInt(3, remedyId);
                    
                    return updateStmt.executeUpdate() > 0;
                }
            } else {
                // Insert new rating
                var insertSql = "INSERT INTO ratings (user_id, remedy_id, rating) VALUES (?, ?, ?)";
                
                try (PreparedStatement insertStmt = conn.prepareStatement(insertSql)) {
                    insertStmt.setInt(1, userId);
                    insertStmt.setInt(2, remedyId);
                    insertStmt.setInt(3, rating);
                    
                    return insertStmt.executeUpdate() > 0;
                }
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public Rating getUserRating(int userId, int remedyId) {
        var sql = "SELECT * FROM ratings WHERE user_id = ? AND remedy_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            stmt.setInt(2, remedyId);
            
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                Rating rating = new Rating();
                rating.setId(rs.getInt("id"));
                rating.setUserId(rs.getInt("user_id"));
                rating.setRemedyId(rs.getInt("remedy_id"));
                rating.setRating(rs.getInt("rating"));
                rating.setCreatedAt(rs.getString("created_at"));
                return rating;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    public double getAverageRating(int remedyId) {
        var sql = "SELECT AVG(rating) as avg_rating FROM ratings WHERE remedy_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, remedyId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getDouble("avg_rating");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return 0.0;
    }
    
    public int getRatingCount(int remedyId) {
        var sql = "SELECT COUNT(*) as count FROM ratings WHERE remedy_id = ?";
        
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