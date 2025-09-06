<%-- 
    Document   : login
    Created on : 2 Sept 2025, 1:10:05 am
    Author     : musta
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Home Remedies</title>
    <link rel="stylesheet" href="resources/css/styles.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body data-page="login">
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
                    <a href="register" class="btn btn-primary">Sign Up</a>
                </div>
            </div>
        </nav>
    </header>

    <!-- Main Content -->
    <div class="auth-container">
        <div class="auth-card">
            <div class="auth-header">
                <h2>Welcome Back</h2>
                <p>Sign in to access your natural remedies</p>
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

            <c:if test="${param.logout == 'true'}">
                <div class="alert alert-info">
                    <i class="fas fa-info-circle"></i>
                    <span>You have been logged out successfully.</span>
                </div>
            </c:if>

            <!-- Login Form -->
            <form method="post" action="login" data-validate>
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
                           placeholder="Enter your password" 
                           required>
                </div>

                <div class="form-group">
                    <button type="submit" class="btn btn-primary btn-full">
                        <i class="fas fa-sign-in-alt"></i>
                        Sign In
                    </button>
                </div>
            </form>

            <div class="auth-link">
                <p>Don't have an account? <a href="register">Create one here</a></p>
            </div>

            <div class="auth-link">
                <p><a href="#" onclick="showAlert('Password reset feature coming soon!', 'info')">Forgot your password?</a></p>
            </div>
        </div>
    </div>

    <script src="resources/js/main.js"></script>
</body>
</html>
