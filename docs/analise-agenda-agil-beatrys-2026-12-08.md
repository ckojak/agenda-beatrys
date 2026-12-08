# Análise passo a passo — Agenda Ágil da Beatrys (agendaagil.com/beatrys/)

> Pesquisa somente leitura em 08/12/2026 ~20:13–20:15. Nenhum agendamento criado, nada pago. Modal fechado no pagamento pelo "X". Dados de teste usados no formulário: Teste Beatys, CPF 111.444.777-35, (21) 99999-0003.

## O que torna a entrada limpa e bonita

- Uma só coluna centralizada, muito espaço em branco, um só botão de ação escuro.
- **Nenhum nome de serviço e nenhum preço na primeira tela.** Serviço, profissional, data e preço só aparecem depois que a visitante toca em "AGENDAR HORÁRIO".
- Paleta restrita: branco + rosa empoeirado (faixa curva) + cinza-escuro (botão). Foto circular como único elemento visual.

## Passo 1 — Entrada

- Fundo branco, faixa curva larga no topo em rosa empoeirado / bege rosado, descendo em arco até o meio da tela.
- Foto circular da profissional sobre a curva (mulher de vestido preto, ambiente claro), borda fina clara.
- **Não há o nome "Beatrys" como texto na tela** — só a foto (alt "Profissional"). Sem título do estúdio, lista, duração ou preço.
- Frase em cinza pequeno: "Escolha o dia e o horário que desejar."
- Botão principal "AGENDAR HORÁRIO" (caixa alta, fundo cinza-escuro quase preto, texto branco, pílula bem arredondada, centralizado).
- Link discreto "Ver meus agendamentos" em cinza → https://agendaagil.com/beatrys/wp-admin/cliente
- Linha divisória fina, depois 3 botões em pílula (brancos, borda cinza-clara, sombra suave, empilhados, ícone à esquerda em tom rosado/terroso):
  - WhatsApp → https://wa.me/5521993142490
  - Localização → href "https://" (QUEBRADO — não leva a lugar nenhum)
  - Instagram → https://instagram.com/beatrys_lashdesigner
- Rodapé: "Desenvolvido por:" + logotipo da Agenda Ágil.
- Cores exatas (hex) não puderam ser extraídas pela visualização — descritas como aparecem na tela; não inventar valores.

## Passo 2 — Modal de serviços (após "AGENDAR HORÁRIO")

- Modal sobre a página escurecida, cartão branco arredondado, "X" no canto superior direito.
- **O preço só aparece aqui — primeira vez que qualquer valor é mostrado.**
- Duas colunas: esquerda painel bege/creme com ícone de calendário e título "Selecionar Serviço" em laranja + subtítulo "Selecione o serviço que você gostaria de agendar."; direita lista rolável.
- Topo: fileira de bolinhas de progresso (primeira preenchida em laranja, demais cinza-claras).
- Cada serviço é uma linha: miniatura quadrada à esquerda (foto de cílios), nome em texto escuro, preço à direita separado por divisória vertical fina — preço em laranja/dourado terroso, alinhado à direita, menor que o nome, sem ser o elemento mais chamativo. Sem duração, descrição ou botão separado; clicar na linha inteira escolhe.
- Lista completa (18 serviços, R$35–R$200, grafias originais preservadas):
  - Volume Brasileiro R$145 | Volume 5D R$135 | Volume exprrss R$105 | Volume egípcio R$175 | Volume brasileiro brown R$135 | Mega Brasileiro R$180 | Fox yes R$140 | Capping luxo R$200 | Designer c/ Henna R$35 | Tudo de seda R$65
  - Manutenções: Volume Brasileiro manutenção R$115 | Volume 5D manutenção R$110 | Volume egípcio manutenção R$155 | Volume brown brasileiro manutenção R$105 | Mega Brasileiro manutenção R$150 | Fox yes manutenção R$110 | Tufo de seda manutenção R$35 | Tufo de seda /cola fria R$50
  - Inconsistência de grafia deles: "Tudo de seda" na lista principal e "Tufo de seda" nas manutenções.

## Passo 3 — Profissional (Volume Brasileiro, R$145)

- Painel esquerdo: ícone de duas pessoas, "Selecionar Profissional", texto "Você pode escolher um Profissional específico para realizar seu serviço ou selecionar qualquer um para atribuir um a você automaticamente".
- Um único cartão: foto circular + nome em 3 linhas em negrito: "Beatrys / Lash / designer". Sem outro profissional nem cartão "qualquer um".
- Painel fixo "RESUMO" à direita: "Serviço / Volume Brasileiro", "Localização / Studio", "VALOR / Volume Brasileiro R$145,00", rodapé "Preço total R$145,00".

## Passo 4 — Data e hora

