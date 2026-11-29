import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["form", "errorBox", "errorList", "jumpButton", "submitButton"]

  connect() {
    this.existingVideoId = null
  }

  async submit(event) {
    event.preventDefault()
    this.hideError()

    const formData = new FormData(this.formTarget)
    this.submitButtonTarget.disabled = true

    try {
      const response = await fetch(this.formTarget.action, {
        method: "POST",
        headers: { "Accept": "application/json" },
        body: formData
      })

      const contentType = response.headers.get("content-type") || ""
      if (!contentType.includes("application/json")) {
        this.formTarget.submit()
        return
      }

      const data = await response.json()

      if (response.ok && data.redirect_url) {
        window.location.href = data.redirect_url
        return
      }

      if (data.duplicate && data.existing_video_id) {
        this.existingVideoId = data.existing_video_id
        this.showErrors([data.message], true)
      } else {
        this.existingVideoId = null
        this.showErrors(data.errors || ["入力内容を確認してください"], false)
      }
    } catch (_error) {
      this.formTarget.submit()
    } finally {
      this.submitButtonTarget.disabled = false
    }
  }

  jumpToExisting(event) {
    event.preventDefault()
    if (!this.existingVideoId) return

    const allTab = document.querySelector("[data-video-filter-target='tab'][data-category='all']")
    if (allTab) allTab.click()

    const targetCard = document.getElementById(`video_${this.existingVideoId}`)
    if (!targetCard) return

    targetCard.scrollIntoView({ behavior: "smooth", block: "center" })

    targetCard.classList.add("ring-4", "ring-amber-400", "bg-amber-50/60", "animate-pulse")
    setTimeout(() => {
      targetCard.classList.remove("animate-pulse")
    }, 1500)
    setTimeout(() => {
      targetCard.classList.remove("ring-4", "ring-amber-400", "bg-amber-50/60")
    }, 3000)
  }

  showErrors(messages, showJump) {
    this.errorListTarget.innerHTML = ""
    messages.forEach((msg) => {
      const li = document.createElement("li")
      li.textContent = msg
      this.errorListTarget.appendChild(li)
    })

    this.jumpButtonTarget.classList.toggle("hidden", !showJump)
    this.errorBoxTarget.classList.remove("hidden")
  }

  hideError() {
    this.errorBoxTarget.classList.add("hidden")
    this.jumpButtonTarget.classList.add("hidden")
  }
}
