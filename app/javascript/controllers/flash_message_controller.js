import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    text: String,
    type: String,
    duration: { type: Number, default: 3000 }
  }

  show(event) {
    event.preventDefault()
    
    // Create flash message element
    const flash = document.createElement('div')
    flash.classList.add('flash-message', `flash-${this.typeValue}`)
    flash.textContent = this.textValue
    
    // Style the flash message
    flash.style.position = 'fixed'
    flash.style.bottom = '20px'
    flash.style.right = '20px'
    flash.style.padding = '10px 15px'
    flash.style.borderRadius = '4px'
    flash.style.color = 'white'
    flash.style.zIndex = '1000'
    flash.style.opacity = '0'
    flash.style.transition = 'opacity 0.3s ease'
    
    if (this.typeValue === 'error') {
      flash.style.backgroundColor = '#ef4444' // Red
    } else if (this.typeValue === 'success') {
      flash.style.backgroundColor = '#10b981' // Green
    } else if (this.typeValue === 'info') {
      flash.style.backgroundColor = '#3b82f6' // Blue
    } else {
      flash.style.backgroundColor = '#6b7280' // Gray
    }
    
    // Add to body
    document.body.appendChild(flash)
    
    // Show with animation
    setTimeout(() => {
      flash.style.opacity = '1'
    }, 10)
    
    // Remove after duration
    setTimeout(() => {
      flash.style.opacity = '0'
      setTimeout(() => {
        document.body.removeChild(flash)
      }, 300)
    }, this.durationValue)
  }
} 