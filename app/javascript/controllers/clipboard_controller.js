import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["source", "button", "label"]

  copy() {
    const text = this.sourceTarget.value
    if (navigator.clipboard && window.isSecureContext) {
      navigator.clipboard.writeText(text).then(() => this.showSuccess())
    } else {
      this.sourceTarget.select()
      document.execCommand("copy")
      this.showSuccess()
    }
  }

  showSuccess() {
    const original = this.labelTarget.textContent
    this.labelTarget.textContent = "✅ コピー完了!"
    this.buttonTarget.classList.remove("bg-amber-400", "hover:bg-amber-500")
    this.buttonTarget.classList.add("bg-emerald-500", "text-white")

    setTimeout(() => {
      this.labelTarget.textContent = original
      this.buttonTarget.classList.remove("bg-emerald-500", "text-white")
      this.buttonTarget.classList.add("bg-amber-400", "hover:bg-amber-500")
    }, 2000)
  }
}
