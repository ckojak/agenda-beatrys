# Mapa do admin da Agenda Ágil — levantamento somente leitura (08/12/2026)

Painel do Studio Brenda Beauty (agendaagil.com/studiobrendabeauty), plataforma WordPress + plugin LatePoint. Login autorizado pela Brenda. Nada criado/editado/salvo; nenhum dado pessoal de cliente copiado — só estrutura, rótulos e organização. Acesso: /studiobrendabeauty/login → wp-login → /studiobrendabeauty/painel/ (admin.php?page=latepoint).

## 0. Padrão geral de layout

- Menu lateral esquerdo fixo (ícone + rótulo em MAIÚSCULAS), com botão de recolher no rodapé do menu; conteúdo à direita, fundo claro, cartões brancos.
- Topo de todas as telas: busca "Buscar cliente, profissional ou serviço", sino de notificações, botão "Folga Rápida" (menu suspenso: "Dia Inteiro" e "Parcial") e botão "+ Novo agendamento" (abre drawer lateral à direita, não página).
- Dentro de cada seção, subpáginas são abas no topo do conteúdo (ex.: "Serviços / Categorias / Precificação"). Item ativo do menu destacado.
- Itens com seta expansora abrem submenu flutuante ao lado do menu, com os mesmos destinos das abas da página. Itens sem seta abrem uma única tela.
- Formulários de cadastro/edição são PÁGINAS PRÓPRIAS (não modais), botão de salvar no rodapé da página; "Excluir" é link vermelho discreto no rodapé. Exceções em modal: construtor de perguntas da anamnese e o "Novo agendamento" (drawer).
- Tabelas: cabeçalho cinza claro, filtros abaixo de cada coluna, paginação "Mostrando X até Y do total de Z", seletor "20 por página", botões "Baixar .csv" e "Personalizar tabela" nas listas principais.

## 1. Navegação principal (ordem exata do menu lateral)

PAINEL · CALENDÁRIO · AGENDAMENTOS · CLIENTES · ENTRADAS DE CAIXA · SAÍDAS DE CAIXA · ANAMNESES · SERVIÇOS · PACOTES · ESTOQUE · PROFISSIONAIS · RELATÓRIOS FINANCEIRO · HORÁRIOS DE ATENDIMENTO · PÁGINA DE AGENDAMENTO · POLÍTICA DA EMPRESA · CONEXÃO WHATSAPP (selo verde "WhatsApp conectado") · LOCALIZAÇÕES · CONFIGURAÇÕES. Depois, sob o título "OUTROS": RECOMENDAÇÕES (selo "1"), INDIQUE E GANHE (selo "1/10"), AJUDA, SUPORTE NO WHATSAPP, SAIR.

Submenus (seta expansora):
- CALENDÁRIO: Diário, Semanal, Mensal, Visualização em lista.
- AGENDAMENTOS: Todos, Recorrências, Indicadores.
- CLIENTES: Adicionar cliente, Lista de todos os clientes, Top clientes por faturamento, Top clientes por frequência, Clientes sumidos, Clientes que furam a agenda.
- ENTRADAS DE CAIXA: Lista de todas as entradas, Formas de pagamento.
- SAÍDAS DE CAIXA: Adicionar saída, Lista de todas as saídas, Classificações.
- ANAMNESES: Modelos anamneses, Últimas preenchidas.
- SERVIÇOS: Serviços, Categorias, Precificação.
- PACOTES: Pacotes vendidos, Modelos de pacote.
- ESTOQUE: Produtos, Movimentações.
- PROFISSIONAIS: Todos os profissionais, Comissões.
- RELATÓRIOS FINANCEIRO: Balanço, Faturamento por serviço, Entradas de caixa por forma de pagamento, Conciliação, Saídas de caixa por classificação.
- LOCALIZAÇÕES: Todos os locais.
- CONFIGURAÇÕES: o clique navega direto para a tela "Geral"; subpáginas são as 5 abas da própria tela (Geral, Dados Cadastrais, Pagamentos Online, Template de Mensagens, Histórico de atividades).

