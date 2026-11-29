import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "button"]

  connect() {
    this.toggle()
  }

  toggle() {
    if (this.inputTarget.value.length > 0) {
      this.buttonTarget.classList.remove("hidden")
    } else {
      this.buttonTarget.classList.add("hidden")
    }
  }

  clear() {
    this.inputTarget.value = ""
    this.toggle()
    this.inputTarget.focus()
  }
}
