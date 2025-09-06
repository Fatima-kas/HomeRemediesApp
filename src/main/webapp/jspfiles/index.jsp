<%-- 
    Document   : index
    Created on : 2 Sept 2025, 1:10:05 am
    Author     : musta
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/resources/css/style.css">

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - Natural Remedies Dashboard</title>
    <link rel="stylesheet" href="resources/css/styles.css">
    <link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css"
      crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css" />

</head>
<body data-page="home">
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
                <div class="mobile-menu">
                    <i class="fas fa-bars"></i>
                </div>
            </div>
        </nav>
    </header>

    <!-- Page Container -->
    <div class="page-container">
        <!-- Page Header -->
        <div class="page-header">
            <div class="container">
                <h1 class="page-title">Natural Remedies Dashboard</h1>
                <p class="page-subtitle">Discover, share, and save nature's healing solutions</p>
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
                               placeholder="Search remedies by condition, ingredient, or keyword..."
                               value="${param.q}">
                        <button type="submit" class="btn btn-primary search-btn">
                            <i class="fas fa-search"></i>
                            Search
                        </button>
                    </form>
                </div>
            </div>
        </section>

        <!-- Main Content -->
        <div class="main-content">
            <div class="container">
                
                <!-- Quick Actions -->
                <div class="quick-actions" style="margin-bottom: 3rem;">
                    <div class="actions-grid" style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1.5rem;">
                        <a href="add-remedy" class="action-card">
                            <div class="action-icon">
                                <i class="fas fa-plus"></i>
                            </div>
                            <h3>Add New Remedy</h3>
                            <p>Share your natural healing knowledge</p>
                        </a>
                        
                        <a href="favorites" class="action-card">
                            <div class="action-icon">
                                <i class="fas fa-heart"></i>
                            </div>
                            <h3>My Favorites</h3>
                            <p>View your saved remedies</p>
                        </a>
                        
                        <a href="search" class="action-card">
                            <div class="action-icon">
                                <i class="fas fa-search"></i>
                            </div>
                            <h3>Browse All</h3>
                            <p>Explore all remedies</p>
                        </a>
                    </div>
                </div>

                <!-- Recent Remedies -->
                <div class="remedies-section">
                    <div class="section-header">
                        <h2 class="section-title">Latest Remedies</h2>
                        <p class="section-description">Discover the newest natural healing solutions shared by our community</p>
                    </div>

                    <c:choose>
                        <c:when test="${not empty remedies}">
                            <div class="remedies-grid">
                                <c:forEach var="remedy" items="${remedies}" varStatus="status">
                                    <c:if test="${status.index < 12}"> <!-- Limit to 12 remedies on home page -->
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
                                                                <c:if test="${ingredientStatus.index < 3}">
                                                                    <span class="ingredient-tag">${ingredient}</span>
                                                                </c:if>
                                                            </c:forEach>
                                                            <c:if test="${remedy.ingredients.size() > 3}">
                                                                <span class="ingredient-tag">+${remedy.ingredients.size() - 3} more</span>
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
                                    </c:if>
                                </c:forEach>
                            </div>
                            
                            <div class="text-center" style="margin-top: 3rem;">
                                <a href="search" class="btn btn-outline btn-large">
                                    <i class="fas fa-th-large"></i>
                                    View All Remedies
                                </a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="empty-state">
                                <i class="fas fa-seedling"></i>
                                <h3>No remedies found</h3>
                                <p>Be the first to share a natural remedy with our community!</p>
                                <a href="add-remedy" class="btn btn-primary btn-large">
                                    <i class="fas fa-plus"></i>
                                    Add First Remedy
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <div class="footer-logo">
                        <i class="fas fa-leaf"></i>
                        <span>Home Remedies</span>
                    </div>
                    <p>Connecting people with nature's healing power through traditional wisdom and modern community.</p>
                </div>
                
                <div class="footer-section">
                    <h4>Quick Links</h4>
                    <ul>
                        <li><a href="home">Dashboard</a></li>
                        <li><a href="search">Browse Remedies</a></li>
                        <li><a href="add-remedy">Add Remedy</a></li>
                        <li><a href="favorites">My Favorites</a></li>
                    </ul>
                </div>
            </div>
            
            <div class="footer-bottom">
                <p>&copy; 2025 Home Remedies. All rights reserved.</p>
                <p class="disclaimer">
                    <strong>Disclaimer:</strong> The information provided is for educational purposes only and 
                    should not replace professional medical advice.
                </p>
            </div>
        </div>
    </footer>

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
    
    .quick-actions .action-card {
        background: white;
        padding: 2rem;
        border-radius: 15px;
        text-align: center;
        text-decoration: none;
        color: inherit;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        border: 1px solid #f0f0f0;
    }
    
    .quick-actions .action-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
    }
    
    .quick-actions .action-icon {
        width: 70px;
        height: 70px;
        background: linear-gradient(135deg, #4a7c59, #5d9c6c);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 1rem;
        color: white;
        font-size: 1.5rem;
    }
    
    .quick-actions .action-card h3 {
        color: #2d5016;
        font-size: 1.2rem;
        font-weight: 600;
        margin-bottom: 0.5rem;
    }
    
    .quick-actions .action-card p {
        color: #666;
        font-size: 0.9rem;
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