- Painel esquerdo: ícone de calendário, "Escolha a data e hora" em laranja + "Escolha a data e hora que você gostaria de marcar."
- Calendário dez/2026 (30 nov–3 jan), dias SEG–DOM, setas ‹ › para trocar de mês.
- Dias indisponíveis/passados (30 nov; 1–9 dez; 11 dez; 25 dez Natal; 1º jan) em quadrados rosa-claro/bege rosado, número avermelhado/marrom, sem sublinhado e sem clique — inclui o domingo 6 dez (passado).
- Dias disponíveis em branco/cinza claro, com **sublinhado verde vivo** na parte inferior. Hover mostra balão "5 Disponível".
- **Domingos 13, 20 e 27 dez ESTÃO disponíveis** com o mesmo sublinhado verde — domingo não é uniformemente fechado lá; só o domingo 6 (passado) está em rosa.
- Dia 10 dez escolhido: quadrado preenchido em laranja, número branco.
- "Horários Disponíveis:" com botões em pílula verde-claro / texto verde-escuro. Dia 10: só 4 horários, de 2 em 2h: 13:00, 15:00, 17:00, 19:00. Escolhido 13:00: botão virou azul-marinho escuro, texto branco, "✓" à esquerda.
- RESUMO passou a mostrar, em laranja, "10 Dezembro, 13:00" abaixo do serviço.
- Botão "Próxima Etapa" (pílula laranja) no canto inferior direito; link "← Voltar" no inferior esquerdo.

## Passo 5 — Dados (formulário)

- Painel esquerdo: ícone de documento, "Insira as informações" em laranja + "Forneça detalhes de contato para que possamos enviar uma confirmação e outras informações de contato".
- Campos, nesta ordem: "Nome*" e "Sobrenome*" lado a lado; "CPF*" largura total; telefone com seletor de país "Brazil +55" (bandeira) + exemplo "+55 • 11 96123-4567"; "Email (opcional)" largura total.
- Interruptor azul **já ligado (ON)** com "Concordo em receber lembretes por WhatsApp" + caixa bege: "Ao concordar você receberá nossos lembretes por WhatsApp. Não enviamos Spam."
- Obrigatórios: Nome, Sobrenome, CPF (asterisco). Telefone sem asterisco visível, mas barrou o avanço vazio com aviso rosa "Telefone inválido".
- RESUMO incluiu "PROFISSIONAL / Beatrys Lash designer".
- Detalhe: ao digitar o CPF já formatado a máscara desformatou ("111. 44.4 7-77"); digitando só números funcionou ("111.444.777-35").

## Passo 5B — Verificação de telefone (etapa extra)

- Painel esquerdo "Verificar informações" / "Verifique se os dados estão corretos".
- Centro: "Olá, Teste Beatys", "Seu telefone está correto?", número "(21) 99999-0003" em destaque com ícone do WhatsApp, "É para este número que enviaremos a confirmação e os lembretes do seu agendamento no WhatsApp.", link "Corrigir número".
- RESUMO: linha única "Volume Brasileiro · 10 Dezembro, 13:00 · Beatrys Lash designer".

## Passo 6 — Pagamento (visto, sem pagar)

- Painel esquerdo: ícone de notas, "Pagamento" em laranja + "Pague com Pix" em cinza.
- Centro: título "Pagamento" em laranja, "X" para fechar. Único meio: botão quadrado grande com losango verde do Pix + "Pagar com Pix". **Não há cartão, boleto ou outra opção.**
- Barra bege/pêssego: "Valor do sinal: R$50,00" (valor em laranja).
- RESUMO final: "CLIENTE / Teste Beatys", "PROFISSIONAL / Beatrys Lash designer", "LOCALIZAÇÃO / Studio", "Serviço / Volume Brasileiro", "10 Dezembro, 13:00", "VALOR / Volume Brasileiro R$145,00", "Preço total R$145,00".
- **Atenção: o sinal deles é R$50,00 FIXO para um serviço de R$145,00 — não é 50% (que daria R$72,50).** A tela não explica o restante (não diz se os R$95,00 são pagos no local). Nosso site mostra o restante no estúdio — manter essa clareza.

## Deltas para o nosso site (o que muda / o que é decisão dela)

**Muda no nosso site (design/função):**
1. Entrada standalone: só hero (foto, frase, botão grande, "Ver meus agendamentos", pílulas WhatsApp/Instagram) — lista de serviços e preços SÓ aparecem depois de tocar em "Agendar horário".
2. Manter o que já fizemos: resumo fixo, calendário com marcador verde, cartão da profissional, frases por etapa, formulário com CPF, totais do Pix.

**NÃO muda sem decisão dela (dados dela, não design):**
- Catálogo: lá são 18 serviços (incl. 8 manutenções + Tufo de seda/cola fria); no nosso são 10. Confirmar o catálogo real.
- Sinal: lá é R$50 fixo no Volume Brasileiro; no nosso é 50% (R$72,50). Confirmar o modelo de sinal dela.
- Horários: lá o dia 10 tem só 13h/15h/17h/19h e domingos 13/20/27 abertos; no nosso são slots de 30 min 09h–16h e domingo fechado (seed). Confirmar dias/horários reais.
- WhatsApp: lá o botão aponta para wa.me/5521993142490; no nosso está 21 96666-2887. Confirmar qual é o certo.
- Localização: o botão deles é quebrado (href "https://"). No nosso continua escondido até ter endereço/URL válidos.

**Diferença deliberada (não copiar):**
- Lembretes por WhatsApp: lá o interruptor já vem LIGADO. No nosso continua DESLIGADO por padrão (consentimento tem que ser escolha dela, não pré-marcado). Se ele quiser mudar, é decisão explícita.
