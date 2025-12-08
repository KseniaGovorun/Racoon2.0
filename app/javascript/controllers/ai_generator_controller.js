import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["prompt", "result", "generatedText", "generateButton", "confirmButton", "regenerateButton"]

  connect() {
    this.prompt = document.getElementById("aiPrompt")
    this.result = document.getElementById("aiResult")
    this.generatedText = document.getElementById("aiGeneratedText")
    this.generateButton = document.getElementById("generateButton")
    this.confirmButton = document.getElementById("confirmButton")
    this.regenerateButton = document.getElementById("regenerateButton")
    
    // Hide the AI button when modal opens
    const aiButtonContainer = document.getElementById("ai-button-container")
    if (aiButtonContainer) {
      aiButtonContainer.style.display = "none"
    }
  }

  disconnect() {
    // Show the AI button when modal closes
    const aiButtonContainer = document.getElementById("ai-button-container")
    if (aiButtonContainer) {
      aiButtonContainer.style.display = "block"
    }
  }

  async generate() {
    if (!this.prompt.value.trim()) return

    this.generateButton.disabled = true
    this.generateButton.textContent = "Генерую..."

    try {
      const response = await fetch("/ai_generate", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "X-CSRF-Token": document.querySelector("[name='csrf-token']").content
        },
        body: JSON.stringify({ prompt: this.prompt.value })
      })

      const data = await response.json()
      
      this.generatedText.textContent = data.text
      this.result.classList.remove("hidden")
      this.generateButton.classList.add("hidden")
      this.confirmButton.classList.remove("hidden")
      this.regenerateButton.classList.remove("hidden")
    } catch (error) {
      console.error("Error generating text:", error)
      this.generatedText.textContent = "Помилка при генерації тексту. Спробуйте ще раз."
    } finally {
      this.generateButton.disabled = false
      this.generateButton.textContent = "Згенерувати"
    }
  }

  confirm() {
    document.getElementById("tweet_body").value = this.generatedText.textContent
    this.element.remove()
  }
} 