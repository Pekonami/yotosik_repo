module ApplicationHelper
  def avatar_persona(persona, size: 144)
    if persona.imagen_perfil.attached?
      img_style = "width: #{size}px; height: #{size}px; object-fit: cover; border-radius: 999px;"
      return image_tag(persona.imagen_perfil, alt: "Foto de #{persona.username}", style: img_style)
    end

    iniciales = [persona.nombres, persona.apellidos].compact.map { |texto| texto.to_s[0] }.join.upcase
    iniciales = persona.username.to_s[0, 2].upcase if iniciales.blank?

    fallback_style = [
      "width: #{size}px; height: #{size}px; border-radius: 999px;",
      "display: flex; align-items: center; justify-content: center; font-weight: 700;"
    ].join(" ")
    content_tag(:div, iniciales.presence || "U", class: "avatar-fallback", style: fallback_style)
  end
end
