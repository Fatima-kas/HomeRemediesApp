<%-- 
    Document   : add
    Created on : 2 Sept 2025, 1:25:27 am
    Author     : musta
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add New Remedy - Home Remedies</title>
    <link rel="stylesheet" href="resources/css/styles.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body data-page="add-remedy">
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
                <h1 class="page-title">Share a Natural Remedy</h1>
                <p class="page-subtitle">Help others by sharing your knowledge of natural healing</p>
            </div>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <div class="container">
                <div class="add-remedy-container">
                    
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
                    
                    <!-- Add Remedy Form -->
                    <div class="add-remedy-form">
                        <form method="post" action="add-remedy" data-validate enctype="multipart/form-data">
                            <div class="form-section">
                                <h2 class="form-section-title">
                                    <i class="fas fa-info-circle"></i>
                                    Basic Information
                                </h2>
                                
                                <div class="form-group">
                                    <label class="form-label">
                                        <i class="fas fa-heading"></i>
                                        Remedy Title *
                                    </label>
                                    <input type="text" 
                                           name="title" 
                                           placeholder="e.g., Honey and Lemon for Sore Throat" 
                                           value="${param.title}" 
                                           required
                                           maxlength="255">
                                    <small class="form-help">Give your remedy a clear, descriptive title</small>
                                </div>

                                <div class="form-group">
                                    <label class="form-label">
                                        <i class="fas fa-file-alt"></i>
                                        Description *
                                    </label>
                                    <textarea name="description" 
                                              placeholder="Describe how to prepare and use this remedy. Include dosage, preparation steps, and any precautions..."
                                              rows="8" 
                                              required>${param.description}</textarea>
                                    <small class="form-help">Provide detailed instructions on how to prepare and use this remedy</small>
                                </div>

                                <div class="form-group">
                                    <label class="form-label">
                                        <i class="fas fa-image"></i>
                                        Image URL (Optional)
                                    </label>
                                    <input type="url" 
                                           name="imageUrl" 
                                           placeholder="https://example.com/image.jpg" 
                                           value="${param.imageUrl}">
                                    <small class="form-help">Add a URL to an image that represents your remedy</small>
                                </div>
                            </div>

                            <div class="form-section">
                                <h2 class="form-section-title">
                                    <i class="fas fa-seedling"></i>
                                    Ingredients
                                </h2>
                                
                                <div class="ingredients-section">
                                    <div id="ingredients-container">
                                        <div class="ingredient-input">
                                            <input type="text" 
                                                   name="ingredients" 
                                                   placeholder="Enter ingredient (e.g., Honey, Lemon juice, Ginger)" 
                                                   required>
                                            <button type="button" 
                                                    onclick="removeIngredient(this)" 
                                                    class="btn btn-danger btn-small ingredient-remove"
                                                    style="display: none;">
                                                <i class="fas fa-trash"></i>
                                            </button>
                                        </div>
                                    </div>
                                    
                                    <button type="button" 
                                            id="add-ingredient-btn" 
                                            class="btn btn-outline btn-small">
                                        <i class="fas fa-plus"></i>
                                        Add Another Ingredient
                                    </button>
                                    
                                    <small class="form-help">List all the ingredients needed for this remedy</small>
                                </div>
                            </div>

                            <div class="form-section">
                                <h2 class="form-section-title">
                                    <i class="fas fa-exclamation-triangle"></i>
                                    Important Information
                                </h2>
                                
                                <div class="disclaimer-box">
                                    <div class="disclaimer-content">
                                        <h3>Before You Submit</h3>
                                        <ul>
                                            <li>Ensure all information is accurate and based on reliable sources</li>
                                            <li>Include any known side effects or contraindications</li>
                                            <li>Remember that natural remedies are not substitutes for professional medical advice</li>
                                            <li>Be clear about dosages and preparation methods</li>
                                            <li>Only share remedies you have knowledge about or have used yourself</li>
                                        </ul>
                                        
                                        <div class="agreement-checkbox">
                                            <label class="checkbox-label">
                                                <input type="checkbox" required>
                                                <span class="checkbox-custom"></span>
                                                I understand that this information is for educational purposes only and should not replace professional medical advice
                                            </label>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="form-actions">
                                <button type="submit" class="btn btn-primary btn-large">
                                    <i class="fas fa-plus"></i>
                                    Add Remedy
                                </button>
                                <a href="home" class="btn btn-outline btn-large">
                                    <i class="fas fa-times"></i>
                                    Cancel
                                </a>
                            </div>
                        </form>
                    </div>
                    
                    <!-- Tips Sidebar -->
                    <div class="tips-sidebar">
                        <div class="tips-card">
                            <h3>
                                <i class="fas fa-lightbulb"></i>
                                Tips for Great Remedies
                            </h3>
                            <ul class="tips-list">
                                <li>
                                    <i class="fas fa-check"></i>
                                    Use clear, descriptive titles
                                </li>
                                <li>
                                    <i class="fas fa-check"></i>
                                    Include step-by-step instructions
                                </li>
                                <li>
                                    <i class="fas fa-check"></i>
                                    Mention any precautions or side effects
                                </li>
                                <li>
                                    <i class="fas fa-check"></i>
                                    List exact quantities when possible
                                </li>
                                <li>
                                    <i class="fas fa-check"></i>
                                    Add preparation and usage time
                                </li>
                                <li>
                                    <i class="fas fa-check"></i>
                                    Share your personal experience
                                </li>
                            </ul>
                        </div>
                        
                        <div class="tips-card">
                            <h3>
                                <i class="fas fa-users"></i>
                                Community Guidelines
                            </h3>
                            <ul class="tips-list">
                                <li>
                                    <i class="fas fa-heart"></i>
                                    Be respectful and helpful
                                </li>
                                <li>
                                    <i class="fas fa-shield-alt"></i>
                                    Only share safe, tested remedies
                                </li>
                                <li>
                                    <i class="fas fa-book"></i>
                                    Cite sources when possible
                                </li>
                                <li>
                                    <i class="fas fa-exclamation-triangle"></i>
                                    Avoid medical claims or diagnosis
                                </li>
                                <li>
                                    <i class="fas fa-hands-helping"></i>
                                    Help others learn and heal naturally
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="resources/js/main.js"></script>
    
    <script>
    // Add ingredient functionality
    document.getElementById('add-ingredient-btn').addEventListener('click', function() {
        const container = document.getElementById('ingredients-container');
        const ingredientDiv = document.createElement('div');
        ingredientDiv.className = 'ingredient-input';
        ingredientDiv.innerHTML = `
            <input type="text" 
                   name="ingredients" 
                   placeholder="Enter ingredient" 
                   required>
            <button type="button" 
                    onclick="removeIngredient(this)" 
                    class="btn btn-danger btn-small ingredient-remove">
                <i class="fas fa-trash"></i>
            </button>
        `;
        
        container.appendChild(ingredientDiv);
        
        // Show remove button on first ingredient if there are now multiple
        updateRemoveButtons();
    });
    
    function removeIngredient(button) {
        button.parentElement.remove();
        updateRemoveButtons();
    }
    
    function updateRemoveButtons() {
        const ingredients = document.querySelectorAll('.ingredient-input');
        ingredients.forEach((ingredient, index) => {
            const removeBtn = ingredient.querySelector('.ingredient-remove');
            if (ingredients.length > 1) {
                removeBtn.style.display = 'block';
            } else {
                removeBtn.style.display = 'none';
            }
        });
    }
    
    // Form validation
    document.querySelector('form[data-validate]').addEventListener('submit', function(e) {
        const ingredients = document.querySelectorAll('input[name="ingredients"]');
        let hasValidIngredient = false;
        
        ingredients.forEach(input => {
            if (input.value.trim()) {
                hasValidIngredient = true;
            }
        });
        
        if (!hasValidIngredient) {
            e.preventDefault();
            showAlert('Please add at least one ingredient', 'error');
        }
    });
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
    
    .add-remedy-container {
        display: grid;
        grid-template-columns: 2fr 1fr;
        gap: 3rem;
        max-width: 1200px;
        margin: 0 auto;
    }
    
    .add-remedy-form {
        background: white;
        border-radius: 15px;
        padding: 2rem;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    }
    
    .form-section {
        margin-bottom: 3rem;
        padding-bottom: 2rem;
        border-bottom: 1px solid #f0f0f0;
    }
    
    .form-section:last-child {
        border-bottom: none;
    }
    
    .form-section-title {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        color: #2d5016;
        font-size: 1.3rem;
        font-weight: 600;
        margin-bottom: 1.5rem;
    }
    
    .form-section-title i {
        color: #4a7c59;
    }
    
    .form-help {
        display: block;
        margin-top: 0.5rem;
        color: #666;
        font-size: 0.85rem;
        line-height: 1.4;
    }
    
    .ingredients-section {
        background: #f8fdf8;
        padding: 1.5rem;
        border-radius: 10px;
        border: 1px solid #e8f5e8;
    }
    
    .ingredient-input {
        display: flex;
        gap: 0.5rem;
        margin-bottom: 1rem;
        align-items: center;
    }
    
    .ingredient-input input {
        flex: 1;
    }
    
    .ingredient-remove {
        flex-shrink: 0;
    }
    
    .disclaimer-box {
        background: #fff3cd;
        border: 1px solid #ffeaa7;
        border-radius: 10px;
        padding: 1.5rem;
    }
    
    .disclaimer-content h3 {
        color: #856404;
        margin-bottom: 1rem;
        font-weight: 600;
    }
    
    .disclaimer-content ul {
        margin-bottom: 1.5rem;
        padding-left: 1rem;
    }
    
    .disclaimer-content li {
        color: #856404;
        margin-bottom: 0.5rem;
        line-height: 1.5;
    }
    
    .agreement-checkbox {
        background: white;
        padding: 1rem;
        border-radius: 8px;
        border: 1px solid #ffeaa7;
    }
    
    .checkbox-label {
        display: flex;
        align-items: flex-start;
        gap: 0.75rem;
        cursor: pointer;
        color: #333;
        line-height: 1.5;
    }
    
    .checkbox-custom {
        width: 20px;
        height: 20px;
        border: 2px solid #4a7c59;
        border-radius: 4px;
        display: flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
        margin-top: 2px;
    }
    
    .checkbox-label input[type="checkbox"] {
        display: none;
    }
    
    .checkbox-label input[type="checkbox"]:checked + .checkbox-custom {
        background: #4a7c59;
    }
    
    .checkbox-label input[type="checkbox"]:checked + .checkbox-custom::after {
        content: '✓';
        color: white;
        font-weight: bold;
        font-size: 14px;
    }
    
    .form-actions {
        display: flex;
        gap: 1rem;
        justify-content: center;
        margin-top: 2rem;
        padding-top: 2rem;
        border-top: 1px solid #f0f0f0;
    }
    
    .tips-sidebar {
        display: flex;
        flex-direction: column;
        gap: 1.5rem;
    }
    
    .tips-card {
        background: white;
        border-radius: 15px;
        padding: 1.5rem;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        border: 1px solid #f0f0f0;
    }
    
    .tips-card h3 {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        color: #2d5016;
        font-size: 1.1rem;
        font-weight: 600;
        margin-bottom: 1rem;
    }
    
    .tips-card h3 i {
        color: #4a7c59;
    }
    
    .tips-list {
        list-style: none;
        padding: 0;
    }
    
    .tips-list li {
        display: flex;
        align-items: flex-start;
        gap: 0.75rem;
        margin-bottom: 0.75rem;
        color: #333;
        font-size: 0.9rem;
        line-height: 1.5;
    }
    
    .tips-list li i {
        color: #4a7c59;
        margin-top: 2px;
        flex-shrink: 0;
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
        
        .add-remedy-container {
            grid-template-columns: 1fr;
            gap: 2rem;
        }
        
        .form-actions {
            flex-direction: column;
        }
        
        .form-actions .btn {
            width: 100%;
        }
        
        .ingredient-input {
            flex-direction: column;
            align-items: stretch;
        }
        
        .ingredient-remove {
            align-self: flex-end;
        }
    }
    </style>
</body>
</html>
