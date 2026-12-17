// Labels the range limit chart's years with their era (e.g. "500 BCE"), using the
// localized formats rendered by MultilingualDateRangeComponent
export default function rangeLimitTickFormatter(value, rangeLimit) {
  const element = rangeLimit.container.closest("[data-range-tick-labels]")
  const labels = JSON.parse(element.dataset.rangeTickLabels)
  const format = value < 0 ? labels.negative : labels.positive
  return format.replace("{year}", Math.abs(value))
}
