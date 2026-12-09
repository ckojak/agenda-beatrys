# Paridade Rafinha ↔ Beatrys — controle de sincronia

> **Regra do cliente (08/12/2026): toda alteração/atualização feita no site da
> Rafinha tem que ser feita também no site da Beatrys, e vice-versa quando for
> uma correção geral. Os dois sites andam juntos e atualizados, sempre em
> produção.**
>
> Este documento é o controle dessa sincronia. **Atualize-o a cada port.**
> Como portar: `git cherry-pick` do commit da Rafinha no repo da Beatrys
> (remote `rafinha` já configurado apontando para `~/workspace/agenda-rafinha`),
> resolvendo conflitos de marca (Beatrys × Rafinha), build + typecheck zero
> erros, push na main (deploy automático) e verificação ao vivo.

- **Rafinha:** https://agenda-rafinha.vercel.app/ — repo `ckojak/agenda-rafinha`
- **Beatrys:** https://agenda-beatrys.vercel.app/ — repo `ckojak/agenda-beatrys`
- **Base da cópia:** Beatrys copiada da Rafinha em 08/12/2026 (`1c32cca`), com a
  main da Rafinha em `34ab3a1` + `042217c`. Tudo que já estava na main da
  Rafinha nessa data veio junto na base.

## Tabela de paridade

Legenda: ✅ sincronizado · ⏳ pendente de port · 🔀 divergente por desenho
(não portar).

