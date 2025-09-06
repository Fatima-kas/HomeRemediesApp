<%-- 
    Document   : remedy
    Created on : 2 Sept 2025, 1:25:20 am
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
    <title>${remedy.title} - Home Remedies</title>
    <link rel="stylesheet" href="resources/css/styles.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body data-page="remedy">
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
        <!-- Main Content -->
        <div class="main-content">
            <div class="container">
                <c:if test="${not empty remedy}">
                    <!-- Breadcrumb -->
                    <nav class="breadcrumb" style="margin-bottom: 2rem;">
                        <a href="home" class="breadcrumb-link">Home</a>
                        <span class="breadcrumb-separator">/</span>
                        <a href="search" class="breadcrumb-link">Remedies</a>
                        <span class="breadcrumb-separator">/</span>
                        <span class="breadcrumb-current">${remedy.title}</span>
                    </nav>

                    <!-- Remedy Detail -->
                    <div class="remedy-detail">
                        <div class="remedy-header">
                            <div class="remedy-main-info">
                                <h1 class="remedy-detail-title">${remedy.title}</h1>
                                
                                <div class="remedy-meta-info">
                                    <div class="meta-item">
                                        <i class="fas fa-user"></i>
                                        <span>By ${remedy.creatorName}</span>
                                    </div>
                                    <div class="meta-item">
                                        <i class="fas fa-calendar"></i>
                                        <span><fmt:formatDate value="${remedy.createdAt}" pattern="MMM dd, yyyy"/></span>
                                    </div>
                                    <div class="meta-item">
                                        <i class="fas fa-star"></i>
                                        <span><fmt:formatNumber value="${remedy.averageRating}" maxFractionDigits="1"/>/5.0 (${ratingCount} ${ratingCount == 1 ? 'rating' : 'ratings'})</span>
                                    </div>
                                    <div class="meta-item">
                                        <i class="fas fa-comments"></i>
                                        <span>${commentCount} ${commentCount == 1 ? 'comment' : 'comments'}</span>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="remedy-actions-header">
                                <button class="btn btn-icon favorite-btn ${isFavorite ? 'active' : ''}" 
                                        data-remedy-id="${remedy.id}" 
                                        data-tooltip="${isFavorite ? 'Remove from favorites' : 'Add to favorites'}">
                                    <i class="fas fa-heart"></i>
                                </button>
                            </div>
                        </div>

                        <div class="remedy-content-grid">
                            <div class="remedy-main-content">
                                <!-- Image -->
                                <c:if test="${not empty remedy.imageUrl}">
                                    <div class="remedy-image-large">
                                        <img src="${remedy.imageUrl}" alt="${remedy.title}" onerror="this.parentElement.style.display='none';">
                                    </div>
                                </c:if>
                                
                                <!-- Description -->
                                <div class="remedy-description-section">
                                    <h2 class="section-heading">
                                        <i class="fas fa-file-alt"></i>
                                        Description
                                    </h2>
                                    <div class="remedy-description-full">
                                        ${remedy.description}
                                    </div>
                                </div>
                                
                                <!-- Ingredients -->
                                <c:if test="${not empty remedy.ingredients}">
                                    <div class="ingredients-section">
                                        <h2 class="section-heading">
                                            <i class="fas fa-seedling"></i>
                                            Ingredients
                                        </h2>
                                        <div class="ingredients-grid">
                                            <c:forEach var="ingredient" items="${remedy.ingredients}">
                                                <div class="ingredient-item">
                                                    <i class="fas fa-leaf"></i>
                                                    <span>${ingredient}</span>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </div>
                                </c:if>
                            </div>
                            
                            <div class="remedy-sidebar">
                                <!-- Rating Section -->
                                <div class="rating-section">
                                    <h3 class="sidebar-heading">Rate This Remedy</h3>
                                    <div class="rating-container">
                                        <div class="current-rating">
                                            <div class="rating-stars">
                                                <c:forEach begin="1" end="5" var="i">
                                                    <i class="fas fa-star ${i <= remedy.averageRating ? 'active' : ''}"></i>
                                                </c:forEach>
                                            </div>
                                            <span class="rating-text">
                                                <fmt:formatNumber value="${remedy.averageRating}" maxFractionDigits="1"/> out of 5
                                            </span>
                                        </div>
                                        
                                        <div class="user-rating">
                                            <p>Your rating:</p>
                                            <div class="star-rating" data-remedy-id="${remedy.id}">
                                                <c:forEach begin="1" end="5" var="i">
                                                    <i class="fas fa-star star ${userRating != null && i <= userRating.rating ? 'active' : ''}" data-rating="${i}"></i>
                                                </c:forEach>
                                                <input type="hidden" name="rating" value="${userRating != null ? userRating.rating : 0}">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                
                                <!-- Quick Info -->
                                <div class="quick-info">
                                    <h3 class="sidebar-heading">Quick Info</h3>
                                    <div class="info-items">
                                        <div class="info-item">
                                            <span class="info-label">Created by:</span>
                                            <span class="info-value">${remedy.creatorName}</span>
                                        </div>
                                        <div class="info-item">
                                            <span class="info-label">Date added:</span>
                                            <span class="info-value"><fmt:formatDate value="${remedy.createdAt}" pattern="MMM dd, yyyy"/></span>
                                        </div>
                                        <div class="info-item">
                                            <span class="info-label">Ingredients:</span>
                                            <span class="info-value">${remedy.ingredients.size()}</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Comments Section -->
                    <div class="comments-section">
                        <div class="comments-header">
                            <i class="fas fa-comments"></i>
                            <h2>Comments (${commentCount})</h2>
                        </div>
                        
                        <!-- Add Comment Form -->
                        <div class="comment-form">
                            <h3>Add Your Comment</h3>
                            <form id="comment-form" data-remedy-id="${remedy.id}">
                                <div class="form-group">
                                    <textarea name="comment" 
                                              placeholder="Share your experience with this remedy..." 
                                              rows="4" 
                                              required></textarea>
                                </div>
                                <div class="form-group">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="fas fa-comment"></i>
                                        Post Comment
                                    </button>
                                </div>
                            </form>
                        </div>
                        
                        <!-- Comments List -->
                        <div class="comments-list">
                            <c:choose>
                                <c:when test="${not empty comments}">
                                    <c:forEach var="comment" items="${comments}">
                                        <div class="comment-item">
                                            <div class="comment-header">
                                                <div class="comment-author">
                                                    <i class="fas fa-user-circle"></i>
                                                    <span>${comment.userName}</span>
                                                </div>
                                                <div class="comment-date">
                                                    <fmt:formatDate value="${comment.createdAt}" pattern="MMM dd, yyyy 'at' HH:mm"/>
                                                </div>
                                            </div>
                                            <div class="comment-text">
                                                ${comment.comment}
                                            </div>
                                            <c:if test="${comment.userId == sessionScope.userId}">
                                                <div class="comment-actions">
                                                    <button class="btn btn-danger btn-small" 
                                                            onclick="deleteComment(${comment.id})">
                                                        <i class="fas fa-trash"></i>
                                                        Delete
                                                    </button>
                                                </div>
                                            </c:if>
                                        </div>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <div class="no-comments">
                                        <i class="fas fa-comment-slash"></i>
                                        <p>No comments yet. Be the first to share your experience!</p>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </c:if>
            </div>
        </div>
    </div>

    <script src="resources/js/main.js"></script>
    
    <script>
    function deleteComment(commentId) {
        if (confirm('Are you sure you want to delete this comment?')) {
            fetch('comment?commentId=' + commentId, {
                method: 'DELETE'
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    showAlert('Comment deleted successfully!', 'success');
                    setTimeout(() => {
                        window.location.reload();
                    }, 1000);
                } else {
                    showAlert('Failed to delete comment', 'error');
                }
            })
            .catch(error => {
                console.error('Error:', error);
                showAlert('An error occurred', 'error');
            });
        }
    }
    </script>
    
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
    
    .breadcrumb {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        font-size: 0.9rem;
    }
    
    .breadcrumb-link {
        color: #4a7c59;
        text-decoration: none;
    }
    
    .breadcrumb-link:hover {
        text-decoration: underline;
    }
    
    .breadcrumb-separator {
        color: #999;
    }
    
    .breadcrumb-current {
        color: #333;
        font-weight: 500;
    }
    
    .remedy-detail {
        background: white;
        border-radius: 15px;
        padding: 2rem;
        margin-bottom: 2rem;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    }
    
    .remedy-header {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        margin-bottom: 2rem;
        padding-bottom: 2rem;
        border-bottom: 1px solid #f0f0f0;
    }
    
    .remedy-detail-title {
        font-size: 2.5rem;
        color: #2d5016;
        margin-bottom: 1rem;
        font-weight: 700;
        line-height: 1.2;
    }
    
    .remedy-meta-info {
        display: flex;
        flex-wrap: wrap;
        gap: 1.5rem;
    }
    
    .meta-item {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        color: #666;
        font-size: 0.9rem;
    }
    
    .meta-item i {
        color: #4a7c59;
    }
    
    .remedy-content-grid {
        display: grid;
        grid-template-columns: 2fr 1fr;
        gap: 3rem;
    }
    
    .remedy-image-large {
        margin-bottom: 2rem;
        border-radius: 10px;
        overflow: hidden;
    }
    
    .remedy-image-large img {
        width: 100%;
        max-height: 400px;
        object-fit: cover;
    }
    
    .section-heading {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        color: #2d5016;
        font-size: 1.3rem;
        font-weight: 600;
        margin-bottom: 1rem;
    }
    
    .remedy-description-section {
        margin-bottom: 2rem;
    }
    
    .remedy-description-full {
        color: #333;
        line-height: 1.7;
        font-size: 1.1rem;
    }
    
    .ingredients-section {
        margin-bottom: 2rem;
    }
    
    .ingredients-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 1rem;
    }
    
    .ingredient-item {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        padding: 0.75rem;
        background: #f8fdf8;
        border-radius: 8px;
        border: 1px solid #e8f5e8;
    }
    
    .ingredient-item i {
        color: #4a7c59;
    }
    
    .remedy-sidebar {
        background: #f8fdf8;
        border-radius: 10px;
        padding: 1.5rem;
        height: fit-content;
        border: 1px solid #e8f5e8;
    }
    
    .sidebar-heading {
        color: #2d5016;
        font-size: 1.1rem;
        font-weight: 600;
        margin-bottom: 1rem;
    }
    
    .rating-section {
        margin-bottom: 2rem;
        padding-bottom: 2rem;
        border-bottom: 1px solid #e8f5e8;
    }
    
    .current-rating {
        text-align: center;
        margin-bottom: 1rem;
    }
    
    .rating-stars {
        font-size: 1.5rem;
        margin-bottom: 0.5rem;
    }
    
    .rating-stars .fa-star {
        color: #ddd;
        margin: 0 0.1rem;
    }
    
    .rating-stars .fa-star.active {
        color: #ffc107;
    }
    
    .rating-text {
        color: #666;
        font-size: 0.9rem;
    }
    
    .user-rating {
        text-align: center;
    }
    
    .user-rating p {
        margin-bottom: 0.5rem;
        color: #666;
        font-size: 0.9rem;
    }
    
    .star-rating {
        display: flex;
        justify-content: center;
        gap: 0.2rem;
    }
    
    .star-rating .star {
        font-size: 1.5rem;
        color: #ddd;
        cursor: pointer;
        transition: color 0.2s ease;
    }
    
    .star-rating .star:hover,
    .star-rating .star.active {
        color: #ffc107;
    }
    
    .info-items {
        display: flex;
        flex-direction: column;
        gap: 0.75rem;
    }
    
    .info-item {
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    
    .info-label {
        color: #666;
        font-size: 0.9rem;
    }
    
    .info-value {
        color: #333;
        font-weight: 500;
        font-size: 0.9rem;
    }
    
    .comments-section {
        background: white;
        border-radius: 15px;
        padding: 2rem;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    }
    
    .comments-header {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        margin-bottom: 2rem;
        color: #2d5016;
        font-weight: 600;
    }
    
    .comment-form {
        background: #f8fdf8;
        padding: 1.5rem;
        border-radius: 10px;
        margin-bottom: 2rem;
        border: 1px solid #e8f5e8;
    }
    
    .comment-form h3 {
        color: #2d5016;
        margin-bottom: 1rem;
        font-size: 1.1rem;
    }
    
    .comment-item {
        background: white;
        padding: 1.5rem;
        border-radius: 10px;
        margin-bottom: 1rem;
        border: 1px solid #f0f0f0;
    }
    
    .comment-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 0.75rem;
    }
    
    .comment-author {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        font-weight: 600;
        color: #2d5016;
    }
    
    .comment-author i {
        color: #4a7c59;
        font-size: 1.2rem;
    }
    
    .comment-date {
        color: #666;
        font-size: 0.85rem;
    }
    
    .comment-text {
        color: #333;
        line-height: 1.6;
        margin-bottom: 0.5rem;
    }
    
    .comment-actions {
        display: flex;
        justify-content: flex-end;
    }
    
    .no-comments {
        text-align: center;
        padding: 3rem;
        color: #666;
    }
    
    .no-comments i {
        font-size: 3rem;
        color: #ddd;
        margin-bottom: 1rem;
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
        
        .remedy-header {
            flex-direction: column;
            align-items: stretch;
            gap: 1rem;
        }
        
        .remedy-content-grid {
            grid-template-columns: 1fr;
            gap: 2rem;
        }
        
        .remedy-detail-title {
            font-size: 2rem;
        }
        
        .remedy-meta-info {
            flex-direction: column;
            gap: 0.75rem;
        }
        
        .ingredients-grid {
            grid-template-columns: 1fr;
        }
    }
    </style>
</body>
</html>
