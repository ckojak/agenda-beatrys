// Identidade do estúdio — UM ÚNICO LUGAR para trocar nome, endereço,
// WhatsApp, iniciais do logo e o tema de Natal.
// As CORES e FONTES ficam em src/index.css (:root) + tailwind.config.js.

export const BRAND = {
  name: 'Beatrys Macedo',
  shortName: 'Beatrys Macedo',
  initials: 'B',
  tagline: 'Extensão de cílios',
  // Endereço achado 08/12 ~20:56 no link de localização da página dela na
  // Agenda Ágil e confirmado no Google Maps (bio dela diz Jardim Primavera,
  // mas o Maps resolve para Jardim Santana do Pilar — confirmar com ela).
  address: 'Rua Agostinho de Oliveira, 1063 — Jardim Santana do Pilar, Duque de Caxias (RJ)',
  whatsappNumber: '5521966662887',
  whatsappUrl: 'https://wa.me/5521966662887',
  // Instagram dela: @beatrys_lashdesigner
  instagram: 'beatrys_lashdesigner',
  instagramUrl: 'https://instagram.com/beatrys_lashdesigner',
  // Link do Google Maps do estúdio — com ele preenchido, o botão
  // "Localização" aparece na entrada e no rodapé.
  mapsUrl: 'https://www.google.com/maps/search/?api=1&query=Rua+Agostinho+de+Oliveira,+1063,+Duque+de+Caxias,+RJ',
  // Frase curta do topo (no lugar do nome repetido, que já está no cabeçalho).
  heroPhrase: 'A vida é curta. Os cílios não precisam ser.',
} as const;

// Neve de Natal — desligar depois das festas (janeiro) mudando para false.
export const SNOW_ENABLED = true;
