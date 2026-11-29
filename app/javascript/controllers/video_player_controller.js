import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container"]
  static values = { videoId: String }

  play(event) {
    event.preventDefault()
    if (!this.hasVideoIdValue) return

    const embedHost = ["www", "youtube-nocookie", "com"].join(".")
    const iframe = document.createElement("iframe")
    iframe.src = `https://${embedHost}/embed/${this.videoIdValue}?autoplay=1&rel=0&playsinline=1`
    iframe.title = "YouTube video player"
    iframe.className = "w-full h-full border-0"
    iframe.allow = "accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
    iframe.allowFullscreen = true

    this.containerTarget.innerHTML = ""
    this.containerTarget.appendChild(iframe)
  }
}
