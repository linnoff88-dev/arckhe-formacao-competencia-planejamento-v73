#!/usr/bin/env bash
# Gera as imagens do curso pelo Codex image_gen (assinatura), uma por vez.
# Uso: bash imagens.sh [nome ...]   (sem argumento = todas que ainda não existem)
# Capa no padrão V15 (DESIGN.md, capa do Terminal como referência); fotos no padrão V18 (publicidade de impacto).
# Sem fallback em ~/.codex/generated_images: só vale o arquivo salvo na pasta desta imagem (cursos em paralelo).
set -u
export PATH="$HOME/.npm-global/bin:$PATH"
CURSO=$(cd "$(dirname "$0")" && pwd)
TMP=${IMG_TMP:-${TMPDIR:-/tmp}/formacao-competencia-planejamento-v73-img}
REF=~/projetos/do-chat-ao-agente-terminal-v72/assets/img/capa.jpg
mkdir -p "$TMP" "$CURSO/assets/img/hero"
BASE="Fotografia publicitária de tecnologia, nítida, luz de estúdio limpa e forte: luz principal definida e contraluz branca recortando o herói; pretos profundos, brancos limpos, fundo grafite simples. Um herói grande e claro no centro (60% centrais), em plano médio, num momento de ação. Pessoas brasileiras de 35 a 55 anos, de frente, expressão de conquista, mãos naturais. SEM nenhum texto, letra, logotipo ou número; telas e papéis sem texto legível (desfocados ou abstratos). Proibido: tom âmbar/laranja/sépia em tudo, luz de abajur, mesa de madeira à noite, granulado, engrenagem, circuito, holograma, cérebro, robô."
declare -A P
P[capa]="Capa de curso no MESMO estilo da imagem anexada (siga a composição, a luz e a tipografia dela): foto calma e escura, luz neutra; à direita, sobre uma superfície escura, o problema e a solução lado a lado: uma maquete pequena de casa feita de blocos de madeira, construída torta e meio desmoronada; à frente dela, uma cancela pequena com faixa amarela, baixada; ao lado, um bloco de folhas com um plano desenhado à mão (só caixas e setas, sem palavras) e um lápis. Espaço vazio à esquerda. No terço esquerdo, desenhado dentro da arte: uma linha pequena em caixa alta cinza 'CURSO 3 DE 15 · 9 AULAS'; o título em serifa branca, grande, em duas linhas: 'Planejar antes' e 'de construir'; abaixo, uma linha de apoio em sem serifa cinza clara: 'Plano, portão, war game e handoff'; embaixo, 'INEMA.CLUB' em branco com o ponto em amarelo. Sem letra grande amarela, sem brilho, sem neon. Exatamente esses textos, sem erro de grafia; nenhum outro texto."
P[inicio]="Mulher de 45 anos, de frente, segurando uma prancheta com um plano desenhado à mão (só caixas e setas, sem palavras); diante dela, na bancada escura, uma casinha de blocos de madeira construída torta e meio desmoronada, e na frente da casinha uma pequena cancela com faixa amarela, baixada. Expressão de quem resolveu o problema. Cor do tema: ciano."
P[minerar-padroes]="Homem de 50 anos, de frente, segurando entre os dedos três peças de montar coloridas que escolheu de um monte grande de peças espalhadas sobre a bancada escura à frente dele; olhar satisfeito. Cor do tema: verde-água."
P[seu-plano]="Homem de 40 anos, de frente, segurando em leque três cartões grandes, cada um com um ponto de interrogação desenhado à mão (nenhuma outra marca); na bancada à frente, uma pasta fechada com um cadeado pequeno em cima. Ele parece pronto para perguntar antes de começar. Cor do tema: ciano."
P[plano-em-html]="Mulher de 44 anos, de frente, segurando com as duas mãos uma folha grande de checklist impressa (linhas com caixinhas, sem texto legível); quase todas as caixinhas estão marcadas, mas uma linha do meio está vazia e ela aponta para essa linha com o dedo, sério e decidido: achou o que falta antes de começar. Ao fundo, desfocada, uma obra parada com tijolos empilhados. Nada de paleta de cores, nada de lupa. Cor do tema: azul elétrico."
P[portao-e-arquivo]="Mulher de 50 anos, de frente, com a mão erguida num gesto de pare, ao lado de uma cancela de acesso baixada com faixa amarela, num corredor moderno de escritório; segura uma pasta de arquivo debaixo do outro braço. Cor do tema: azul elétrico."
P[wargame]="Homem de 45 anos e mulher de 40 anos, de frente, inclinados sobre uma maquete de terreno em relevo com caminhos marcados por fitas e alguns marcadores pequenos; um marcador amarelo em destaque; expressão concentrada e confiante. Cor do tema: branco frio."
P[executor-a-frio]="Homem de 36 anos, de frente, chegando a uma mesa vazia e limpa (começo do zero): diante dele só uma folha única de checklist com quadradinhos (sem texto legível) e um notebook cuja tela mostra um grande sinal de visto verde, sem texto; ele marca um quadradinho com um marcador amarelo, concentrado e tranquilo. Atrás dele, desfocada, uma parede cheia de anotações e papéis bagunçados de quem planejou, que ele não está olhando. Cor do tema: verde."
P[feedback-no-trecho]="Mulher de 48 anos, de frente, segurando uma folha impressa com trechos marcados e pequenos papéis adesivos amarelos colados nas margens (sem texto legível), caneta na outra mão. Cor do tema: rosa-coral."
P[outra-maquina]="Mulher de 42 anos, de frente, fechando o zíper de uma pequena mala de viagem rígida sobre a mesa, com um cadeado pequeno em destaque; à esquerda da mala um notebook aberto, à direita um computador de mesa com monitor ligado (telas desfocadas, sem texto); expressão de quem leva o trabalho com segurança. Cor do tema: violeta."
P[handoff-portatil]="Passagem de turno: mulher de 40 anos, de casaco e bolsa no ombro, indo embora, de frente, entrega um caderno amarelo aberto (páginas com setas e caixinhas, sem texto legível) a um colega de 50 anos que acaba de chegar e está sentado, com uma caneca na mão; ao fundo, uma janela com céu azul-escuro de fim de dia. Cor do tema: branco frio."
ordem=(capa inicio minerar-padroes seu-plano plano-em-html portao-e-arquivo wargame executor-a-frio feedback-no-trecho handoff-portatil outra-maquina)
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
