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
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class RemedyDAO {
    
    public static class Remedy {
        private int id;
        private String title;
        private String description;
        private String imageUrl;
        private int createdBy;
        private String createdAt;
        private String creatorName;
        private double averageRating;
        private List<String> ingredients;
        
        // Constructors
        public Remedy() {
            this.ingredients = new ArrayList<>();
        }
        
        // Getters and Setters
        public int getId() { return id; }
        public void setId(int id) { this.id = id; }
        
        public String getTitle() { return title; }
        public void setTitle(String title) { this.title = title; }
        
        public String getDescription() { return description; }
        public void setDescription(String description) { this.description = description; }
        
        public String getImageUrl() { return imageUrl; }
        public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
        
        public int getCreatedBy() { return createdBy; }
        public void setCreatedBy(int createdBy) { this.createdBy = createdBy; }
        
        public String getCreatedAt() { return createdAt; }
        public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }
        
        public String getCreatorName() { return creatorName; }
        public void setCreatorName(String creatorName) { this.creatorName = creatorName; }
        
        public double getAverageRating() { return averageRating; }
        public void setAverageRating(double averageRating) { this.averageRating = averageRating; }
        
        public List<String> getIngredients() { return ingredients; }
        public void setIngredients(List<String> ingredients) { this.ingredients = ingredients; }
    }
    
    public List<Remedy> getAllRemedies() {
        var remedies = new ArrayList<Remedy>();
        var sql = """
            SELECT r.*, u.name as creator_name, 
                   COALESCE(AVG(rt.rating), 0) as avg_rating
            FROM remedies r 
            LEFT JOIN users u ON r.created_by = u.id 
            LEFT JOIN ratings rt ON r.id = rt.remedy_id
            GROUP BY r.id, u.name
            ORDER BY r.created_at DESC
            """;
        
        try (Connection conn = DBUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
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
                
                // Get ingredients for this remedy
                remedy.setIngredients(getRemedyIngredients(remedy.getId()));
                
                remedies.add(remedy);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return remedies;
    }
    
    public Remedy getRemedyById(int id) {
        var sql = """
            SELECT r.*, u.name as creator_name, 
                   COALESCE(AVG(rt.rating), 0) as avg_rating
            FROM remedies r 
            LEFT JOIN users u ON r.created_by = u.id 
            LEFT JOIN ratings rt ON r.id = rt.remedy_id
            WHERE r.id = ?
            GROUP BY r.id, u.name
            """;
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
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
                
                return remedy;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    public List<Remedy> searchRemedies(String query) {
        var remedies = new ArrayList<Remedy>();
        var sql = """
            SELECT DISTINCT r.*, u.name as creator_name, 
                   COALESCE(AVG(rt.rating), 0) as avg_rating
            FROM remedies r 
            LEFT JOIN users u ON r.created_by = u.id 
            LEFT JOIN ratings rt ON r.id = rt.remedy_id
            LEFT JOIN remedy_ingredients ri ON r.id = ri.remedy_id
            LEFT JOIN ingredients i ON ri.ingredient_id = i.id
            WHERE r.title LIKE ? OR r.description LIKE ? OR i.name LIKE ?
            GROUP BY r.id, u.name
            ORDER BY r.created_at DESC
            """;
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            String searchPattern = "%" + query + "%";
            stmt.setString(1, searchPattern);
            stmt.setString(2, searchPattern);
            stmt.setString(3, searchPattern);
            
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
                
                remedy.setIngredients(getRemedyIngredients(remedy.getId()));
                
                remedies.add(remedy);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return remedies;
    }
    
    public int addRemedy(String title, String description, String imageUrl, int createdBy, List<String> ingredients) {
        var sql = "INSERT INTO remedies (title, description, image_url, created_by) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setString(1, title);
            stmt.setString(2, description);
            stmt.setString(3, imageUrl);
            stmt.setInt(4, createdBy);
            
            int affectedRows = stmt.executeUpdate();
            
            if (affectedRows > 0) {
                ResultSet generatedKeys = stmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    int remedyId = generatedKeys.getInt(1);
                    
                    // Add ingredients
                    addIngredientsToRemedy(remedyId, ingredients);
                    
                    return remedyId;
                }
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return -1;
    }
    
    private void addIngredientsToRemedy(int remedyId, List<String> ingredients) {
        for (String ingredient : ingredients) {
            int ingredientId = getOrCreateIngredient(ingredient.trim());
            if (ingredientId > 0) {
                linkRemedyIngredient(remedyId, ingredientId);
            }
        }
    }
    
    private int getOrCreateIngredient(String name) {
        // First check if ingredient exists
        var selectSql = "SELECT id FROM ingredients WHERE name = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(selectSql)) {
            
            stmt.setString(1, name);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt("id");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        // If doesn't exist, create it
        var insertSql = "INSERT INTO ingredients (name) VALUES (?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setString(1, name);
            
            if (stmt.executeUpdate() > 0) {
                ResultSet generatedKeys = stmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    return generatedKeys.getInt(1);
                }
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return -1;
    }
    
    private void linkRemedyIngredient(int remedyId, int ingredientId) {
        var sql = "INSERT IGNORE INTO remedy_ingredients (remedy_id, ingredient_id) VALUES (?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, remedyId);
            stmt.setInt(2, ingredientId);
            stmt.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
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
