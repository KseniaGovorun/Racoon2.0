import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["menu"]
  
  connect() {
    // Add click event listener to document for closing dropdowns
    document.addEventListener('click', this.handleDocumentClick.bind(this))
  }
  
  disconnect() {
    // Clean up event listener when controller disconnects
    document.removeEventListener('click', this.handleDocumentClick.bind(this))
  }
  
  toggle(event) {
    event.preventDefault()
    event.stopPropagation()
    
    // Close all other dropdowns first
    document.querySelectorAll('[data-dropdown-target="menu"]').forEach(menu => {
      if (menu !== this.menuTarget) {
        menu.classList.add('hidden')
      }
    })
    
    // Toggle current dropdown
    this.menuTarget.classList.toggle('hidden')
  }
  
  handleDocumentClick(event) {
    // Close dropdown if click is outside the dropdown component
    if (!this.element.contains(event.target)) {
      this.menuTarget.classList.add('hidden')
    }
  }
} 