import { Controller } from "@hotwired/stimulus"
import BlacklightRangeLimit from "blacklight-range-limit"
import rangeLimitTickFormatter from "../range_limit_tick_formatter"

// Swaps the range limit facet between the Gregorian and Hijri date fields
export default class extends Controller {
  static targets = ["container"]
  static values = { paths: Object }

  async switch(event) {
    const response = await fetch(this.pathsValue[event.target.value], {
      headers: { "X-Requested-With": "XMLHttpRequest" }
    })
    const html = new DOMParser().parseFromString(await response.text(), "text/html")
    const content = html.querySelector(".custom-range-limit-container")

    this.containerTarget.replaceChildren(...content.children)
    this.containerTarget
      .querySelectorAll(".limit_content.range_limit")
      .forEach(
        (element) =>
          new BlacklightRangeLimit(element, {
            tickFormatter: rangeLimitTickFormatter
          })
      )
  }
}