## 2. Seção por seção

### PAINEL (dashboard)
Título "Painel". Cartões de KPI no topo: "Faturamento", "Atendimentos", "Horas Trabalhadas", "Novos Clientes", "Ticket médio" (valor do mês + variação vs. mês anterior). Filtro "Últimos 30 dias" + "Último mês". Gráfico "Faturamento dos últimos 30 dias" (barras por dia). Abaixo, duas colunas: "Próximos Atendimentos" (horário, serviço, profissional, cliente, botão "Ver mais") e "Visualização do dia" (grade de horários do dia com blocos coloridos por status e indicador de folga).

### CALENDÁRIO
Abas "Diário | Semanal | Mensal | Lista". Faixa de dias do mês (1–31) com dia da semana, botões "Hoje", anterior/próximo, "EXPANDIR". Vista diária: grade de horários (09:00–21:00), uma coluna por profissional; cada agendamento é um bloco colorido com horário, serviço, cliente e ícone de status; bloco cinza "Folga". Clicar num bloco abre o detalhe do agendamento.

### AGENDAMENTOS
Abas: "Todos" (tabela), "Recorrências", "Indicadores".
- Todos: botões "Personalizar tabela", "Baixar .csv", seletor "Ordem: Criação". Colunas: SERVIÇO, DATA E HORA, QUANDO (ex.: "Hoje"), PROFISSIONAL, CLIENTE, STATUS PAGAMENTO (selos: Pago / Pendente / A Receber / Falha / Reembolsado), STATUS (selos: Aprovada / Cancelada / Não comparecimento / Pendente pagamento), CRIAÇÃO, ID. Filtro por texto abaixo de cada coluna + seletores de profissional/serviço/status.
- Recorrências: colunas SÉRIE, CLIENTE, SERVIÇO, PROFISSIONAL, REPETIÇÃO (ex.: "Toda semana"), PERÍODO, AGENDAMENTOS, PRÓXIMO, SITUAÇÃO (Ativa / Concluída / Encerrada). Indicação de datas remarcadas ("Remarcado de...").
- Indicadores: filtros Profissional / Serviço / Ano / Mês. Cartões: "Comparecimento", "Não comparecimento", "Cancelamento", "Receita perdida", "Recuperado", gráfico "Evolução mensal", bloco "Pagamento online" (Total agendamentos / Pagamento aprovado / A receber / Pago / Pendente) com gráfico de linhas.

### CLIENTES
Abas: "Adicionar cliente", "Lista de todos os clientes", "Top clientes por faturamento", "Top clientes por frequência", "Clientes sumidos", "Clientes que furam a agenda".
- Lista: colunas ID, NOME COMPLETO (avatar circular), TELEFONE, E-MAIL, TOTAL DE AGENDAMENTOS, DATA DE ANIVERSÁRIO, STATUS (selos: Ativo / Bloqueado), REGISTRADO EM, botão "Editar". Filtros por coluna, "Aniversário em" (mês), status (Todos / Bloqueado), "Filtrar por data", "Baixar .csv". 20 por página.
- "Adicionar cliente" (página própria): "Informações gerais" com "Adicionar foto" (avatar); "Dados pessoais": Nome*, Sobrenome*, Telefone* (+55), Data de aniversário, Email, CPF, Observações; "Endereço": CEP, Logradouro, Nº Imóvel, Bairro, Estado (UFs), Cidade. Botão "Salvar cliente" no rodapé.
- Detalhe/editar: mesmo formulário, título "Editar cliente", selo "Identificação do Cliente: [nº]", chave "Bloquear cliente"; rodapé: botões "Atendimentos", "Prontuário", "Anamnese", "Pacotes", "Salvar alterações" e link "Excluir cliente".

