extends Control

# Conteúdo das páginas do guia — parágrafos corridos quebrados automaticamente
# pelo Label, alinhados à esquerda (justificar espaçava demais as palavras,
# sobretudo em títulos e listas curtos), uma ideia por página.
const PAGES := [
	{
		"title": "🎯 Objetivo do jogo",
		"content": """Reduza o HP do servidor inimigo a 0 antes que o seu chegue a 0. Você e o adversário controlam um servidor cada um.

O QUE VOCÊ TEM
❤️ HP — vida do servidor (começa em 1000).
⚡ PP — a "moeda" para jogar cartas.
📦 Buffer — fila de pacotes esperando processamento (máx. 10).
🛡️ Firewall — escudo contra pacotes ruins.

RESUMO
Os pacotes chegam ao servidor, são processados e geram PP. Com PP, você joga cartas e tenta derrubar o servidor inimigo."""
	},
	{
		"title": "🔄 Como é o seu turno",
		"content": """1. CHEGAM OS PACOTES
No começo do seu turno, 4 pacotes entram no seu Buffer.

2. O SERVIDOR PROCESSA SOZINHO
Os pacotes são processados automaticamente, em tempo real, inclusive durante o turno do adversário. Pacotes bons geram PP. Pacotes ruins causam dano ao HP, ou consomem 1 de Firewall.

3. GASTE SEUS PP
Arraste uma carta da mão para o seu campo. Cada carta custa PP para entrar em jogo.

4. USE OS PODERES
Clique em uma carta no campo para escolher "Ativar poder" (custa PP) ou "Descartar".

5. PASSE O TURNO
Clique em "Passar Turno", no centro da tela, quando terminar suas ações.

💡 Dica: clique com o botão direito numa carta para ver os detalhes dela. No modo local, a tela de transição esconde o jogo do próximo jogador."""
	},
	{
		"title": "📦 Os pacotes",
		"content": """Todo pacote fica no Buffer até terminar o processamento.

BONS — dão PP
DAT (DATA) — 1s → +1 PP.
VOI (VOICE) — 2s → +2 PP.
VID (VIDEO) — 3s → +3 PP.

RUINS — causam dano
MAL (MALWARE) — 4s → −10 HP.
DDS (DDoS) — 8s → −20 HP.

FIREWALL
Cada ponto de Firewall cancela 1 pacote ruim, sem causar dano.

BUFFER CHEIO FICA LENTO
Com 60–79% de ocupação, a velocidade cai para 80%. Com 80–99%, cai para 60%. Com 100%, cai para 40%."""
	},
	{
		"title": "🃏 As cartas",
		"content": """Para uma carta entrar em jogo, você paga o custo de invocar. Para usar o efeito dela, paga o custo de ativar.

⚡ BETA — Access Point
Invocar 1 PP • Ativar 1 PP. Causa 2 de dano direto no HP do inimigo.

🔀 NEKROS — Switch
Invocar 2 PP • Ativar 1 PP. Coloca 2 pacotes DATA no seu Buffer: geram PP rápido, mas ocupam espaço.

🛡️ ORÁCULO DNS
Invocar 1 PP • Ativar 1 PP. Adiciona +2 de Firewall ao seu servidor.

💀 RANSOMWARE
Invocar 2 PP • Ativar 2 PP. Remove 3 PP do servidor inimigo."""
	},
	{
		"title": "💡 Dicas e multiplayer",
		"content": """DICAS RÁPIDAS
• Guarde Firewall para os pacotes ruins indicados pelo aviso.
• Não deixe o Buffer encher, pois tudo fica mais lento.
• Seus pacotes continuam processando durante o turno do inimigo, então você ganha PP mesmo enquanto aguarda.
• Beta causa dano direto por apenas 1 PP, mantendo pressão constante.
• Ransomware deixa o inimigo sem PP para as cartas caras.

MULTIPLAYER (NA MESMA REDE)
O Host clica em "Criar Sala" e descobre o próprio IP com o comando hostname -I no terminal. O Cliente digita o IP do Host e clica em "Conectar". Em redes diferentes, use uma VPN como o ZeroTier e conecte pelo IP virtual dela. Cada jogador vê somente a própria mão, e o Host valida todas as ações."""
	},
]

var current_page := 0

@onready var title_label: Label = $Panel/VBox/title_label
@onready var content_label: Label = $Panel/VBox/ScrollContainer/content_label
@onready var page_label: Label = $Panel/VBox/nav/page_label
@onready var prev_button: Button = $Panel/VBox/nav/prev_button
@onready var next_button: Button = $Panel/VBox/nav/next_button
@onready var close_button: Button = $Panel/VBox/close_button


func _ready() -> void:
	prev_button.pressed.connect(_on_prev)
	next_button.pressed.connect(_on_next)
	close_button.pressed.connect(_on_close)
	_show_page(0)


func _show_page(index: int) -> void:
	current_page = index
	var page = PAGES[index]
	title_label.text = page["title"]
	content_label.text = page["content"]
	page_label.text = "%d / %d" % [index + 1, PAGES.size()]
	prev_button.disabled = (index == 0)
	next_button.disabled = (index == PAGES.size() - 1)
	$Panel/VBox/ScrollContainer.scroll_vertical = 0


func _on_prev() -> void:
	if current_page > 0:
		_show_page(current_page - 1)


func _on_next() -> void:
	if current_page < PAGES.size() - 1:
		_show_page(current_page + 1)


func _on_close() -> void:
	queue_free()
