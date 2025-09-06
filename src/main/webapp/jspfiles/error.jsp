<%-- 
    Document   : error
    Created on : 2 Sept 2025, 1:29:12 am
    Author     : musta
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - Home Remedies</title>
    <link rel="stylesheet" href="resources/css/styles.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <!-- Header -->
    <header class="header">
        <nav class="navbar">
            <div class="nav-container">
                <div class="nav-logo">
                    <i class="fas fa-leaf"></i>
                    <a href="index.html" style="color: inherit; text-decoration: none;">
                        <span>Home Remedies</span>
                    </a>
                </div>
                <div class="nav-links">
                    <a href="index.html" class="nav-link">Home</a>
                    <c:choose>
                        <c:when test="${not empty sessionScope.user}">
                            <a href="home" class="nav-link">Dashboard</a>
                            <a href="search" class="nav-link">Search</a>
                            <a href="favorites" class="nav-link">Favorites</a>
                        </c:when>
                        <c:otherwise>
                            <a href="login" class="btn btn-primary">Login</a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </nav>
    </header>

    <!-- Error Content -->
    <div class="error-container">
        <div class="error-content">
            <div class="error-icon">
                <i class="fas fa-exclamation-triangle"></i>
            </div>
            
            <div class="error-details">
                <h1 class="error-title">Oops! Something went wrong</h1>
                
                <c:choose>
                    <c:when test="${pageContext.errorData.statusCode == 404}">
                        <h2 class="error-subtitle">Page Not Found</h2>
                        <p class="error-message">
                            The page you're looking for doesn't exist. It might have been moved, deleted, 
                            or you entered the wrong URL.
                        </p>
                    </c:when>
                    <c:when test="${pageContext.errorData.statusCode == 500}">
                        <h2 class="error-subtitle">Server Error</h2>
                        <p class="error-message">
                            We're experiencing some technical difficulties. Our team has been notified and 
                            is working to fix this issue.
                        </p>
                    </c:when>
                    <c:when test="${pageContext.errorData.statusCode == 403}">
                        <h2 class="error-subtitle">Access Denied</h2>
                        <p class="error-message">
                            You don't have permission to access this resource. Please log in or contact support.
                        </p>
                    </c:when>
                    <c:otherwise>
                        <h2 class="error-subtitle">Unexpected Error</h2>
                        <p class="error-message">
                            <c:choose>
                                <c:when test="${not empty error}">
                                    ${error}
                                </c:when>
                                <c:otherwise>
                                    An unexpected error occurred. Please try again or contact support if the problem persists.
                                </c:otherwise>
                            </c:choose>
                        </p>
                    </c:otherwise>
                </c:choose>
                
                <div class="error-actions">
                    <button onclick="history.back()" class="btn btn-outline btn-large">
                        <i class="fas fa-arrow-left"></i>
                        Go Back
                    </button>
                    
                    <c:choose>
                        <c:when test="${not empty sessionScope.user}">
                            <a href="home" class="btn btn-primary btn-large">
                                <i class="fas fa-home"></i>
                                Go to Dashboard
                            </a>
                        </c:when>
                        <c:otherwise>
                            <a href="index.html" class="btn btn-primary btn-large">
                                <i class="fas fa-home"></i>
                                Go Home
                            </a>
                        </c:otherwise>
                    </c:choose>
                </div>
                
                <!-- Additional Help -->
                <div class="error-help">
                    <h3>Need Help?</h3>
                    <div class="help-options">
                        <a href="search" class="help-option">
                            <i class="fas fa-search"></i>
                            <span>Search Remedies</span>
                        </a>
                        <a href="add-remedy" class="help-option">
                            <i class="fas fa-plus"></i>
                            <span>Add Remedy</span>
                        </a>
                        <a href="#" class="help-option" onclick="showAlert('Contact feature coming soon!', 'info')">
                            <i class="fas fa-envelope"></i>
                            <span>Contact Support</span>
                        </a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Decorative Elements -->
        <div class="error-decoration">
            <div class="floating-leaf leaf-1">
                <i class="fas fa-leaf"></i>
            </div>
            <div class="floating-leaf leaf-2">
                <i class="fas fa-seedling"></i>
            </div>
            <div class="floating-leaf leaf-3">
                <i class="fas fa-spa"></i>
            </div>
        </div>
    </div>

    <script src="resources/js/main.js"></script>
    
    <style>
    .error-container {
        min-height: calc(100vh - 80px);
        display: flex;
        align-items: center;
        justify-content: center;
        background: linear-gradient(135deg, #f8fdf8 0%, #e8f5e8 100%);
        padding: 2rem;
        position: relative;
        overflow: hidden;
    }
    
    .error-content {
        background: white;
        border-radius: 20px;
        padding: 3rem;
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
        text-align: center;
        max-width: 600px;
        width: 100%;
        position: relative;
        z-index: 2;
    }
    
    .error-icon {
        font-size: 4rem;
        color: #f39c12;
        margin-bottom: 2rem;
        animation: pulse 2s infinite;
    }
    
    .error-title {
        font-size: 2.5rem;
        font-weight: 700;
        color: #2d5016;
        margin-bottom: 1rem;
        line-height: 1.2;
    }
    
    .error-subtitle {
        font-size: 1.5rem;
        font-weight: 600;
        color: #666;
        margin-bottom: 1.5rem;
    }
    
    .error-message {
        font-size: 1.1rem;
        color: #666;
        line-height: 1.6;
        margin-bottom: 3rem;
    }
    
    .error-actions {
        display: flex;
        gap: 1rem;
        justify-content: center;
        margin-bottom: 3rem;
        flex-wrap: wrap;
    }
    
    .error-help {
        border-top: 1px solid #f0f0f0;
        padding-top: 2rem;
    }
    
    .error-help h3 {
        color: #2d5016;
        font-size: 1.2rem;
        font-weight: 600;
        margin-bottom: 1.5rem;
    }
    
    .help-options {
        display: flex;
        gap: 1rem;
        justify-content: center;
        flex-wrap: wrap;
    }
    
    .help-option {
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 0.5rem;
        padding: 1rem;
        background: #f8fdf8;
        border: 1px solid #e8f5e8;
        border-radius: 10px;
        text-decoration: none;
        color: #4a7c59;
        transition: all 0.3s ease;
        min-width: 120px;
    }
    
    .help-option:hover {
        background: #4a7c59;
        color: white;
        transform: translateY(-2px);
        box-shadow: 0 4px 15px rgba(74, 124, 89, 0.3);
    }
    
    .help-option i {
        font-size: 1.5rem;
    }
    
    .help-option span {
        font-size: 0.9rem;
        font-weight: 500;
    }
    
    .error-decoration {
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        pointer-events: none;
        z-index: 1;
    }
    
    .floating-leaf {
        position: absolute;
        color: rgba(74, 124, 89, 0.1);
        font-size: 3rem;
        animation: float 6s ease-in-out infinite;
    }
    
    .leaf-1 {
        top: 20%;
        left: 10%;
        animation-delay: 0s;
    }
    
    .leaf-2 {
        top: 60%;
        right: 10%;
        animation-delay: 2s;
    }
    
    .leaf-3 {
        bottom: 20%;
        left: 20%;
        animation-delay: 4s;
    }
    
    @keyframes pulse {
        0%, 100% {
            transform: scale(1);
        }
        50% {
            transform: scale(1.1);
        }
    }
    
    @keyframes float {
        0%, 100% {
            transform: translateY(0px);
        }
        50% {
            transform: translateY(-20px);
        }
    }
    
    @media (max-width: 768px) {
        .error-content {
            padding: 2rem;
            margin: 1rem;
        }
        
        .error-title {
            font-size: 2rem;
        }
        
        .error-subtitle {
            font-size: 1.2rem;
        }
        
        .error-actions {
            flex-direction: column;
            align-items: center;
        }
        
        .error-actions .btn {
            width: 100%;
            max-width: 250px;
        }
        
        .help-options {
            flex-direction: column;
        }
        
        .help-option {
            width: 100%;
        }
    }
    
    @media (max-width: 480px) {
        .error-container {
            padding: 1rem;
        }
        
        .error-content {
            padding: 1.5rem;
        }
        
        .error-icon {
            font-size: 3rem;
        }
        
        .error-title {
            font-size: 1.5rem;
        }
    }
    </style>
</body>
</html>
