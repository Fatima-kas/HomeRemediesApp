/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.remidies.dao;

import com.remidies.util.DBUtil;
import com.remidies.dao.RemedyDAO.Remedy;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class FavoriteDAO {
    
    public boolean addToFavorites(int userId, int remedyId) {
        var sql = "INSERT IGNORE INTO favorites (user_id, remedy_id) VALUES (?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            stmt.setInt(2, remedyId);
            
            return stmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean removeFromFavorites(int userId, int remedyId) {
        var sql = "DELETE FROM favorites WHERE user_id = ? AND remedy_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            stmt.setInt(2, remedyId);
            
            return stmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean isFavorite(int userId, int remedyId) {
        var sql = "SELECT COUNT(*) FROM favorites WHERE user_id = ? AND remedy_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            stmt.setInt(2, remedyId);
            
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public List<Remedy> getUserFavorites(int userId) {
        var favorites = new ArrayList<Remedy>();
        var sql = """
            SELECT r.*, u.name as creator_name, 
                   COALESCE(AVG(rt.rating), 0) as avg_rating
            FROM remedies r 
            JOIN favorites f ON r.id = f.remedy_id
            LEFT JOIN users u ON r.created_by = u.id 
            LEFT JOIN ratings rt ON r.id = rt.remedy_id
            WHERE f.user_id = ?
            GROUP BY r.id, u.name
            ORDER BY f.created_at DESC
            """;
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Remedy remedy = new Remedy();
                remedy.setId(rs.getInt("id"));
                remedy.setTitle(rs.getString("title"));
                remedy.setDescription(rs.getString("description"));
                remedy.setImageUrl(rs.getString("image_url"));
                remedy.setCreatedBy(rs.getInt("created_by"));
                remedy.setCreatedAt(rs.getString("created_at"));
                remedy.setCreatorName(rs.getString("creator_name"));
                remedy.setAverageRating(rs.getDouble("avg_rating"));
                
                // Get ingredients
                remedy.setIngredients(getRemedyIngredients(remedy.getId()));
                
                favorites.add(remedy);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return favorites;
    }
    
    private List<String> getRemedyIngredients(int remedyId) {
        var ingredients = new ArrayList<String>();
        var sql = """
            SELECT i.name 
            FROM ingredients i 
            JOIN remedy_ingredients ri ON i.id = ri.ingredient_id 
            WHERE ri.remedy_id = ?
            """;
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, remedyId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                ingredients.add(rs.getString("name"));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return ingredients;
    }
}