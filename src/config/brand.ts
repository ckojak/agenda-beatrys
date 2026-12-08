// Identidade do estúdio — UM ÚNICO LUGAR para trocar nome, endereço,
// WhatsApp, iniciais do logo e o tema de Natal.
// As CORES e FONTES ficam em src/index.css (:root) + tailwind.config.js.

export const BRAND = {
  name: 'Beatrys Macedo',
  shortName: 'Beatrys Macedo',
  initials: 'B',
  tagline: 'Extensão de cílios',
  // Endereço ainda não confirmado com ela — 'A combinar' até ela informar.
  address: 'A combinar',
  whatsappNumber: '5521966662887',
  whatsappUrl: 'https://wa.me/5521966662887',
  // Instagram dela: @beatrys_lashdesigner
  instagram: 'beatrys_lashdesigner',
  instagramUrl: 'https://instagram.com/beatrys_lashdesigner',
  // Link do Google Maps do estúdio — vazio por enquanto: com ele vazio,
  // o botão "Localização" fica escondido.
  mapsUrl: '',
  // Frase curta do topo (no lugar do nome repetido, que já está no cabeçalho).
  heroPhrase: 'Cílios que valorizam o seu olhar',
  heroTitle: 'Escolha o dia e o horário que desejar.',
} as const;

// Neve de Natal — desligar depois das festas (janeiro) mudando para false.
export const SNOW_ENABLED = true;
