import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["timestampField", "contentField", "timestampDisplay"]

  resetForm() {
    if (this.hasContentFieldTarget) {
      this.contentFieldTarget.value = ""
    }
    if (this.hasTimestampFieldTarget) {
      this.timestampFieldTarget.value = ""
    }
    if (this.hasTimestampDisplayTarget) {
      this.timestampDisplayTarget.textContent = "No timestamp selected"
    }
  }
}
