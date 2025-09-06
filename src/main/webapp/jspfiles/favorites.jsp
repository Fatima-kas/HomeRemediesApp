<%-- 
    Document   : favorites
    Created on : 2 Sept 2025, 1:25:41 am
    Author     : musta
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Favorites - Home Remedies</title>
    <link rel="stylesheet" href="resources/css/styles.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body data-page="favorites">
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
                <h1 class="page-title">My Favorite Remedies</h1>
                <p class="page-subtitle">Your personal collection of trusted natural remedies</p>
            </div>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <div class="container">
                
                <!-- Favorites Stats -->
                <div class="favorites-stats">
                    <div class="stats-container">
                        <div class="stat-item">
                            <div class="stat-icon">
                                <i class="fas fa-heart"></i>
                            </div>
                            <div class="stat-content">
                                <div class="stat-number">${favorites.size()}</div>
                                <div class="stat-label">Favorite ${favorites.size() == 1 ? 'Remedy' : 'Remedies'}</div>
                            </div>
                        </div>
                        
                        <div class="stat-item">
                            <div class="stat-icon">
                                <i class="fas fa-bookmark"></i>
                            </div>
                            <div class="stat-content">
                                <div class="stat-number">Saved</div>
                                <div class="stat-label">For Quick Access</div>
                            </div>
                        </div>
                        
                        <div class="stat-item">
                            <div class="stat-icon">
                                <i class="fas fa-users"></i>
                            </div>
                            <div class="stat-content">
                                <div class="stat-number">Community</div>
                                <div class="stat-label">Trusted Sources</div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Favorites Content -->
                <div class="favorites-content">
                    <c:choose>
                        <c:when test="${not empty favorites}">
                            <div class="favorites-header">
                                <h2 class="section-title">Your Saved Remedies</h2>
                                <div class="favorites-actions">
                                    <a href="search" class="btn btn-outline">
                                        <i class="fas fa-plus"></i>
                                        Find More Remedies
                                    </a>
                                </div>
                            </div>
                            
                            <div class="remedies-grid">
                                <c:forEach var="remedy" items="${favorites}">
                                    <div class="remedy-card favorite-remedy" data-remedy-id="${remedy.id}">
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
                                            
                                            <!-- Favorite Badge -->
                                            <div class="favorite-badge">
                                                <i class="fas fa-heart"></i>
                                            </div>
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
                                                        Key Ingredients:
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
                                                <button class="btn btn-icon favorite-btn active" 
                                                        data-remedy-id="${remedy.id}" 
                                                        data-tooltip="Remove from favorites">
                                                    <i class="fas fa-heart"></i>
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="empty-favorites">
                                <div class="empty-icon">
                                    <i class="fas fa-heart-broken"></i>
                                </div>
                                <h2>No Favorites Yet</h2>
                                <p>You haven't saved any remedies to your favorites yet. Start exploring and save the ones you find helpful!</p>
                                
                                <div class="empty-actions">
                                    <a href="search" class="btn btn-primary btn-large">
                                        <i class="fas fa-search"></i>
                                        Browse Remedies
                                    </a>
                                    <a href="add-remedy" class="btn btn-outline btn-large">
                                        <i class="fas fa-plus"></i>
                                        Add Your Own
                                    </a>
                                </div>
                                
                                <!-- How to Add Favorites -->
                                <div class="how-to-favorites">
                                    <h3>How to Add Favorites</h3>
                                    <div class="how-to-steps">
                                        <div class="step">
                                            <div class="step-number">1</div>
                                            <div class="step-content">
                                                <h4>Find a Remedy</h4>
                                                <p>Browse or search for remedies that interest you</p>
                                            </div>
                                        </div>
                                        <div class="step">
                                            <div class="step-number">2</div>
                                            <div class="step-content">
                                                <h4>Click the Heart</h4>
                                                <p>Click the <i class="fas fa-heart" style="color: #e74c3c;"></i> icon on any remedy card</p>
                                            </div>
                                        </div>
                                        <div class="step">
                                            <div class="step-number">3</div>
                                            <div class="step-content">
                                                <h4>Access Anytime</h4>
                                                <p>Your favorites will appear here for quick access</p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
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
    
    .favorites-stats {
        background: white;
        border-radius: 15px;
        padding: 2rem;
        margin-bottom: 2rem;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    }
    
    .stats-container {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 2rem;
    }
    
    .stat-item {
        display: flex;
        align-items: center;
        gap: 1rem;
        padding: 1rem;
        background: #f8fdf8;
        border-radius: 10px;
        border: 1px solid #e8f5e8;
    }
    
    .stat-icon {
        width: 50px;
        height: 50px;
        background: linear-gradient(135deg, #4a7c59, #5d9c6c);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-size: 1.2rem;
    }
    
    .stat-number {
        font-size: 1.5rem;
        font-weight: 700;
        color: #2d5016;
        line-height: 1;
    }
    
    .stat-label {
        color: #666;
        font-size: 0.9rem;
        font-weight: 500;
    }
    
    .favorites-content {
        background: white;
        border-radius: 15px;
        padding: 2rem;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    }
    
    .favorites-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 2rem;
        padding-bottom: 1rem;
        border-bottom: 1px solid #f0f0f0;
    }
    
    .section-title {
        color: #2d5016;
        font-size: 1.5rem;
        font-weight: 700;
        margin: 0;
    }
    
    .favorite-remedy {
        position: relative;
    }
    
    .favorite-badge {
        position: absolute;
        top: 10px;
        right: 10px;
        background: #e74c3c;
        color: white;
        width: 30px;
        height: 30px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 0.8rem;
        box-shadow: 0 2px 10px rgba(231, 76, 60, 0.3);
    }
    
    .empty-favorites {
        text-align: center;
        padding: 4rem 2rem;
    }
    
    .empty-icon {
        font-size: 4rem;
        color: #ddd;
        margin-bottom: 2rem;
    }
    
    .empty-favorites h2 {
        color: #333;
        font-size: 2rem;
        font-weight: 700;
        margin-bottom: 1rem;
    }
    
    .empty-favorites p {
        color: #666;
        font-size: 1.1rem;
        margin-bottom: 3rem;
        max-width: 500px;
        margin-left: auto;
        margin-right: auto;
    }
    
    .empty-actions {
        display: flex;
        gap: 1rem;
        justify-content: center;
        margin-bottom: 4rem;
        flex-wrap: wrap;
    }
    
    .how-to-favorites {
        max-width: 600px;
        margin: 0 auto;
        text-align: left;
    }
    
    .how-to-favorites h3 {
        color: #2d5016;
        font-size: 1.3rem;
        font-weight: 600;
        margin-bottom: 2rem;
        text-align: center;
    }
    
    .how-to-steps {
        display: flex;
        gap: 2rem;
    }
    
    .step {
        flex: 1;
        text-align: center;
    }
    
    .step-number {
        width: 40px;
        height: 40px;
        background: #4a7c59;
        color: white;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 1rem;
        font-weight: 700;
        font-size: 1.1rem;
    }
    
    .step h4 {
        color: #2d5016;
        font-size: 1rem;
        font-weight: 600;
        margin-bottom: 0.5rem;
    }
    
    .step p {
        color: #666;
        font-size: 0.9rem;
        line-height: 1.5;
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
        
        .favorites-header {
            flex-direction: column;
            align-items: stretch;
            gap: 1rem;
        }
        
        .favorites-actions {
            text-align: center;
        }
        
        .empty-actions {
            flex-direction: column;
            align-items: center;
        }
        
        .empty-actions .btn {
            width: 100%;
            max-width: 250px;
        }
        
        .how-to-steps {
            flex-direction: column;
            gap: 1.5rem;
        }
        
        .stats-container {
            grid-template-columns: 1fr;
        }
    }
    
    @media (max-width: 480px) {
        .empty-favorites {
            padding: 2rem 1rem;
        }
        
        .empty-favorites h2 {
            font-size: 1.5rem;
        }
        
        .favorites-stats {
            padding: 1.5rem;
        }
        
        .favorites-content {
            padding: 1.5rem;
        }
    }
    </style>
</body>
</html>
