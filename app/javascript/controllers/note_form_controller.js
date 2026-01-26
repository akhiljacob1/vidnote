import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["timestampField", "contentField", "submitButton"]

  connect() {
    this.currentTimestamp = null
    this.shouldCaptureTimestampOnFocus = true // Capture on first focus
    this.boundHandleClickOutside = this.handleClickOutside.bind(this)
    document.addEventListener("click", this.boundHandleClickOutside)
  }

  disconnect() {
    document.removeEventListener("click", this.boundHandleClickOutside)
  }

  handleFocus() {
    // Only capture timestamp if we clicked outside the form previously
    if (this.shouldCaptureTimestampOnFocus) {
      this.captureTimestamp()
      this.updateAndRevealSubmitButton()
      this.shouldCaptureTimestampOnFocus = false
    } else {
      // Just show the button if timestamp already exists
      this.updateAndRevealSubmitButton()
    }
  }

  handleClickOutside(event) {
    // Hide button if click is outside the form element, but only if field is empty
    if (!this.element.contains(event.target)) {
      const hasContent = this.hasContentFieldTarget && this.contentFieldTarget.value.trim().length > 0
      if (!hasContent) {
        this.hideSubmitButton()
      }
      // Mark that we should capture timestamp on next focus
      this.shouldCaptureTimestampOnFocus = true
    } else {
      // Click was inside the form, don't capture timestamp on next focus
      this.shouldCaptureTimestampOnFocus = false
    }
  }

  captureTimestamp() {
    const mainPlayer = document.querySelector('#mux-player mux-player') || window.videoPlayer
    if (mainPlayer) {
      const currentTime = Math.floor(mainPlayer.currentTime || 0)
      this.currentTimestamp = currentTime
      
      if (this.hasTimestampFieldTarget) {
        this.timestampFieldTarget.value = currentTime
      }
    }
  }

  handleInput() {
    this.updateSubmitButtonState()
    // Show button if there's content and timestamp exists
    if (this.hasContentFieldTarget && this.contentFieldTarget.value.trim().length > 0 && this.currentTimestamp !== null) {
      this.updateAndRevealSubmitButton()
    }
  }

  handleKeydown(event) {
    // Submit form on Meta+Enter (Mac) or Ctrl+Enter (Windows/Linux)
    if (event.key === "Enter" && (event.metaKey || event.ctrlKey)) {
      event.preventDefault()
      
      // Only submit if button is enabled (has content and timestamp)
      if (this.hasSubmitButtonTarget && 
          this.hasContentFieldTarget && 
          !this.submitButtonTarget.disabled &&
          this.contentFieldTarget.value.trim().length > 0) {
        this.element.requestSubmit()
        this.resetForm()
        this.contentFieldTarget.blur()
      }
    }
  }

  updateAndRevealSubmitButton() {
    if (this.hasSubmitButtonTarget && this.currentTimestamp !== null) {
      const formattedTimestamp = this.formatTimestamp(this.currentTimestamp)
      this.submitButtonTarget.value = `Add a note at ${formattedTimestamp}`
      this.submitButtonTarget.style.display = "block"
      this.updateSubmitButtonState()
    }
  }

  updateSubmitButtonState() {
    if (this.hasSubmitButtonTarget && this.hasContentFieldTarget) {
      const hasContent = this.contentFieldTarget.value.trim().length > 0
      this.submitButtonTarget.disabled = !hasContent
    }
  }

  hideSubmitButton() {
    if (this.hasSubmitButtonTarget) {
      this.submitButtonTarget.style.display = "none"
      this.submitButtonTarget.disabled = true
    }
  }

  formatTimestamp(seconds) {
    const minutes = Math.floor(seconds / 60)
    const secs = Math.floor(seconds % 60)
    return `${String(minutes).padStart(2, '0')}:${String(secs).padStart(2, '0')}`
  }

  resetForm() {
    if (this.hasContentFieldTarget) {
      this.contentFieldTarget.value = ""
    }
    if (this.hasTimestampFieldTarget) {
      this.timestampFieldTarget.value = ""
    }
    this.hideSubmitButton()
    this.currentTimestamp = null
    this.shouldCaptureTimestampOnFocus = true
  }
}
