<%-- 
    Document   : search
    Created on : 2 Sept 2025, 1:21:33 am
    Author     : musta
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Remedies - Home Remedies</title>
    <link rel="stylesheet" href="resources/css/styles.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body data-page="search">
    <!-- Header -->
    <header class="header">
        <nav class="navbar">
            <div class="nav-container">
                <div class="nav-logo">
                    <i class="fas fa-leaf"></i>
                    <span>Home Remedies</span>
                </div>
                <div class="nav-links">
                    <a href="home" class="nav-link">Home</a>
                    <a href="search" class="nav-link">Search</a>
                    <a href="add-remedy" class="nav-link">Add Remedy</a>
                    <a href="favorites" class="nav-link">My Favorites</a>
                    <div class="user-menu">
                        <span class="user-greeting">Welcome, ${sessionScope.userName}!</span>
                        <a href="login?logout=true" class="btn btn-secondary" onclick="return confirm('Are you sure you want to logout?')">
                            <i class="fas fa-sign-out-alt"></i>
                            Logout
                        </a>
                    </div>
                </div>
            </div>
        </nav>
    </header>

    <!-- Page Container -->
    <div class="page-container">
        <!-- Page Header -->
        <div class="page-header">
            <div class="container">
                <h1 class="page-title">Search Natural Remedies</h1>
                <p class="page-subtitle">Find the perfect remedy for your health needs</p>
            </div>
        </div>

        <!-- Search Section -->
        <section class="search-section">
            <div class="container">
                <div class="search-container">
                    <form class="search-form" action="search" method="get">
                        <input type="text" 
                               name="q" 
                               class="search-input" 
                               placeholder="Search by condition, ingredient, or keyword..."
                               value="${searchQuery}">
                        <button type="submit" class="btn btn-primary search-btn">
                            <i class="fas fa-search"></i>
                            Search
                        </button>
                    </form>
                </div>
                
                <c:if test="${searchPerformed}">
                    <div class="search-info" style="text-align: center; margin-top: 1rem; color: #666;">
                        <c:choose>
                            <c:when test="${not empty remedies}">
                                <p>Found ${remedies.size()} ${remedies.size() == 1 ? 'remedy' : 'remedies'} 
                                   <c:if test="${not empty searchQuery}">for "<strong>${searchQuery}</strong>"</c:if>
                                </p>
                            </c:when>
                            <c:otherwise>
                                <p>No remedies found 
                                   <c:if test="${not empty searchQuery}">for "<strong>${searchQuery}</strong>"</c:if>
                                </p>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </c:if>
            </div>
        </section>

        <!-- Main Content -->
        <div class="main-content">
            <div class="container">
                <c:choose>
                    <c:when test="${not empty remedies}">
                        <div class="remedies-grid">
                            <c:forEach var="remedy" items="${remedies}">
                                <div class="remedy-card" data-remedy-id="${remedy.id}">
                                    <div class="remedy-image">
                                        <c:choose>
                                            <c:when test="${not empty remedy.imageUrl}">
                                                <img src="${remedy.imageUrl}" alt="${remedy.title}" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                                <div style="display: none; width: 100%; height: 100%; align-items: center; justify-content: center;">
                                                    <i class="fas fa-leaf"></i>
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <i class="fas fa-leaf"></i>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    
                                    <div class="remedy-content">
                                        <h3 class="remedy-title">${remedy.title}</h3>
                                        <p class="remedy-description">
                                            <c:choose>
                                                <c:when test="${remedy.description.length() > 120}">
                                                    ${remedy.description.substring(0, 120)}...
                                                </c:when>
                                                <c:otherwise>
                                                    ${remedy.description}
                                                </c:otherwise>
                                            </c:choose>
                                        </p>
                                        
                                        <c:if test="${not empty remedy.ingredients}">
                                            <div class="ingredients">
                                                <div class="ingredients-title">
                                                    <i class="fas fa-seedling"></i>
                                                    Ingredients:
                                                </div>
                                                <div class="ingredients-list">
                                                    <c:forEach var="ingredient" items="${remedy.ingredients}" varStatus="ingredientStatus">
                                                        <c:if test="${ingredientStatus.index < 4}">
                                                            <span class="ingredient-tag">${ingredient}</span>
                                                        </c:if>
                                                    </c:forEach>
                                                    <c:if test="${remedy.ingredients.size() > 4}">
                                                        <span class="ingredient-tag">+${remedy.ingredients.size() - 4} more</span>
                                                    </c:if>
                                                </div>
                                            </div>
                                        </c:if>
                                        
                                        <div class="remedy-meta">
                                            <div class="remedy-author">
                                                <i class="fas fa-user"></i>
                                                <span>${remedy.creatorName}</span>
                                            </div>
                                            <div class="remedy-rating">
                                                <i class="fas fa-star"></i>
                                                <span><fmt:formatNumber value="${remedy.averageRating}" maxFractionDigits="1"/></span>
                                            </div>
                                        </div>
                                        
                                        <div class="remedy-actions">
                                            <a href="remedy?id=${remedy.id}" class="btn btn-primary btn-small">
                                                <i class="fas fa-eye"></i>
                                                View Details
                                            </a>
                                            <button class="btn btn-icon favorite-btn" 
                                                    data-remedy-id="${remedy.id}" 
                                                    data-tooltip="Add to favorites">
                                                <i class="fas fa-heart"></i>
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:when test="${searchPerformed}">
                        <div class="empty-state">
                            <i class="fas fa-search"></i>
                            <h3>No remedies found</h3>
                            <p>Try searching with different keywords or browse all remedies</p>
                            <div style="display: flex; gap: 1rem; justify-content: center; margin-top: 2rem;">
                                <a href="search" class="btn btn-outline">
                                    <i class="fas fa-th-large"></i>
                                    Browse All
                                </a>
                                <a href="add-remedy" class="btn btn-primary">
                                    <i class="fas fa-plus"></i>
                                    Add Remedy
                                </a>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="remedies-grid">
                            <c:forEach var="remedy" items="${remedies}">
                                <div class="remedy-card" data-remedy-id="${remedy.id}">
                                    <div class="remedy-image">
                                        <c:choose>
                                            <c:when test="${not empty remedy.imageUrl}">
                                                <img src="${remedy.imageUrl}" alt="${remedy.title}" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                                <div style="display: none; width: 100%; height: 100%; align-items: center; justify-content: center;">
                                                    <i class="fas fa-leaf"></i>
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <i class="fas fa-leaf"></i>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    
                                    <div class="remedy-content">
                                        <h3 class="remedy-title">${remedy.title}</h3>
                                        <p class="remedy-description">
                                            <c:choose>
                                                <c:when test="${remedy.description.length() > 120}">
                                                    ${remedy.description.substring(0, 120)}...
                                                </c:when>
                                                <c:otherwise>
                                                    ${remedy.description}
                                                </c:otherwise>
                                            </c:choose>
                                        </p>
                                        
                                        <c:if test="${not empty remedy.ingredients}">
                                            <div class="ingredients">
                                                <div class="ingredients-title">
                                                    <i class="fas fa-seedling"></i>
                                                    Ingredients:
                                                </div>
                                                <div class="ingredients-list">
                                                    <c:forEach var="ingredient" items="${remedy.ingredients}" varStatus="ingredientStatus">
                                                        <c:if test="${ingredientStatus.index < 4}">
                                                            <span class="ingredient-tag">${ingredient}</span>
                                                        </c:if>
                                                    </c:forEach>
                                                    <c:if test="${remedy.ingredients.size() > 4}">
                                                        <span class="ingredient-tag">+${remedy.ingredients.size() - 4} more</span>
                                                    </c:if>
                                                </div>
                                            </div>
                                        </c:if>
                                        
                                        <div class="remedy-meta">
                                            <div class="remedy-author">
                                                <i class="fas fa-user"></i>
                                                <span>${remedy.creatorName}</span>
                                            </div>
                                            <div class="remedy-rating">
                                                <i class="fas fa-star"></i>
                                                <span><fmt:formatNumber value="${remedy.averageRating}" maxFractionDigits="1"/></span>
                                            </div>
                                        </div>
                                        
                                        <div class="remedy-actions">
                                            <a href="remedy?id=${remedy.id}" class="btn btn-primary btn-small">
                                                <i class="fas fa-eye"></i>
                                                View Details
                                            </a>
                                            <button class="btn btn-icon favorite-btn" 
                                                    data-remedy-id="${remedy.id}" 
                                                    data-tooltip="Add to favorites">
                                                <i class="fas fa-heart"></i>
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <script src="resources/js/main.js"></script>
    
    <style>
    .user-menu {
        display: flex;
        align-items: center;
        gap: 1rem;
    }
    
    .user-greeting {
        color: #2d5016;
        font-weight: 600;
    }
    
    .search-info {
        background: white;
        padding: 1rem;
        border-radius: 10px;
        border: 1px solid #e8f5e8;
        margin-top: 1rem;
    }
    
    @media (max-width: 768px) {
        .user-menu {
            flex-direction: column;
            align-items: flex-start;
            gap: 0.5rem;
        }
        
        .nav-links {
            flex-direction: column;
            align-items: flex-start;
        }
    }
    </style>
</body>
</html>
