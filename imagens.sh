#!/usr/bin/env bash
# Gera as imagens do curso pelo Codex image_gen (assinatura), uma por vez.
# Uso: bash imagens.sh [nome ...]   (sem argumento = todas que ainda não existem)
# Capa no padrão V15 (DESIGN.md, capa do Terminal como referência); fotos no padrão V18 (publicidade de impacto).
# Sem fallback em ~/.codex/generated_images: só vale o arquivo salvo na pasta desta imagem (cursos em paralelo).
set -u
export PATH="$HOME/.npm-global/bin:$PATH"
CURSO=$(cd "$(dirname "$0")" && pwd)
TMP=${IMG_TMP:-/tmp/claude-1000/-home-nmaldaner-projetos-wifi/edc8eb29-043a-4ae9-998e-c2d32c3a9e5d/scratchpad/formacao-competencia-planejamento-v73-img}
REF=~/projetos/do-chat-ao-agente-terminal-v72/assets/img/capa.jpg
mkdir -p "$TMP" "$CURSO/assets/img/hero"
BASE="Fotografia publicitária de tecnologia, nítida, luz de estúdio limpa e forte: luz principal definida e contraluz branca recortando o herói; pretos profundos, brancos limpos, fundo grafite simples. Um herói grande e claro no centro (60% centrais), em plano médio, num momento de ação. Pessoas brasileiras de 35 a 55 anos, de frente, expressão de conquista, mãos naturais. SEM nenhum texto, letra, logotipo ou número; telas e papéis sem texto legível (desfocados ou abstratos). Proibido: tom âmbar/laranja/sépia em tudo, luz de abajur, mesa de madeira à noite, granulado, engrenagem, circuito, holograma, cérebro, robô."
declare -A P
P[capa]="Capa de curso no MESMO estilo da imagem anexada (siga a composição, a luz e a tipografia dela): foto calma e escura, luz neutra; à direita, poucos objetos sobre uma superfície escura: um bloco de folhas com um plano desenhado à mão (só caixas e setas, sem palavras), um lápis e um marcador amarelo; espaço vazio à esquerda. No terço esquerdo, desenhado dentro da arte: uma linha pequena em caixa alta cinza 'CURSO 3 DE 15 · 8 AULAS'; o título em serifa branca, grande, em duas linhas: 'Planejar antes' e 'de construir'; abaixo, uma linha de apoio em sem serifa cinza clara: 'Plano, portão, war game e handoff'; embaixo, 'INEMA.CLUB' em branco com o ponto em amarelo. Sem letra grande amarela, sem brilho, sem neon. Exatamente esses textos, sem erro de grafia; nenhum outro texto."
P[inicio]="Mulher de 45 anos, de frente, diante de uma parede de vidro onde há fichas coloridas presas formando um fluxo com setas (sem texto legível), segurando um marcador amarelo, sorriso confiante. Cor do tema: ciano."
P[minerar-padroes]="Homem de 50 anos, de frente, segurando entre os dedos três peças de montar coloridas que escolheu de um monte grande de peças espalhadas sobre a bancada escura à frente dele; olhar satisfeito. Cor do tema: verde-água."
P[seu-plano]="Mulher de 38 anos, de frente, segurando em leque um punhado de cartões em branco, um deles amarelo em destaque; ao lado, um notebook aberto com a tela desfocada. Cor do tema: ciano."
P[plano-em-html]="Homem de 42 anos, de frente, apontando para um monitor grande ao lado dele cuja tela mostra abas coloridas e blocos de layout desfocados, sem texto legível. Cor do tema: azul elétrico."
P[portao-e-arquivo]="Mulher de 50 anos, de frente, com a mão erguida num gesto de pare, ao lado de uma cancela de acesso baixada com faixa amarela, num corredor moderno de escritório; segura uma pasta de arquivo debaixo do outro braço. Cor do tema: azul elétrico."
P[wargame]="Homem de 45 anos e mulher de 40 anos, de frente, inclinados sobre uma maquete de terreno em relevo com caminhos marcados por fitas e alguns marcadores pequenos; um marcador amarelo em destaque; expressão concentrada e confiante. Cor do tema: branco frio."
P[executor-a-frio]="Homem de 36 anos, de frente, recebendo de outra mão (só a mão aparece) uma pasta azul fechada, num escritório claro e moderno; ele sorri, pronto para começar. Cor do tema: verde."
P[feedback-no-trecho]="Mulher de 48 anos, de frente, segurando uma folha impressa com trechos marcados e pequenos papéis adesivos amarelos colados nas margens (sem texto legível), caneta na outra mão. Cor do tema: rosa-coral."
P[handoff-portatil]="Duas pessoas de frente, homem de 52 e mulher de 37, numa passagem de turno: ele entrega a ela um caderno de capa amarela; os dois sorriem; fundo de escritório escuro e limpo. Cor do tema: branco frio."
ordem=(capa inicio minerar-padroes seu-plano plano-em-html portao-e-arquivo wargame executor-a-frio feedback-no-trecho handoff-portatil)
[ $# -gt 0 ] && ordem=("$@")
for n in "${ordem[@]}"; do
  if [ "$n" = capa ]; then dest="$CURSO/assets/img/capa.jpg"; W=1400; H=788; anexo=(-i "$REF")
  elif [ "$n" = inicio ]; then dest="$CURSO/assets/img/hero/inicio.jpg"; W=1536; H=1024; anexo=()
  else dest="$CURSO/assets/img/hero/$n.jpg"; W=1536; H=1024; anexo=(); fi
  [ -s "$dest" ] && [ $# -eq 0 ] && { echo "pula $n"; continue; }
  d="$TMP/$n"; rm -rf "$d"; mkdir -p "$d"
  for t in 1 2 3; do
    (cd "$d" && printf '%s\n' "Use a ferramenta image_gen para gerar UMA imagem em formato paisagem: ${P[$n]} ${BASE} Salve o arquivo final como arte.png nesta pasta e responda só OK." \
      | timeout 900 codex exec --skip-git-repo-check --dangerously-bypass-approvals-and-sandbox "${anexo[@]}" -o resposta.txt - >log-$t.txt 2>&1)
    f=$(ls -t "$d"/*.png 2>/dev/null | head -1)
    if [ -n "$f" ]; then
      python3 - "$f" "$dest" "$W" "$H" <<'EOF'
import sys
from PIL import Image
src, dst, W, H = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
im = Image.open(src).convert("RGB")
r = max(W / im.width, H / im.height)
im = im.resize((round(im.width * r), round(im.height * r)), Image.LANCZOS)
l, t = (im.width - W) // 2, (im.height - H) // 2
im.crop((l, t, l + W, t + H)).save(dst, quality=88)
EOF
      echo "OK $n (tentativa $t)"; break
    fi
    echo "falhou $n tentativa $t: $(tail -2 "$d/log-$t.txt" | tr '\n' ' ')"
  done
done
echo "FIM imagens"
