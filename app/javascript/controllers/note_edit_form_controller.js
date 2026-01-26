import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["submitButton", "contentField"]

  connect() {
    this.updateSubmitButtonState()
    if (this.hasContentFieldTarget) {
      this.contentFieldTarget.focus()
      // Move cursor to end of text
      const length = this.contentFieldTarget.value.length
      this.contentFieldTarget.setSelectionRange(length, length)
    }
  }

  handleInput() {
    this.updateSubmitButtonState()
  }

  updateSubmitButtonState() {
    if (!this.hasSubmitButtonTarget || !this.hasContentFieldTarget) return

    const currentValue = this.contentFieldTarget.value.trim()
    const originalValue = this.contentFieldTarget.dataset.originalContent || ""
    const isEmpty = currentValue.length === 0
    const isUnchanged = currentValue === originalValue

    this.submitButtonTarget.disabled = isEmpty || isUnchanged
  }
}
