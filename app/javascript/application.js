// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

// Global function to show flash messages
window.showFlashMessage = function(message, type = 'info', duration = 3000) {
  // Create flash message element
  const flash = document.createElement('div');
  flash.classList.add('flash-message', `flash-${type}`);
  flash.textContent = message;
  
  // Style the flash message
  flash.style.position = 'fixed';
  flash.style.bottom = '20px';
  flash.style.right = '20px';
  flash.style.padding = '10px 15px';
  flash.style.borderRadius = '4px';
  flash.style.color = 'white';
  flash.style.zIndex = '1000';
  flash.style.opacity = '0';
  flash.style.transition = 'opacity 0.3s ease';
  
  if (type === 'error') {
    flash.style.backgroundColor = '#ef4444'; // Red
  } else if (type === 'success') {
    flash.style.backgroundColor = '#10b981'; // Green
  } else if (type === 'info') {
    flash.style.backgroundColor = '#3b82f6'; // Blue
  } else {
    flash.style.backgroundColor = '#6b7280'; // Gray
  }
  
  // Add to body
  document.body.appendChild(flash);
  
  // Show with animation
  setTimeout(() => {
    flash.style.opacity = '1';
  }, 10);
  
  // Remove after duration
  setTimeout(() => {
    flash.style.opacity = '0';
    setTimeout(() => {
      document.body.removeChild(flash);
    }, 300);
  }, duration);
};

// Function to toggle dropdown menus
window.toggleDropdown = function(event, dropdownId) {
  event.preventDefault();
  event.stopPropagation();
  
  // Close all other dropdowns first
  document.querySelectorAll('.dropdown-menu').forEach(menu => {
    if (menu.id !== dropdownId) {
      menu.classList.add('hidden');
    }
  });
  
  // Toggle the current dropdown
  const dropdown = document.getElementById(dropdownId);
  dropdown.classList.toggle('hidden');
  
  // Add click event listener to document to close dropdown when clicking outside
  document.addEventListener('click', function closeDropdown(e) {
    if (!dropdown.contains(e.target) && !event.target.contains(e.target)) {
      dropdown.classList.add('hidden');
      document.removeEventListener('click', closeDropdown);
    }
  });
};