### ENTRADAS DE CAIXA
Abas: "Lista de todas as entradas", "Formas de pagamento". Título "Entradas de caixa". Cartão de resumo "Total aprovado" + filtros "Data de pagamento" (mês) e "Status" (Todos / Aprovado / Pendente / Cancelado). Colunas: ID, AGENDAMENTO (link "Agendamento #n"), CLIENTE, PROFISSIONAL, MÉTODO (selos: Pix / Cartão / Dinheiro / Mercado Pago / Boleto), VALOR PAGO, STATUS (Aprovado / Pendente / Cancelado), DATA DO PAGAMENTO, CRIADO EM. "Baixar .csv".
- Formas de pagamento: lista reordenável ("Mover para cima/baixo"), "Editar" por método, "Adicionar Forma de Pagamento".

### SAÍDAS DE CAIXA
Abas: "Adicionar Saída", "Lista de todas as saídas", "Classificações". Colunas: ID, PAGO A, DESCRIÇÃO, CLASSIFICAÇÃO (selos: Geral / Investimento / Estoque), VALOR, DATA DA SAÍDA, OBSERVAÇÕES, "Editar". Filtro "Até hoje / Previstas / Todas" + filtro por data.
- "Adicionar Saída": Pago a, Descrição, Tipo de lançamento (Único / Parcelado / Recorrente), Valor, Data da saída, Classificação (Geral / Investimento / Estoque), Forma de pagamento (opcional), Observações. Botão "Salvar Despesa".
- Classificações: lista "Estoque", "Investimento", "Geral", cada uma com "Editar", botão "Adicionar Classificação".

### ANAMNESES
Abas: "Modelos anamneses", "Últimas preenchidas". Botão "+ Adicionar Modelo".
- Modelos: tabela ID, NOME, PERGUNTAS (botão "Configurar Perguntas"), LINK (botão "Copiar Link"), editar. 1 modelo: "Anamnese Geral e Termo de Responsabilidade".
- "Configurar Perguntas" abre MODAL construtor: perguntas "PERGUNTA #1"–"#6" e "CONSENTIMENTO #LGPD", cada uma com Título/Pergunta, Tipo de Resposta (Texto curto / Texto longo / Seleção / Checkboxes), "Obrigatório? (Sim/Não)", "Opções" (separadas por vírgula), alça de arrastar, excluir. Temas: objetivo, histórico de saúde, alergias, cirurgias, medicamentos, observações, consentimento LGPD. Botões "Adicionar Pergunta", "Salvar Todas", fechar (X).
- Últimas preenchidas: tabela com botão "Ver Modelo".

### SERVIÇOS
Abas: "Serviços", "Categorias", "Precificação". Filtros "Ativos" / "Desativados".
- Aba Serviços: NÃO é tabela — cartões agrupados por categoria (ex.: Cílios, Sobrancelhas, Unhas simples, Unhas de gel, Sem categoria). Cada cartão: bolinha colorida, nome, avatares dos profissionais ("Profissionais:"), "Duração: X min", "Valor: R$ X", "Cobrança Pix: ativo/inativo", "Horário padrão", botão "Editar serviço". Sem miniatura de foto na lista (a imagem só aparece dentro do formulário). Ao fim de cada grupo, cartão tracejado "Adicionar serviço".
- Formulário de edição (página própria):
  - Informações gerais: "ID do serviço", Nome do Serviço, Pequena descrição, Cor de fundo (hex), Categoria (dropdown + "Adicionar categoria"), Status (Ativo / Desabilitada), Visibilidade (Visível para todos / só admins e profissionais).
  - Imagem: "Seleção de Imagem" com miniatura e "Trocar foto".
  - Duração: "Duração do serviço" (min), "Usar um intervalo diferente neste serviço", "Exibir horários para o cliente a cada" (5–120 min, com prévia "O cliente vê: 09:00, 10:30...").
  - Valor e pagamento: "Valor do serviço" (R$), chave "Exibir valor para o cliente", seção "Pagamentos": "Habilitar pagamento online", "Mostrar opção de permitir pagar mais tarde", "Mostrar opção de pagar entrada", "Entrada" (R$), "Mostrar opção de pagar valor total", "Cobrar apenas de novos clientes".
  - "Profissionais que oferecem este serviço": checkboxes + "Selecionar tudo".
  - "Agenda do Serviço": "Definir agendamento personalizado"; "Dias com horários personalizados" (+ "Adicionar dia"); "Feriados e folgas"; "Folgas parciais".
  - "Materiais consumidos": "Adicionar produto" (baixa do estoque).
  - "Atendimento em Grupo": "Capacidade Máximo [1]".
  - "Serviço Adicional": "Ajustar serviços adicionais".
  - Rodapé: "Salvar alterações" e "Excluir serviço".
