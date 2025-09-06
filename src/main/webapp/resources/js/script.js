// Main JavaScript file for Home Remedies App

document.addEventListener('DOMContentLoaded', function() {
    
    // Mobile menu toggle
    const mobileMenu = document.querySelector('.mobile-menu');
    const navLinks = document.querySelector('.nav-links');
    
    if (mobileMenu) {
        mobileMenu.addEventListener('click', function() {
            navLinks.classList.toggle('active');
        });
    }
    
    // Smooth scrolling for anchor links
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                target.scrollIntoView({
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    });
    
    // Star rating functionality
    initializeStarRating();
    
    // Favorite functionality
    initializeFavorites();
    
    // Form validation
    initializeFormValidation();
    
    // Auto-hide alerts
    autoHideAlerts();
    
    // Initialize tooltips
    initializeTooltips();
    
});

// Star Rating System
function initializeStarRating() {
    const starContainers = document.querySelectorAll('.star-rating');
    
    starContainers.forEach(container => {
        const stars = container.querySelectorAll('.star');
        const ratingInput = container.querySelector('input[name="rating"]');
        let currentRating = 0;
        
        stars.forEach((star, index) => {
            star.addEventListener('mouseenter', function() {
                highlightStars(stars, index + 1);
            });
            
            star.addEventListener('mouseleave', function() {
                highlightStars(stars, currentRating);
            });
            
            star.addEventListener('click', function() {
                currentRating = index + 1;
                if (ratingInput) {
                    ratingInput.value = currentRating;
                }
                highlightStars(stars, currentRating);
                
                // Submit rating if remedy ID is available
                const remedyId = container.dataset.remedyId;
                if (remedyId) {
                    submitRating(remedyId, currentRating);
                }
            });
        });
        
        // Initialize with existing rating
        if (ratingInput && ratingInput.value) {
            currentRating = parseInt(ratingInput.value);
            highlightStars(stars, currentRating);
        }
    });
}

function highlightStars(stars, rating) {
    stars.forEach((star, index) => {
        if (index < rating) {
            star.classList.add('active');
        } else {
            star.classList.remove('active');
        }
    });
}

function submitRating(remedyId, rating) {
    fetch('rating', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: `remedyId=${remedyId}&rating=${rating}`
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            showAlert('Rating submitted successfully!', 'success');
            // Update average rating display if exists
            updateAverageRating(remedyId, data.averageRating);
        } else {
            showAlert('Failed to submit rating', 'error');
        }
    })
    .catch(error => {
        console.error('Error:', error);
        showAlert('An error occurred', 'error');
    });
}

// Favorites functionality
function initializeFavorites() {
    const favoriteButtons = document.querySelectorAll('.favorite-btn');
    
    favoriteButtons.forEach(button => {
        button.addEventListener('click', function() {
            const remedyId = this.dataset.remedyId;
            const isFavorite = this.classList.contains('active');
            
            toggleFavorite(remedyId, !isFavorite, this);
        });
    });
}

function toggleFavorite(remedyId, addToFavorites, button) {
    const action = addToFavorites ? 'add' : 'remove';
    
    fetch('favorite', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: `remedyId=${remedyId}&action=${action}`
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            button.classList.toggle('active', addToFavorites);
            const message = addToFavorites ? 'Added to favorites!' : 'Removed from favorites!';
            showAlert(message, 'success');
        } else {
            showAlert('Failed to update favorites', 'error');
        }
    })
    .catch(error => {
        console.error('Error:', error);
        showAlert('An error occurred', 'error');
    });
}

// Form validation
function initializeFormValidation() {
    const forms = document.querySelectorAll('form[data-validate]');
    
    forms.forEach(form => {
        form.addEventListener('submit', function(e) {
            if (!validateForm(this)) {
                e.preventDefault();
            }
        });
        
        // Real-time validation
        const inputs = form.querySelectorAll('input, textarea');
        inputs.forEach(input => {
            input.addEventListener('blur', function() {
                validateField(this);
            });
        });
    });
}

function validateForm(form) {
    let isValid = true;
    const inputs = form.querySelectorAll('input[required], textarea[required]');
    
    inputs.forEach(input => {
        if (!validateField(input)) {
            isValid = false;
        }
    });
    
    // Additional password confirmation validation
    const password = form.querySelector('input[name="password"]');
    const confirmPassword = form.querySelector('input[name="confirmPassword"]');
    
    if (password && confirmPassword) {
        if (password.value !== confirmPassword.value) {
            showFieldError(confirmPassword, 'Passwords do not match');
            isValid = false;
        }
    }
    
    return isValid;
}

