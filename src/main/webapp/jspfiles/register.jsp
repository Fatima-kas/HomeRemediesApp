<%-- 
    Document   : register
    Created on : 2 Sept 2025, 1:11:54 am
    Author     : musta
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Home Remedies</title>
    <link rel="stylesheet" href="resources/css/styles.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body data-page="register">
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
                    <a href="login" class="btn btn-primary">Login</a>
                </div>
            </div>
        </nav>
    </header>

    <!-- Main Content -->
    <div class="auth-container">
        <div class="auth-card">
            <div class="auth-header">
                <h2>Join Our Community</h2>
                <p>Create your account to start sharing and discovering natural remedies</p>
            </div>

            <!-- Alert Messages -->
            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    <i class="fas fa-exclamation-circle"></i>
                    <span>${error}</span>
                </div>
            </c:if>

            <c:if test="${not empty success}">
                <div class="alert alert-success">
                    <i class="fas fa-check-circle"></i>
                    <span>${success}</span>
                </div>
            </c:if>

            <!-- Registration Form -->
            <form method="post" action="register" data-validate>
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-user"></i>
                        Full Name
                    </label>
                    <input type="text" 
                           name="name" 
                           placeholder="Enter your full name" 
                           value="${param.name}" 
                           required>
                </div>

                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-envelope"></i>
                        Email Address
                    </label>
                    <input type="email" 
                           name="email" 
                           placeholder="Enter your email" 
                           value="${param.email}" 
                           required>
                </div>

                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-lock"></i>
                        Password
                    </label>
                    <input type="password" 
                           name="password" 
                           placeholder="Create a password (min. 6 characters)" 
                           required>
                </div>

                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-lock"></i>
                        Confirm Password
                    </label>
                    <input type="password" 
                           name="confirmPassword" 
                           placeholder="Confirm your password" 
                           required>
                </div>

                <div class="form-group">
                    <button type="submit" class="btn btn-primary btn-full">
                        <i class="fas fa-user-plus"></i>
                        Create Account
                    </button>
                </div>
            </form>

            <div class="auth-link">
                <p>Already have an account? <a href="login">Sign in here</a></p>
            </div>

            <div class="auth-link">
                <p class="text-center" style="font-size: 0.9rem; color: #666; margin-top: 1.5rem;">
                    By creating an account, you agree to our Terms of Service and Privacy Policy
                </p>
            </div>
        </div>
    </div>

    <script src="resources/js/main.js"></script>
</body>
</html>