- Categorias: lista reordenável por arrastar, cabeçalho expansível com ID, "X Serviços vinculados", edição; dentro, linhas dos serviços (nome + ID). "Criar nova categoria" no fim.
- Precificação: "Custos fixos mensais" (Aluguel e condomínio; Luz, água, internet e telefone; Funcionários fixos; Contador, sistemas e assinaturas; Pró-labore; Impostos fixos; Outros custos fixos); "Deduções por serviço" (Imposto sobre faturamento %, Taxa média da maquininha %); "Meta de lucro" (Lucro desejado em cada serviço %). Botão "Salvar e ver a precificação".

### PACOTES
Abas: "Pacotes vendidos", "Modelos de pacote". (Neste painel, ambos vazios, com botões "Vender pacote" / "Adicionar modelo".)

### ESTOQUE
Abas: "Produtos", "Movimentações". (Vazios aqui, com botões "Adicionar produto" / "Novo lançamento".)

### PROFISSIONAIS
Abas: "Todos os Profissionais", "Comissões".
- Lista em cartões (reordenáveis por arrastar): foto, nome, telefone, selo "Horário personalizado", bolinhas seg–dom com dias de trabalho, "Hoje: Em serviço / Fora de serviço" com horário, "Reservas" (nº), edição. Cartão tracejado "Adicionar Profissional". Faixa no topo: cada profissional entra com e-mail e senha próprios.
- Formulário de edição (página própria): "Informações gerais" — ID, "Trocar foto", Nome, Sobrenome, Email, Telefone (+55), Status (Ativo / Inativo), "Comissão Padrão (%)"; "Serviços oferecidos" ("X de N serviços", "Ajustar serviços oferecidos"); "Comissão por serviço" ("Padrão 100% · N exceções", "Ajustar exceções de comissão"); "Agenda do Profissional" — "Definir agendamento personalizado", grade semanal, "Dias com horários personalizados", "Feriados e folgas", "Folgas parciais". Rodapé: "Salvar alterações" e "Excluir Profissional".
- Comissões: filtros Profissional, Serviço, período. Tabela "Cálculo de comissão": PROFISSIONAL, ATEND. (nº), FATURAMENTO BRUTO, RECEBIDO, % COMISSÃO, COMISSÃO A PAGAR, com total. Nota: "Selecione um profissional para lançar a comissão como despesa."

### RELATÓRIOS FINANCEIRO
Abas: "Balanço", "Por serviço", "Por forma de pagamento", "Conciliação", "Por classificação". Tabelas mensais (JAN–DEZ) com total anual no rodapé.
- Balanço: filtros "Por atendimento / Por pagamento" e Ano. Colunas MÊS, FATURAMENTO, SAÍDAS DE CAIXA, RESULTADO, "TOTAL ANUAL".
- Por serviço: filtros Profissional e Ano. Tabela SERVIÇO × meses; cada célula valor + nº de atendimentos; TOTAL.
- Por forma de pagamento: linhas Pix, Cartão, Dinheiro, Mercado Pago, Boleto, "TOTAL GERAL".
- Conciliação: 4 cartões — "Faturamento", "Recebido", "Em atraso", "A receber" — nota sobre recebimento em até 5 dias úteis; tabelas "Realizado até [data/hora]" (MÊS, FATURAMENTO, RECEBIDO, EM ATRASO) e "Previsto a partir de..." (MÊS, FATURAMENTO, RECEBIDO, A RECEBER), com "Total do ano".
- Por classificação: tabela CLASSIFICAÇÃO × meses (Geral, Investimento, Estoque, "TOTAL SAÍDAS"). Filtro Ano.

