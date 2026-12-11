#!/usr/bin/env bash
# em-ordem.sh — prova que as aulas rodam em ORDEM numa bancada só, como o aluno faz (sem clonar de novo entre blocos).
#
#   KIT_LOCAL=$HOME/projetos/formacao-competencia-planejamento-kit bash captura/em-ordem.sh
#
# Roda a1a → a9b na mesma ~/formacao-competencia-planejamento-kit, guardando o que sobra de uma aula para a outra.
# Blocos sem modelo: a saída tem de ser igual à captura (datas trocadas por DATA). Blocos com modelo (a2a, a4c, a6a, a7b):
# confere a parte estrutural. Gasta a assinatura (1 sonnet + 3 haiku). Grava tudo em captura/em-ordem.txt.
set -uo pipefail
C=$(cd "$(dirname "$0")" && pwd)
REPO=https://github.com/linnoff88-dev/formacao-competencia-planejamento-kit
git_env=(); [ -n "${KIT_LOCAL:-}" ] && git_env=(GIT_CONFIG_COUNT=1 "GIT_CONFIG_KEY_0=url.$KIT_LOCAL.insteadOf" "GIT_CONFIG_VALUE_0=$REPO")
T=$HOME/formacao-competencia-planejamento-kit; rm -rf "$T"
SAIDA=$C/em-ordem.txt; : > "$SAIDA"
norm() { sed -E 's/[0-9]{4}-[0-9]{2}-[0-9]{2}[-T ][0-9:]{4,8}[0-9Z:+.-]*/DATA/g; s/sha256: [0-9a-f]+/sha256: X/'; }
falhas=0
declare -A ESTRUTURA=([a2a-plano]="^OK:" [a4c-agente-barrado]="^Portão fechado$" [a6a-executar]="^OK: 6 testes$" [a7b-resolver]="^Pendentes: 0")
# ordem das aulas (dentro da aula, a ordem em que os blocos aparecem na página)
ORDEM="a1a-baixar a1b-medir a2a-plano a2b-furado a2c-aprovar a3a-html a4a-portao a4c-agente-barrado a4b-arquivar a5a-checar-wargame a5c-wargame-real a5b-versionar a6a-executar a7a-comentar a7b-resolver a8a-handoff a8b-portatil a8c-testes a9a-mala a9b-segunda-maquina"
for b in $ORDEM; do
  [ "$b" = a5c-wargame-real ] && { echo "$b: interativo, pulado" | tee -a "$SAIDA"; continue; }
  out=$( ( cd /tmp && env "${git_env[@]}" timeout "${CAPTURA_TIMEOUT:-600}" bash "$C/blocos/$b.sh" ) 2>&1 | sed "s#$HOME#~#g")
  { echo "=== $b"; echo "$out"; } >> "$SAIDA"
  if [ -n "${ESTRUTURA[$b]:-}" ]; then
    if echo "$out" | grep -qE "${ESTRUTURA[$b]}"; then r="estrutura ok"; else r="FALHOU (sem ${ESTRUTURA[$b]})"; falhas=$((falhas+1)); fi
  elif diff -q <(echo "$out" | norm) <(norm < "$C/saidas/$b.txt") >/dev/null; then r="igual à captura"
  else r="DIFERENTE da captura"; falhas=$((falhas+1)); diff <(echo "$out" | norm) <(norm < "$C/saidas/$b.txt") | head -6 >> "$SAIDA"; fi
  echo "$b: $r" | tee -a "$SAIDA"
done
rm -rf "$T"
echo "em ordem: $falhas falha(s)" | tee -a "$SAIDA"
[ $falhas -eq 0 ]