function validateField(field) {
    const value = field.value.trim();
    let isValid = true;
    
    // Clear previous errors
    clearFieldError(field);
    
    // Required field validation
    if (field.hasAttribute('required') && !value) {
        showFieldError(field, 'This field is required');
        isValid = false;
    }
    
    // Email validation
    if (field.type === 'email' && value) {
        const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailPattern.test(value)) {
            showFieldError(field, 'Please enter a valid email address');
            isValid = false;
        }
    }
    
    // Password validation
    if (field.name === 'password' && value) {
        if (value.length < 6) {
            showFieldError(field, 'Password must be at least 6 characters');
            isValid = false;
        }
    }
    
    return isValid;
}

function showFieldError(field, message) {
    field.classList.add('error');
    
    // Remove existing error message
    const existingError = field.parentNode.querySelector('.field-error');
    if (existingError) {
        existingError.remove();
    }
    
    // Add new error message
    const errorDiv = document.createElement('div');
    errorDiv.className = 'field-error';
    errorDiv.textContent = message;
    field.parentNode.appendChild(errorDiv);
}

function clearFieldError(field) {
    field.classList.remove('error');
    const errorDiv = field.parentNode.querySelector('.field-error');
    if (errorDiv) {
        errorDiv.remove();
    }
}

// Alert system
function showAlert(message, type = 'info') {
    const alertDiv = document.createElement('div');
    alertDiv.className = `alert alert-${type}`;
    alertDiv.innerHTML = `
        <i class="fas fa-${getAlertIcon(type)}"></i>
        <span>${message}</span>
        <button type="button" class="alert-close" onclick="this.parentElement.remove()">
            <i class="fas fa-times"></i>
        </button>
    `;
    
    // Insert at top of main content
    const mainContent = document.querySelector('.main-content') || document.querySelector('.page-container');
    if (mainContent) {
        mainContent.insertBefore(alertDiv, mainContent.firstChild);
    }
    
    // Auto remove after 5 seconds
    setTimeout(() => {
        if (alertDiv.parentNode) {
            alertDiv.remove();
        }
    }, 5000);
}

function getAlertIcon(type) {
    switch (type) {
        case 'success': return 'check-circle';
        case 'error': return 'exclamation-circle';
        case 'warning': return 'exclamation-triangle';
        default: return 'info-circle';
    }
}

function autoHideAlerts() {
    const alerts = document.querySelectorAll('.alert');
    alerts.forEach(alert => {
        setTimeout(() => {
            if (alert.parentNode) {
                alert.style.opacity = '0';
                setTimeout(() => alert.remove(), 300);
            }
        }, 5000);
    });
}

// Update average rating display
function updateAverageRating(remedyId, newRating) {
    const ratingDisplays = document.querySelectorAll(`[data-remedy-id="${remedyId}"] .remedy-rating span`);
    ratingDisplays.forEach(display => {
        display.textContent = newRating.toFixed(1);
    });
}

// Tooltip functionality
function initializeTooltips() {
    const tooltipElements = document.querySelectorAll('[data-tooltip]');
    
    tooltipElements.forEach(element => {
        element.addEventListener('mouseenter', showTooltip);
        element.addEventListener('mouseleave', hideTooltip);
    });
}

function showTooltip(e) {
    const text = e.target.getAttribute('data-tooltip');
    if (!text) return;
    
    const tooltip = document.createElement('div');
    tooltip.className = 'tooltip';
    tooltip.textContent = text;
    document.body.appendChild(tooltip);
    
    const rect = e.target.getBoundingClientRect();
    tooltip.style.left = rect.left + (rect.width / 2) - (tooltip.offsetWidth / 2) + 'px';
    tooltip.style.top = rect.top - tooltip.offsetHeight - 10 + 'px';
    
    e.target.tooltipElement = tooltip;
}

function hideTooltip(e) {
    if (e.target.tooltipElement) {
        e.target.tooltipElement.remove();
        e.target.tooltipElement = null;
    }
}

// Search functionality
function performSearch() {
    const searchInput = document.querySelector('.search-input');
    if (searchInput && searchInput.value.trim()) {
        window.location.href = `search?q=${encodeURIComponent(searchInput.value.trim())}`;
    }
}

// Add ingredient functionality for add remedy form
function addIngredient() {
    const container = document.getElementById('ingredients-container');
    if (!container) return;
    
    const ingredientDiv = document.createElement('div');
    ingredientDiv.className = 'ingredient-input';
    ingredientDiv.innerHTML = `
        <input type="text" name="ingredients" placeholder="Enter ingredient" required>
        <button type="button" onclick="removeIngredient(this)" class="btn btn-danger btn-small">
            <i class="fas fa-trash"></i>
        </button>
    `;
    
    container.appendChild(ingredientDiv);
}