### HORÁRIOS DE ATENDIMENTO
Tela única, cartões empilhados.
- "Agenda Geral": grade semanal com liga/desliga por dia (Seg–Dom) e horário de cada dia; dias desligados em vermelho. Clicar num dia expande o editor em linha: "Começar" / "Terminar" (HH:MM), "Adicione outro período de trabalho para [dia]" (vários períodos por dia). Botão "Salvar horário semanal" no rodapé do cartão.
- "Agendas específicas": "PROFISSIONAIS" (selo "Personalizada" + resumo) e "SERVIÇOS" (agenda própria).
- "Dias com horários personalizados": blocos "DIAS DA AGENDA GERAL" e "DIAS DE PROFISSIONAIS [nome]" (+ "Adicionar dia").
- "Feriados e folgas": "FOLGAS DA AGENDA GERAL" por ano, chips de intervalos + X para remover (+ "Adicionar dia"); "Folgas parciais" (+ "Folga Parcial"); "FOLGAS DE PROFISSIONAIS [nome]".
- Nota: profissional/serviço pode ter agenda própria que se sobrepõe à geral.

### PÁGINA DE AGENDAMENTO
Tela única "Configurações do link": aviso para completar a página; link de agendamento com "Copiar Link" e "Gerar QR Code".

### POLÍTICA DA EMPRESA
Formulário: "Como configurar?", campo "Descrição" (regras do estúdio: sinal/entrada, remarcação, não comparecimento, acompanhantes, tolerância de atraso), checkbox "Condição — Mostrar somente quando as condições forem atendidas", dropdown "Visibilidade" (Visível para todos / Temporariamente oculto). Rodapé: "Deletar" (vermelho, esquerda) e "Salvar" (azul, direita).

### CONEXÃO WHATSAPP
Título "Conecte seu WhatsApp". Botões "Conectar" (verde), "Desconectar" (vermelho), "Status" (azul). "Mensagens para seu Cliente": chaves de envio automático — "Confirmação", "Lembrete 24 horas", "Lembrete 2 horas", "Cancelamento", "Aniversário", "Recuperação de cliente inativo" (seletor "Dias sem agendamento: 15 dias", 15–90). "Mensagens para o Profissional (você)": "Novo agendamento", "Cancelamento". Botão "Salvar configurações" no rodapé.

### LOCALIZAÇÕES
Aba única "Todos os locais". Cartão "Matriz" com aviso "Preencha o campo 'Endereço' para que a localização apareça no mapa", avatares dos profissionais, botão "Editar Local". Cartão tracejado "Adicionar Localização (+)".

