module VideosHelper
  CATEGORY_BADGE_STYLES = {
    'hilarious' => { label: '🤣 爆笑', classes: 'bg-amber-100 text-amber-900 border-amber-200' },
    'healing' => { label: '🌿 癒やし', classes: 'bg-emerald-100 text-emerald-900 border-emerald-200' },
    'moving' => { label: '🥹 感動', classes: 'bg-rose-100 text-rose-900 border-rose-200' }
  }.freeze

  def video_category_badge(video)
    style = CATEGORY_BADGE_STYLES.fetch(video.category_tag)
    tag.span(
      style[:label],
      class: "inline-flex items-center px-2.5 py-1 rounded-full text-xs font-bold border #{style[:classes]}"
    )
  end
end