function removeIngredient(button) {
    button.parentElement.remove();
}

// Utility functions
function formatDate(dateString) {
    const date = new Date(dateString);
    return date.toLocaleDateString('en-US', {
        year: 'numeric',
        month: 'short',
        day: 'numeric'
    });
}

function truncateText(text, maxLength) {
    if (text.length <= maxLength) return text;
    return text.substring(0, maxLength) + '...';
}

// Image preview for file uploads
function previewImage(input) {
    if (input.files && input.files[0]) {
        const reader = new FileReader();
        
        reader.onload = function(e) {
            const preview = document.getElementById('image-preview');
            if (preview) {
                preview.src = e.target.result;
                preview.style.display = 'block';
            }
        };
        
        reader.readAsDataURL(input.files[0]);
    }
}

// Logout functionality
function logout() {
    if (confirm('Are you sure you want to logout?')) {
        window.location.href = 'login?logout=true';
    }
}

// Search suggestions (if implemented)
function initializeSearchSuggestions() {
    const searchInput = document.querySelector('.search-input');
    if (!searchInput) return;
    
    let debounceTimer;
    
    searchInput.addEventListener('input', function() {
        clearTimeout(debounceTimer);
        debounceTimer = setTimeout(() => {
            const query = this.value.trim();
            if (query.length >= 2) {
                fetchSearchSuggestions(query);
            } else {
                hideSearchSuggestions();
            }
        }, 300);
    });
    
    // Hide suggestions when clicking outside
    document.addEventListener('click', function(e) {
        if (!searchInput.contains(e.target)) {
            hideSearchSuggestions();
        }
    });
}

function fetchSearchSuggestions(query) {
    // This would typically fetch from a suggestions endpoint
    // For now, we'll skip this implementation
}

function hideSearchSuggestions() {
    const suggestions = document.querySelector('.search-suggestions');
    if (suggestions) {
        suggestions.style.display = 'none';
    }
}

// Comment submission
function submitComment(remedyId) {
    const commentForm = document.querySelector('#comment-form');
    if (!commentForm) return;
    
    const formData = new FormData(commentForm);
    formData.append('remedyId', remedyId);
    
    fetch('comment', {
        method: 'POST',
        body: formData
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            showAlert('Comment added successfully!', 'success');
            commentForm.reset();
            // Refresh comments section
            setTimeout(() => {
                window.location.reload();
            }, 1000);
        } else {
            showAlert('Failed to add comment', 'error');
        }
    })
    .catch(error => {
        console.error('Error:', error);
        showAlert('An error occurred', 'error');
    });
}

// Initialize page-specific functionality
function initializePage() {
    const currentPage = document.body.getAttribute('data-page');
    
    switch (currentPage) {
        case 'home':
            initializeHomePage();
            break;
        case 'search':
            initializeSearchPage();
            break;
        case 'remedy':
            initializeRemedyPage();
            break;
        case 'add-remedy':
            initializeAddRemedyPage();
            break;
        case 'favorites':
            initializeFavoritesPage();
            break;
    }
}

function initializeHomePage() {
    // Home page specific functionality
    console.log('Home page initialized');
}

function initializeSearchPage() {
    // Search page specific functionality
    initializeSearchSuggestions();
}

function initializeRemedyPage() {
    // Remedy detail page functionality
    const commentForm = document.querySelector('#comment-form');
    if (commentForm) {
        commentForm.addEventListener('submit', function(e) {
            e.preventDefault();
            const remedyId = this.dataset.remedyId;
            submitComment(remedyId);
        });
    }
}

function initializeAddRemedyPage() {
    // Add remedy page functionality
    const addIngredientBtn = document.querySelector('#add-ingredient-btn');
    if (addIngredientBtn) {
        addIngredientBtn.addEventListener('click', addIngredient);
    }
    
    // Image upload preview
    const imageUpload = document.querySelector('input[type="file"]');
    if (imageUpload) {
        imageUpload.addEventListener('change', function() {
            previewImage(this);
        });
    }
}

function initializeFavoritesPage() {
    // Favorites page specific functionality
    console.log('Favorites page initialized');
}

// Error handling
window.addEventListener('error', function(e) {
    console.error('JavaScript error:', e.error);
});

// Initialize page when DOM is ready
document.addEventListener('DOMContentLoaded', initializePage);