### CONFIGURAÇÕES
5 abas: "Geral", "Dados Cadastrais", "Pagamentos Online", "Template de Mensagens", "Histórico de atividades".
- Geral: "Exibição de horários" ("Exibir horários para o cliente a cada", 5–120 min, com prévia); "Restrições" ("Primeiro agendamento possível": Sem limites / 1–8 horas / 1–7 dias / 1–4 semanas / 1–4 meses; "Último agendamento possível": Sem limites / 1–7 dias / 1–4 semanas / 1–4 meses; "Número máximo de agendamentos futuros por cliente": Sem limites / 1–10); "Aparência / Estilo visual" ("Esquema de cores": Azul, Preto, Azul-petróleo, Verde, Roxo, Vermelho, Laranja); "Configurações do Cliente" (cancelamento pelo cliente; portal do cliente sem senha; exibir CPF; clientes agendarem sozinhos; bloquear só novos clientes; profissional como primeira etapa). "Salvar configurações".
- Dados Cadastrais: "Dados Fiscais" (Tipo CNPJ/CPF, Razão social, CNPJ); "Contato" (Email, Telefone). "Salvar".
- Pagamentos Online: "Processadores de pagamento" (chave do Mercado Pago); "Credenciais" (Public Key e Access Token mascarados, "Como configurar?"). "Salvar configurações".
- Template de Mensagens: nota de que os modelos são "Manuais". 3 modelos recolhíveis: "Lembrete 1 dia antes", "Lembrete do dia", "Novo agendamento" (edição por lápis). Painel "Variáveis disponíveis" por Compromisso, Pagamento, Cliente, Profissional e Localização (ex.: {service_name}, {start_date}, {customer_full_name}, {agent_full_name}, {location_full_address}); clicar copia.
- Histórico de atividades: tabela com REGISTRO, DESCRIÇÃO, FEITO POR, DATA E HORA; tipos: "Novo agendamento #ID", "Agendamento Editado #ID", "Agendamento Deletado #ID", "Cadastro de novo cliente", "Atualização do perfil". 20 por página.

### OUTROS
- Recomendações: checklist de boas-vindas com barra de progresso (86%, 6 de 7), cartão "Personalize sua página de agendamento" ("Saiba mais", "Personalizar", "Dispensar"), grupos "Concluídas" e "Dispensadas".
- Indique e Ganhe: link de indicação, cupom, "Compartilhar no WhatsApp", contadores ("Indicações ativas", "Desconto na mensalidade", "Faltam para mensalidade grátis" 1/10), tabela "Meus indicados" (INDICADO / INÍCIO / FIM / DESCONTO / SITUAÇÃO), "Como funciona" em 4 passos, regras.
- Ajuda: "Central de Ajuda" com busca, "Ver todos os artigos", "Falar com o suporte", artigos por PRIMEIROS PASSOS, CADASTROS, AGENDAMENTOS, FINANCEIRO, CONFIGURAÇÕES.
- Suporte no WhatsApp: link externo. Sair: encerra a sessão.

## 3. Drawer "+ Novo agendamento" (topo)
Painel lateral direito: "Serviço Principal" (dropdown), "Serviço Adicional", "Profissional" (dropdown), "Status" (Aprovada / Aprovação pendente / Cancelada / Não comparecimento / Pendente pagamento), "Confirmação do cliente" (Confirmado / Cancelado / Pendente), "Data de início" (+ "Mostrar calendário"), "Início" e "Fim" (HH:MM), "Observações" (recolhível), "Criar recorrência" (recolhível); "Cliente" com abas "Novo / Procurar" (Nome*, Sobrenome*, Telefone* +55, "Não sei o Telefone"); "Valor": "Total R$ 0,00", "Saldo e pagamentos", "Pagamentos: Adicionar pagamento". Botão "Criar Agendamento" no rodapé.

## 4. Itens sem equivalente num admin simples
Pacotes; Estoque com baixa por serviço ("Materiais consumidos"); Anamneses com construtor + LGPD e link público; Recorrências; Comissões por profissional; Precificação; Entrada/sinal via Pix + Mercado Pago por serviço ("pagar mais tarde", "cobrar apenas de novos clientes"); Política da empresa no agendamento; WhatsApp com lembretes automáticos (24h, 2h, aniversário, recuperação) e templates com variáveis; Prontuário do cliente; Recomendações de onboarding + Indique e Ganhe; Multi-localização; "Clientes que furam a agenda" e "Clientes sumidos".

## 5. Não verificado
O conteúdo interno de "Adicionar produto" (Estoque) e "Editar Local" (Localizações) não foi aberto (telas vazias; botões existem).
