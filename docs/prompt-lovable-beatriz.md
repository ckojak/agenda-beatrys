# Prompt Lovable — Site de agendamento da Beatys Macedo

> Prompt pronto para colar na Lovable (criar projeto novo). O site é uma RECRIAÇÃO para avaliação do site que já existe em produção (https://agenda-beatriz.vercel.app/). NÃO incluir nenhuma chave, token ou senha real neste prompt — só os NOMES das variáveis e os lugares para preencher depois.

---

## 1. O que é

Site de agendamento online para **Beatys Macedo**, lash designer (extensão de cílios e design de sobrancelhas), em **Jardim Primavera, Duque de Caxias (RJ)**. A cliente agenda sozinha pelo celular, paga um sinal via Pix ou cartão, e confirma no WhatsApp da profissional. Idioma: **português (pt-BR)**. Mobile-first (tem que ficar perfeito em 360px) e desktop.

## 2. Dados da profissional (públicos, podem ir no site)

- **Nome:** Beatys Macedo (Beatys com Y e S)
- **Instagram:** @beatrys_lashdesigner — https://instagram.com/beatrys_lashdesigner
- **WhatsApp:** +55 21 96666-2887 — https://wa.me/5521966662887
- **Bio dela:** "LASH DESIGNER 🔥🧡 — Designer de sobrancelhas 🧡 — A vida é curta. Os cílios não precisam ser."
- **Cidade:** Duque de Caxias (RJ), bairro Jardim Primavera
- **Cor da marca dela:** **laranja** (o coração laranja 🧡 está na bio dela) — usar laranja como cor de destaque do site, com fundo claro/creme e texto escuro. Nada de azul-marinho chapado nem vermelho chapado.
- **Foto:** foto de perfil circular dela (a foto do estúdio: ela de preto, espelho com luz). Se não houver a foto, usar monograma "B" como fallback.

## 3. Catálogo de serviços (10 serviços, preços e durações exatos)

| Serviço | Preço | Duração |
|---|---|---|
| Volume Brasileiro | R$ 145 | 120 min |
| Volume 5D | R$ 135 | 120 min |
| Volume Express | R$ 105 | 60 min |
| Volume Egípcio | R$ 175 | 120 min |
| Volume Brasileiro Brown | R$ 135 | 120 min |
| Mega Brasileiro | R$ 180 | 120 min |
| Designer c/ Henna | R$ 35 | 45 min |
| Tudo de Seda | R$ 65 | 45 min |
| Fox Eyes | R$ 140 | 120 min |
| Capping Luxo | R$ 200 | 120 min |

- **Sinal (depósito) padrão: 50% do valor**, pago na hora pelo Pix ou cartão. O restante é pago no estúdio.
- Mostrar em cada serviço: nome, descrição curta, duração, preço cheio e o valor do sinal.

## 4. Fluxo de agendamento (como a cliente vê, 5 etapas)

1. **Serviço** — grade de cartões com nome, descrição, duração, preço e sinal. Mostrar a profissional com foto, nome e especialidade logo após a escolha do serviço.
2. **Data e hora** — calendário mensal limpo: dia com vaga tem um **sinalzinho verde** (ponto ou sublinhado verde); dia sem vaga aparece em vermelho/desabilitado. Horários em pílulas; o selecionado fica bem destacado. Não repetir texto de "X livres" em todos os dias.
3. **Política** — texto da política da empresa (sinal confirma o agendamento; remarcação e cancelamento com regras) com checkbox de aceite obrigatório.
4. **Seus dados** — formulário: nome, sobrenome, CPF, telefone com DDI +55, e-mail (opcional) e seletor de lembretes por WhatsApp.
5. **Pagamento** — Pix (QR Code + copia-e-cola, com contagem regressiva e atualização automática quando o pagamento confirma) ou cartão via Mercado Pago. Depois do pagamento, botão **"Avisar a Beatys no WhatsApp"** com mensagem pronta (nome da cliente, serviço, data/hora e valor do sinal). Na tela do Pix pendente, o mesmo botão diz "estou pagando agora". Ter também botão **"Cancelar reserva"** (libera o horário; avisar que não há reembolso automático do Pix já pago).
- **Resumo fixo:** um cartão de resumo acompanha TODAS as etapas (no desktop ao lado, no celular fixo no rodapé) com serviço, data, hora, valor total, sinal a pagar agora e restante no estúdio. Os valores têm que estar sempre visíveis.
- **Frase de orientação em cada etapa:** um subtítulo curto explicando o passo.
- **Regras:** agendamento com no mínimo 2h de antecedência; no máximo 3 agendamentos futuros por cliente; cancelamento pela cliente até 4h antes. Reserva pendente expira em 30 minutos.
- **Página de entrada limpa e minimalista:** foto circular, frase curta, botão grande "Agendar horário", link "Ver meus agendamentos" e botões em pílula para WhatsApp e Instagram. Frase de destaque própria, curta e direta (não copiar a frase de nenhum outro sistema de agendamento).

## 5. Pagamento e conta Mercado Pago dela (direto) — ler com atenção

- O pagamento é via **Mercado Pago**. Cada profissional conecta a **própria conta Mercado Pago** dela por OAuth (botão "Conectar conta Mercado Pago" no painel admin). O dinheiro do sinal cai **direto na conta dela**.
- **Enquanto ela não conectar a conta dela, o site funciona em modo reserva (fallback):** o pagamento usa a conta do administrador, o dinheiro cai na conta dele e ele repassa para ela manualmente. Não bloquear a venda por falta de conexão — o fallback tem que existir.
- **Taxas (modelo 50/50):** a taxa total é dividida meio a meio — a cliente paga metade e a profissional absorve a outra metade. A taxa do Mercado Pago é Pix **0,99%** e cartão à vista **4,98%**. A plataforma fica com **R$ 2,00 fixos por pagamento aprovado** (via application_fee no Pix e marketplace_fee no cartão).
- **Exemplo real (Pix, sinal R$ 52,50):** cliente paga R$ 53,77 no modo com conta conectada (sinal + metade da taxa) e R$ 55,04 no modo fallback (sinal + taxa cheia). A profissional recebe o sinal menos a metade dela da taxa no modo conectado, e o sinal cheio no fallback.
- **NUNCA colocar chave, token ou senha real no código nem no prompt.** Deixar prontos os lugares para preencher depois, com estes nomes exatos de variáveis de ambiente:
  - `BEATRIZ_MERCADOPAGO_ACCESS_TOKEN` — token da conta dela (ou do admin no fallback)
  - `MP_APP_CLIENT_SECRET` — segredo do aplicativo Mercado Pago (para validar o webhook)
  - `DATABASE_URL` — banco Postgres
  - `ADMIN_PASSWORD_HASH` — senha do painel admin (hash bcrypt)
  - `SESSION_SECRET` — segredo da sessão do admin
- **Webhook:** o Mercado Pago avisa o pagamento numa URL própria do site; validar a assinatura (HMAC), conferir o valor pago e só então confirmar o agendamento. Pagamento aprovado com valor menor que o esperado deve ser rejeitado.
- **Descritor na fatura do cartão:** `LASH BEATRYS`.
- **Parcelamento no cartão:** quem paga o juro do parcelamento é definido na conta Mercado Pago dela ("parcelado comprador" = quem compra paga o juro). Não inventar lógica própria de juros.
- **Reembolso:** não automatizar; só registrar o estado (reembolsado ou não).

## 6. Painel da administradora (/admin, login com senha)

Painel completo em português com as abas: **Agenda** (com resumo do dia: atendimentos, confirmados, aguardando sinal, a receber no estúdio), **Serviços** (criar/editar, preço, duração, sinal configurável por serviço em % ou valor fixo, opção de pagamento 100%), **Pacotes** (vender pacote de sessões, desconto automático de 1 sessão ao concluir), **Estoque** (produtos, quantidade mínima, entrada/saída, consumo automático por serviço), **Anamnese** (formulários com perguntas, link único por agendamento, assinatura), **Recorrências** (semanal/quinzenal/mensal), **Caixa** (entradas/saídas manuais, fechamento com diferença), **Clientes** (lista, busca, importar/exportar CSV no formato da Agenda Ágil, bloqueio por WhatsApp, clientes sem comparecimento e perdidos, QR da página), **Profissionais** (cadastro com WhatsApp), **Horários** (dias e horas de funcionamento), **Financeiro** (por período: hoje, semana, mês, personalizado; faturamento, sinais, ticket médio, gráfico e exportação CSV), **Automação de WhatsApp** (painel de status dos lembretes: confirmação, 24h antes, 2h antes, cancelamento, aniversário — o envio automático ainda não existe, só o status e os textos), **Pagamentos** (lista por profissional, conexão Mercado Pago de cada uma, controle de repasse "Marcar como repassado").

## 7. Lembretes e WhatsApp

- Lembretes manuais com um toque (botão que abre o WhatsApp com a mensagem pronta): confirmar agendamento, lembrar amanhã, confirmar hoje. Horário de Brasília.
- Textos de lembrete com nome da cliente, serviço, data/hora e endereço (Jardim Primavera, Duque de Caxias - RJ).
- O envio automático via API oficial do WhatsApp fica para depois — deixar a estrutura e os textos prontos, sem prometer envio automático.

## 8. Tecnologia e entrega

- **Stack:** React + Vite + Tailwind, deploy na Vercel, banco Postgres (Neon). Site em produção em https://agenda-beatriz.vercel.app/ — esta recriação na Lovable é para avaliação e comparação de design.
- **Responsivo:** perfeito no celular (360px) e no desktop, sem surpresa de layout.
- **Privacidade:** página /privacidade explicando os dados coletados (nome, sobrenome, CPF, telefone, e-mail), finalidade, pagamento via Mercado Pago (o site não armazena dados de cartão) e direitos da titular.
- **Deixar tudo pronto para plugar as chaves:** variáveis de ambiente com os nomes exatos da seção 5, webhook configurado, e um passo a passo curto no final explicando onde colar cada chave quando ela conectar a conta dela.

## 9. O que NÃO fazer

- Não copiar textos, logotipo ou identidade visual de nenhum outro sistema de agendamento — marca, frases e paleta são próprias da Beatys (laranja).
- Não inventar avaliações, depoimentos ou fotos de clientes.
- Não colocar nenhuma chave, token, senha ou dado secreto real no código, no prompt ou na tela.
- Não bloquear a venda se a profissional ainda não conectou a conta Mercado Pago — o modo fallback tem que funcionar.
