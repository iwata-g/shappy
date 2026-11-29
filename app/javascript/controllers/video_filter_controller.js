import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["tab", "card", "emptyMessage"]

  connect() {
    this.filterByCategory("all")
  }

  select(event) {
    event.preventDefault()
    const category = event.currentTarget.dataset.category
    this.filterByCategory(category)
  }

  filterByCategory(selectedCategory) {
    this.tabTargets.forEach((tab) => {
      const isSelected = tab.dataset.category === selectedCategory
      tab.setAttribute("aria-selected", isSelected)

      if (isSelected) {
        tab.classList.add("bg-stone-800", "text-white", "border-stone-800", "shadow-xs")
        tab.classList.remove("bg-white", "text-stone-600", "border-stone-200", "hover:bg-stone-50")
      } else {
        tab.classList.remove("bg-stone-800", "text-white", "border-stone-800", "shadow-xs")
        tab.classList.add("bg-white", "text-stone-600", "border-stone-200", "hover:bg-stone-50")
      }
    })

    let visibleCount = 0
    this.cardTargets.forEach((card) => {
      const matches = selectedCategory === "all" || card.dataset.category === selectedCategory
      card.classList.toggle("hidden", !matches)
      if (matches) visibleCount += 1
    })

    if (this.hasEmptyMessageTarget) {
      this.emptyMessageTarget.classList.toggle("hidden", visibleCount > 0)
    }
  }
}