| Funcionalidade / correção | Commit Rafinha | Commit Beatrys | Data | Status |
|---|---|---|---|---|
| Pagamento + WhatsApp por profissional (token MP e WhatsApp da profissional do agendamento; fallback p/ conta admin) | `34ab3a1` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Fix: rewrite `/api/my-bookings/cancel` → `/api/my-bookings` (cancelamento pela cliente) | `042217c` | `1c32cca` (base) | 08/12/2026 | ✅ |
| **Pix 1/4:** botão "Avisar a {nome} no WhatsApp" na tela do Pix pendente, msg pré-preenchida ("estou pagando agora") p/ o número da profissional | `9a3160b` | `65645c4` | 08/12/2026 | ✅ |
| **Pix 2/4:** título da tela do Pix mostra o TOTAL (sinal + taxa); `get_booking_status()` mescla `fee_amount_cents` (sem migration) | `9a3160b` | `65645c4` | 08/12/2026 | ✅ |
| **Pix 3/4:** botão "Cancelar reserva" na tela do Pix pendente, confirmação inline, volta ao início (sem rota nova, 12 functions) | `9a3160b` | `65645c4` | 08/12/2026 | ✅ |
| **Pix 4/4:** `whatsappConfirmUrl()` com opção `pending` + mesmo botão no retorno do cartão em análise | `9a3160b` | `65645c4` | 08/12/2026 | ✅ |
| Taxa exibida conforme o modo real (split = metade; fallback = cheia): `mp_connected` em `/api/services` e `/api/professionals` + `calcDisplayFeeCents()` na tela de pagamento (antes a tela sempre mostrava split e o Pix cobrava a cheia na Beatys: R$ 53,77 vs R$ 55,04) | `cc44691` | `a3976f8` | 08/12/2026 | ✅ |
| UX como a Agenda Ágil: hero minimalista (foto em destaque, frase curta, botão grande, pílulas WhatsApp/Instagram, sem faixa escura), título próprio "Agende em menos de 1 minuto", resumo fixo com valores em todas as etapas (sidebar desktop + barra inferior celular), calendário com underline verde no dia com vaga / vermelho sem vaga / selecionado dourado (sem "N livres"), cartão da profissional no fluxo, frase de orientação por etapa, CPF no formulário (máscara + validação; SQL em `db/migrations/2026-12-08-cpf-cliente.sql`, APLICADO 08/12 ~20:05 nos dois bancos e verificado — coluna `customer_cpf` em `bookings` e `clients`, CPF gravado nas novas reservas) | `d7c3a09` | `49ee084` | 08/12/2026 | ✅ |
| Localização exata do estúdio no admin (aba Profissionais: endereço, link do Google Maps e botão "Usar minha localização atual" com geolocalização + Nominatim; o endereço salvo vale no site e nos lembretes; sem o SQL, o admin avisa e o site segue no endereço fixo de `brand.ts`) — SQL em `db/migrations/2026-12-08-localizacao-profissional.sql`, APLICADO nos dois bancos em 08/12 ~21:2x (colunas address, maps_url, latitude, longitude confirmadas) | `1169681` | `6fa68b5` | 08/12/2026 | ✅ |
| Neve de Natal desligada (`SNOW_ENABLED = false` em `src/config/brand.ts` nos dois) | `1169681` | `6fa68b5` | 08/12/2026 | ✅ |
| Entrada standalone (como a Agenda Ágil): primeira tela mostra SÓ o hero (foto, frase, botão grande "Agendar horário", "Ver meus agendamentos", pílulas WhatsApp/Instagram) — sem lista de serviços, preços ou durações; o fluxo (a partir da escolha do serviço) só aparece ao tocar em "Agendar horário"; "Ver meus agendamentos" abre a consulta; reserva restaurada (?reserva= / Pix pendente) vai direto ao fluxo; "Fazer outro agendamento" e cancelar o Pix voltam à entrada limpa | `ba17ba1` | `66087dc` | 08/12/2026 | ✅ |
| Multi-profissional (passo Profissional no fluxo, aba Profissionais, slots por profissional) | `c6c1c7c` + `959113f` | `1c32cca` (base) | 07/12/2026 | ✅ |
| Depósito configurável por serviço (% ou fixo) + opção pagar 100% | `43255e0` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Limites de agendamento (2h antecedência, máx. 3 futuros, cancelar até 4h antes) | `55b765f` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Pacotes de sessões (modelos, venda, baixa automática) | `fbc634e` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Estoque (produtos, movimentações, consumo por serviço) | `c23adec` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Anamnese digital (modelo, link por agendamento, página pública) | `9fb748f` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Recorrência (série semanal/quinzenal/mensal, pagamento por ocorrência) | `3024533` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Financeiro completo (caixa, comissões, fechamento) | `b43203c` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Foto por serviço (igual à Agenda Ágil): coluna `photo_url` em `public.services` (base64 reduzida no navegador para 800px JPEG 0,75, ou link https://; NULL = sem foto) — SQL em `db/migrations/2026-12-08-foto-servico.sql`, APLICADO nos dois bancos em 08/12 ~21:45; campo no admin com upload + preview + remover, miniatura na lista de serviços, cartão do site mostra a foto ou o monograma de iniciais; API valida prefixo `data:image/`/`https://` e máx. ~300 KB; sem função nova (upload dentro de `api/admin/[resource].ts`) | `5a0f9c8` | `b0e2a95` | 08/12/2026 | ✅ |
| Formulários de serviço e de profissional em janela modal grande (`AdminModal`: abre no topo por cima da página, fecha no ✕/Cancelar/fora/Esc, trava rolagem) + item "📍 Localização" no menu "⋮ Mais opções" que abre modal de localização do estúdio (endereço, link do Maps, botão "Usar minha localização atual", Salvar/Cancelar) salvando via `saveProfessional` com só os campos de localização; captura de localização refatorada em `captureLocationInto` genérica (`mergeLocationPatch` só preenche vazio) | `5a0f9c8` | `b0e2a95` | 08/12/2026 | ✅ — **superado pelo rebuild abaixo: os modais de serviço/profissional/localização viraram páginas próprias; o modal só ficou no construtor de perguntas da anamnese** |
| **Admin espelhado na Agenda Ágil (rebuild completo):** menu lateral fixo (18 itens + OUTROS: Recomendações, Indique e Ganhe, Ajuda, Suporte no WhatsApp, Sair), topo com busca, sino, Folga Rápida e "+ Novo agendamento" (drawer lateral: serviço, data, horários livres, cliente nova/procurar, sinal recebido direto, já confirmado e pago); formulários de cadastro/edição viram páginas próprias com Salvar no rodapé (serviço, profissional, localização, cliente, modelo de pacote, produto) — modal só no construtor de perguntas da anamnese; Serviços em cartões por categoria (Sem categoria por enquanto) + Categorias e Precificação (calculadora local, sem salvar); Pacotes (Pacotes vendidos / Modelos); Estoque (Produtos / Movimentações); Anamneses (Modelos / Últimas preenchidas); Profissionais (Todos / Comissões); Caixa vira Entradas (lista, formas de pagamento, fechamento) e Saídas (adicionar, lista, classificações); Financeiro vira Agendamentos (Todos/Recorrências/Indicadores) e Relatórios Financeiro (balanço, por serviço, por pagamento, conciliação com repasses, por classificação); novos Painel (KPIs mês atual vs anterior + próximos atendimentos), Recomendações (checklist com progresso), Indique e Ganhe (R$ 20 por indicação após a 1ª mensalidade), Ajuda, Política da empresa (só leitura), Localizações (cartão Matriz + editar), Configurações (Geral, Dados Cadastrais, Pagamentos Online, Template de Mensagens, Histórico de atividades); backend sem função nova: POST `/api/admin/bookings` cria agendamento já confirmado e pago (sinal recebido direto, sem repasse) e POST `/api/admin/clients?action=create` cadastra cliente | `1c3f53d` | `c59205d` | 08/12/2026 | ✅ |
| **Restyle do admin no padrão visual da Agenda Ágil (2ª passada):** design system em `src/index.css` (`.admin-card`, `.admin-input`, `.admin-label`, `.admin-group-title`, `.admin-btn-primary` na cor da marca, `.admin-btn-secondary`, `.admin-danger-link`, `.admin-table`, `.admin-badge`): fundo da página stone-100, cartões brancos com mesmo raio/borda/sombra, campos padronizados com foco na cor da marca, tabelas com cabeçalho cinza claro (maiúsculas) e selos de fundo suave; títulos de seção com subtítulo de orientação (`NAV_SUBTITLES`, 21 seções); títulos de grupo nos formulários (Informações gerais, Dados pessoais, Localização do estúdio, Foto do serviço, Sinal e pagamento) e no drawer (Serviço e horário, Cliente, Pagamento); Painel com valores dos KPIs maiores; Serviços com bolinha colorida no cartão; drawer com fundo branco e rodapé com Criar agendamento. **Bug Relatórios:** timeout de 20s com AbortController em `request()` (`src/lib/api.ts`) + "Carregando..." só antes da primeira carga (`reportLoaded`) — sem ele, uma consulta travada deixava o loading preso para sempre enquanto a tabela já mostrava zeros. **Bug SubTabs:** `pr-2` no container rolável para a última pílula não ficar cortada na borda. **Ajustes de marca no port:** botões primários e pílulas ativas com texto branco sobre o bordô (na Rafinha é texto escuro sobre o dourado); `.admin-btn-primary` com o degradê bordô; foco dos campos bordô. Sem mudança de lógica de negócio, fluxo, pagamento, banco ou auth | `b8847d6` | `bccc2cd` | 08/12/2026 | ✅ |
| **Refino pixel a pixel do admin no padrão Agenda Ágil (3ª passada) + responsividade 360px:** fundo branco #FFFFFF, cartões raio ~10px borda #E7E9EF, botões primários raio ~6px altura 36–40px, inputs 40–48px borda #CECFD8 raio 6–8px, badges pill com ponto, sidebar com ícones + rótulos maiúsculos 12px + "›", top bar branca com busca; Painel: KPIs 28px na cor da marca com variação %, gráfico de linha fina sobre grade pontilhada, próximos atendimentos com avatar; Calendário: grade diária 08:00–21:00 por profissional, indisponível rosa listrado; Serviços: cartões com capa, busca + filtro por profissional; edição com título + botões e miniatura 100×100; Clientes: tabela com avatar + WhatsApp + paginação 20/pág; Agendamentos: filtros por status + tabela; drawer 520px com etapas numeradas e total no rodapé; tabelas mensais JAN–DEZ com min-w 880px e rolagem horizontal; responsividade: KPIs 1 coluna no celular, top bar compacta ("+ Novo"), grids de formulário 1 coluna, sidebar deslizante, zero overflow horizontal a 360px (testado em Chrome headless com o admin logado — cópia descartável em /tmp). **Ajustes de marca no port:** pills/botões ativos com texto branco sobre o bordô (na Rafinha é texto escuro sobre o dourado claro); `.admin-btn-primary` com o degradê bordô; gráfico de linha do Painel em #800020 (o de Indicadores segue em barras bordô, como na Rafinha em dourado); QR `qr-agendamento-beatrys.png`. Sem mudança de lógica de negócio, fluxo, pagamento, banco ou auth | `9dbeeac` | `bd55704` | 08/12/2026 | ✅ |
| Clientes: bloqueio, faltosos, perdidos e QR da página pública | `2d0f22e` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Clientes: importar/exportar CSV no formato do Agenda Ágil | `8bbc1ab` / `e7e8457` | `1c32cca` (base) | 08/12/2026 | ✅ |
| WhatsApp automação: painel de status e roadmap (sem envio automático) | `090b8c7` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Responsivo (site e admin em 360px e desktop) | `58b20c7` / `9f5728f` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Split Mercado Pago 50/50 + `application_fee`/`marketplace_fee` R$ 2,00 | `05fb21a` / `aed9d71` | `1c32cca` (base) | 07–08/12/2026 | ✅ |
| Fix tela em branco no admin (TDZ `isPaid`/`isRefunded`/`feeOf`) | `76afb16` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Consolidação p/ 12 Serverless Functions (limite do plano Hobby) | `0e34c39` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Menu "⋮ Mais opções" no admin (abas secundárias) | `35dd42c` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Resumo do dia, aniversário DD/MM, erro amigável de pagamento, abas fixas + cron diário de liberação de reservas (`0 9 * * *` UTC) | `ee38d1a` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Correção de textos grudados (serviço + profissional) | `a9c4049` | `1c32cca` (base) | 08/12/2026 | ✅ |
| Política: tolerância de atraso 10 min (padrão) | `cf503e4` | `1c32cca` (base) | 07/12/2026 | ✅ |
| Migration `get_booking_status` devolvendo `professional_whatsapp` | — (não existe: na Rafinha o campo vem da camada API, `api/my-bookings.ts` junta `pr.whatsapp`; o `5e95d26` da Beatrys recria a função em SQL, redundante mas inofensivo — os dois sites devolvem o campo) | `5e95d26` | 08/12/2026 | ✅ equivalente |

## Divergências por desenho (não portar)

| Item | Rafinha | Beatrys |
|---|---|---|
| Marca / nome exibido | Rafinha Moraes — Lash Rafinha Moraes | Beatrys Macedo — @beatrys_lashdesigner |
| Cor de destaque | Dourado (#B8923A) | Bordô em degradê/metálico forte (#560015 → #800020 → #c9184a, brilho metálico diagonal bem visível; faixa curva em rosa-vinho claro #f3c9d2) — fundo creme e texto escuro mantidos |
| Descriptor Mercado Pago | `LASH RAFINHA` | `LASH BEATRYS` |
| Catálogo | Serviços da Rafinha (ex.: Henna R$ 40, 30% sinal) | 10 serviços próprios da Beatrys |
| WhatsApp do estúdio / profissional | (21) 99218-5302 | (21) 96666-2887 |
| Instagram | @lash.rhafinhamorais | @beatrys_lashdesigner |
| Banco de dados | Neon `agenda-rafinha` | Neon `agenda_beatriz` (separado) |
| Env vars | `RAFINHA_*` | `BEATRIZ_*` |
| Conta MP conectada (Split) | KOJAKSOLUCOES (pessoal do Carlos) | Fallback p/ conta admin até ela conectar a dela |
| Senha de admin | Própria (cofre) | Própria `Beatrys9877` (cofre) |
| Cookie de sessão admin | `rafinha_admin` | `beatriz_admin` |
| Foto de marca | `public/brand/` da Rafinha | `public/brand/perfil.jpg` (foto do estúdio da Beatrys) |

## Compartilhado entre os dois (não mexer sem avisar)

- Aplicativo Mercado Pago **"PremierPass e Tv Oculta"** (nº 2789923559643704):
  5 URIs de redirecionamento registradas (inclui as de produção das duas).
  Não apagar o app nem regenerar o Client Secret — quebra os dois sites.
- Conta admin/CNPJ do Mercado Pago como fallback de pagamento nos dois sites.

## Histórico de ports

- 08/12/2026 — `9a3160b` → `65645c4`: 4 correções da tela do Pix
  (cherry-pick; conflito em `src/lib/api.ts` resolvido mantendo fallback
  "Beatrys"; fallbacks "Rafinha" em `BookingPage.tsx`/`ReturnPage.tsx`
  trocados por "Beatrys").
- 08/12/2026 — `d7c3a09` → `49ee084`: UX como a Agenda Ágil
  (cherry-pick; conflito em `src/config/privacy.ts` resolvido mantendo
  "Beatrys Macedo" + CPF; `docs/prompt-lovable-beatriz.md` entrou junto no
  commit — doc já existente no repo, sem segredos).
- 08/12/2026 — `ba17ba1` ↔ `66087dc`: entrada standalone (mesma mudança
  aplicada nos dois repos, arquivos idênticos salvo o fallback de nome
  "Beatrys"/"Rafinha"; commit da Beatrys inclui ainda a análise passo a
  passo `docs/analise-agenda-agil-beatrys-2026-12-08.md` e a correção do
  prefixo do lock no SQL do CPF para "agenda-beatriz-").
- 08/12/2026 — Beatys, sem port (divergência por desenho): paleta dourada
  → laranja da marca dela (`2b10853`, só `src/index.css` — escala `gold-*`
  virou laranja #E8892B — e a barra do gráfico do Financeiro em
  `src/pages/AdminPage.tsx`). Espresso/creme/texto escuro mantidos. A
  Rafinha continua dourada. **Superado em 08/12/2026 à noite: o laranja
  virou bordô** — primeiro chapado (`6fa68b5`: rampa bordô #800020, texto
  sobre o destaque passa a branco, barra do Financeiro #800020) e depois
  em degradê/metálico (`fcb614f`: regra `.bg-gold-500` em `src/index.css`
  com degradê #560015 → #800020 → #a4133c + brilho acetinado; barra do
  gráfico com `url(#bordoBar)`). Sem #E8892B e sem #fbddb0 no bundle.
  Degradê fortalecido em `6f28d94` (08/12, Carlos achou o anterior tímido
  demais no celular): ponta viva #c9184a, gloss mais forte e faixa de brilho
  metálico diagonal bem perceptível; barra do gráfico com topo #c9184a.
  Anéis/bordas seguem bordô sólido (linhas finas de 1px).
- 08/12/2026 — `1169681` ↔ `6fa68b5`: localização exata no admin + neve
  desligada (mesma mudança nos dois repos: SQL
  `db/migrations/2026-12-08-localizacao-profissional.sql` — APLICADO
  nos dois bancos em 08/12 ~21:2x —, API + admin + site público com fallback para
  `brand.ts`, `SNOW_ENABLED = false` nos dois; só a paleta não foi
  portada: Beatys bordô, Rafinha dourada).
- 08/12/2026 — `04344c1` ↔ `5c34c16`: entrada igual à Agenda Ágil (mesma
  mudança aplicada nos dois repos, arquivos idênticos salvo a paleta:
  faixa curva `hero-band` atrás da foto circular — pêssego `gold-200`
  #fbddb0 na Beatys, dourado claro `gold-200` #eee0ae na Rafinha —, título
  grande removido da entrada, foto maior, slogan em cinza pequeno, botões
  WhatsApp/Instagram empilhados de largura cheia; Localização só se houver
  Maps URL. `heroTitle` removido de `src/config/brand.ts` nos dois.
- 08/12/2026 — `e650fd2` ↔ `0057af5`: fluxo de agendamento vira página própria `/agendar` (mesma mudança nos dois repos, arquivos idênticos salvo a paleta: rota `/agendar` em `src/App.tsx` com `BookingPage`; `started` passa a seguir a rota em `src/pages/BookingPage.tsx`; "Agendar horário" navega para `/agendar`, voltar volta para `/`, recarregar em `/agendar` mantém o fluxo, Pix pendente restaurado vai direto para `/agendar`, "Retomar pagamento" usa `/agendar?reserva=...`, `resetFlow` (cancelar Pix / "Fazer outro agendamento") volta para `/`, hero só na entrada; "Voltar para agendar" do `/retorno` aponta para `/agendar`. Nada do fluxo em si mudou. Verificado ao vivo nos dois: `/`, `/agendar`, `/agendar?reserva=...` e `/admin` com 200.
- 08/12/2026 — `5a0f9c8` ↔ `b0e2a95`: foto por serviço + modais no admin (mesma mudança nos dois repos, arquivos idênticos salvo a paleta e as divergências de marca já conhecidas: foto por serviço com `photo_url` base64 reduzida no navegador (800px JPEG 0,75) ou link https://, campo no admin com upload + preview + remover, miniatura na lista, cartão do site mostra a foto ou o monograma; formulários de serviço e de profissional em janela modal grande `AdminModal`; item "📍 Localização" no menu "⋮ Mais opções" abre modal de localização do estúdio salvando via `saveProfessional`. Verificado ao vivo nos dois: `/api/services` devolve `photo_url` (null, sem foto ainda) e `/api/professionals` devolve os campos `address`/`maps_url`; bundles novos contêm "Foto do serviço", "Localização do estúdio" e "Usar minha localização atual". Atenção: `address`/`maps_url` ainda estão NULL no banco nos dois — o endereço da Beatys hoje vem do fallback de `brand.ts`; salvar pelo modal grava no banco. O teste de clique/salvamento no admin precisa de verificação no navegador (sessão logada).
- 08/12/2026 — `1c3f53d` → `c59205d`: admin espelhado na Agenda Ágil (cherry-pick; 2 conflitos em `src/pages/AdminPage.tsx`, ambos no menu lateral — resolvidos com a versão nova, trocando `text-ink` por `text-white` no dourado, padrão da Beatys; mais 3 ajustes de marca no port: "Cor da marca: dourado" → "bordô em degradê" em Configurações › Geral, gráfico do Painel com o degradê bordô `bordoBarPainel` igual ao do Financeiro, e o contador do dia atual no calendário mensal com texto branco sobre o dourado. O commit da Beatys inclui ainda `docs/mapa-admin-agenda-agil-2026-12-08.md` + `docs/prints-agenda-agil/entrada-agenda-agil.jpg` — docs do levantamento da Agenda Ágil que estavam sem versionar no repo. Verificado ao vivo nos dois: bundles novos contêm os rótulos do menu novo; `/api/services` e `/api/professionals` respondem. O teste de clique/navegação no admin precisa de verificação no navegador (sessão logada).

- 08/12/2026 — `9dbeeac` → `bd55704`: refino pixel a pixel do admin no padrão Agenda Ágil + responsividade 360px (cherry-pick; 10 conflitos — 1 em `src/index.css` (`.admin-btn-primary`, resolvido com a versão nova; o override de degradê bordô continua valendo) e 9 em `src/pages/AdminPage.tsx`, todos resolvidos mantendo o padrão Beatys de texto branco sobre o bordô sólido nas pílulas ativas e no item ativo da sidebar, o arquivo `qr-agendamento-beatrys.png` e o gráfico de linha do Painel em #800020; o gráfico de Indicadores segue em barras bordô, igual ao da Rafinha em dourado. O commit da Beatys inclui ainda `docs/captura-visual-admin-agenda-agil-2026-12-08.md` — especificação da captura visual. Verificado ao vivo: bundles novos nos dois sites; o teste a 360px foi feito em Chrome headless (cópia descartável, sem backend) — sem overflow horizontal, sidebar/drawer/KPIs/calendário/tabelas conferidos por screenshot. O teste de clique/salvamento no admin com dados reais precisa de verificação no navegador (sessão logada).
- 09/12/2026 — `0e676a0` ↔ `c681b2c`: acertos no admin — datas em pt-BR, 1º card de KPI mais largo, trava de carregamento dos KPIs (mesma mudança nos dois repos, arquivos idênticos salvo a paleta: `formatDateShort` ("qua, 09 de dez") na tabela de Agendamentos, na Conciliação e na lista do Calendário; Painel com grid 2 col no celular / 5 no desktop e 1º card `col-span-2` em todas as larguras; `rangeLoaded` + geração em `loadRange` (respostas defasadas ignoradas), Painel volta ao mês atual ao abrir, "Carregando…" até os dados chegarem no Painel, em Indicadores, nos gráficos, em Próximos atendimentos e em Novos clientes. Achado na investigação: nenhum `toDateString` existe no código nem no bundle ao vivo (o formato inglês relatado não vem deste código — o bundle ao vivo já era o commit anterior e não contém weekday em inglês); a causa raiz da inconsistência do Faturamento era a falta de trava de carregamento (`loadingRange` começava `false`, `rangeBookings` vazio e compartilhado entre seções, sem refresh do mês atual ao abrir o Painel). Verificado ao vivo: build + typecheck zero erros nos dois; bundles novos; `/api/services` e `/api/professionals` respondem.
