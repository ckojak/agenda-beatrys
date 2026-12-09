# Captura visual do admin da Agenda Ágil — especificação para refino pixel a pixel (08/12/2026)

Levantamento somente leitura no painel da Brenda (Studio Brenda Beauty), via navegador. Cores hex amostradas dos pixels; o resto são estimativas visuais em 1920×1000. Esta especificação é a base do refino do nosso admin (Beatys e Rafinha) — manter as cores da marca de cada site no lugar do azul da Agenda Ágil, e os nossos textos longos; nada de logo/marca da Agenda Ágil.

## Geral
- Fundo da página **BRANCO #FFFFFF** (antes cinza stone-100).
- Cartões brancos, borda **#E7E9EF**, raio **8–12px (usar ~10px, não 2xl)**, sombra quase imperceptível; densidade arejada.

## Sidebar
- Branca, ~250px, altura total.
- Item ativo com fundo em tom claro da cor da marca (no lugar do #E6EBF8 deles) e cantos arredondados.
- Rótulos em MAIÚSCULAS, 11–12px, semibold, cor escura, ícone de contorno à esquerda, seta "›" nos itens com submenu.
- Seção OUTROS com rótulo menor e mais claro em cinza; "SAIR" ao fim, em cinza.

## Top bar
- Branca, 56–60px, sem sombra forte, só divisória inferior fina.
- Busca à esquerda com lupa e placeholder "Buscar cliente, profissional ou serviço".
- À direita: sino, "Folga Rápida" (secundário) e "+ Novo agendamento" (primário).

## Botões
- Primário na cor da marca (bordô em degradê na Beatys, dourado na Rafinha — no lugar do azul #2652E4 deles), texto branco, altura 36–40px, raio ~6px, sem sombra.
- Secundário: fundo branco, borda e texto na cor da marca, mesma altura e raio.

## Tipografia
- Sans-serif limpa; títulos de página 20–24px semibold quase preto; subtítulos de seção 16–18px semibold; corpo 13–14px cinza escuro; textos de ajuda 12px cinza claro.

## Inputs
- Altura 40–48px nos formulários (36px nos filtros compactos), fundo branco, borda #CECFD8, raio 6–8px.
- Rótulo acima do campo, ~13px semibold escuro; texto de ajuda logo abaixo do campo, cinza claro ~12px.

## Badges
- Pill totalmente arredondado, com ponto colorido à esquerda, fundo pastel da cor + texto na cor forte (verde confirmado/pago, amarelo/laranja pendente, vermelho cancelado, cinza neutro).

## Painel
- Valor do KPI grande (26–30px) na cor da marca, variação % pequena ao lado (verde alta, vermelha queda), rótulo cinza embaixo.
- Primeiro cartão mais largo com link "Ver balanço →".
- Gráfico de linha fina na cor da marca sobre grade pontilhada, sem preenchimento.
- "Próximos Atendimentos": avatar circular à esquerda, etiqueta temporal pequena em vermelho ("em 1 dia"), nome do serviço em MAIÚSCULAS e negrito, data/hora em cinza com a hora na cor da marca, seta "→" à direita, divisória fina entre itens, barra verde fina na borda direita do próximo.

## Calendário (visão diária)
- Cabeçalho com subtítulo da data, setas ‹ ›, botão "Hoje", seletor Dia/Semana/Mês.
- Filtros de profissional e serviço acima da grade.
- Grade 08:00–21:00, rótulos de hora pequenos em cinza, colunas por profissional com avatar circular e nome em MAIÚSCULAS.
- Blocos de atendimento coloridos com raio pequeno; áreas livres brancas, indisponíveis em rosa claro listrado.

## Serviços
- Cabeçalho com contador + "+ Novo Serviço" primário à direita; busca + filtros de profissional e categoria.
- Abas de categoria em pills (ativa com fundo em tom claro da marca + borda da marca).
- Grade de cartões ~3 por linha: IMAGEM DE CAPA no topo do cartão (usar a foto do serviço quando existir, senão o bloco monograma da marca), nome em MAIÚSCULAS e negrito ~14px, linha de detalhes com ícones (duração e preço) em cinza, preço na cor da marca em destaque, rodapé com botões de ação (editar na cor da marca, excluir em vermelho/cinza); manter o cartão tracejado "Adicionar serviço" no fim de cada grupo.

## Edição de serviço
- Título com o nome do serviço e botões à direita ("Salvar Alterações" primário; "Cancelar" secundário).
- Miniatura de capa ~100×100px com cantos arredondados e botões "Trocar foto"/"Remover foto".
- Campos empilhados com rótulo acima.

## Clientes
- Cabeçalho com contador + "+ Novo Cliente" primário; busca + filtros de status.
- Tabela em cartão branco, cabeçalho em MAIÚSCULAS 11–12px cinza com divisória inferior, linhas 56–64px, avatar ~40px, nome em negrito escuro, contato em cinza na linha de baixo, ações com ícones (telefone/WhatsApp, editar, excluir) à direita; paginação ao fim.

## Agendamentos
- Pills de filtro rápido no topo (Hoje, Amanhã, status), busca, "+ Novo agendamento" primário.
- Tabela com o mesmo cabeçalho; pill de status com ponto; ações com ícones.

## Drawer "+ Novo agendamento"
- 480–520px de largura, altura total, fundo branco, overlay translúcido escurecido.
- Cabeçalho com título, subtítulo e "X" no canto superior direito.
- Corpo com etapas numeradas/rotuladas em sequência vertical (serviço com miniatura/nome/duração/preço; profissional com avatar; data e horário em grade de botões com o selecionado na cor da marca; dados do cliente; observações).
- Rodapé fixo com total/resumo à esquerda e botão primário de confirmação à direita, cancelar secundário.
