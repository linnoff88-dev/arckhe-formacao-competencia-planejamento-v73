#!/usr/bin/env bash
# capturar.sh — roda cada bloco de captura/blocos/*.sh numa bancada nova e grava a saída em captura/saidas/<bloco>.txt.
#
#   bash captura/capturar.sh               # todos os blocos que têm captura
#   bash captura/capturar.sh a4a-portao    # só os citados
#
# Bancada = um ~/formacao-competencia-planejamento-kit novo a cada bloco (clonado de novo; o a1a é o próprio clone), apagado no fim.
# O HOME fica o real: os blocos com modelo usam o login da assinatura do Claude Code.
# KIT_LOCAL=<pasta> faz o `git clone https://github.com/linnoff88-dev/formacao-competencia-planejamento-kit` vir dessa pasta
# (o kit ainda não foi publicado); sem ela, clona do GitHub.
# Blocos com modelo (a2a, a4c, a6a, a7b) gastam a assinatura: a saída deles muda de uma vez para outra no texto,
# e o "pronto quando" da aula só confere a parte estrutural (OK:, contagem, código de saída).
set -uo pipefail
C=$(cd "$(dirname "$0")" && pwd)
REPO=https://github.com/linnoff88-dev/formacao-competencia-planejamento-kit
SEM_CAPTURA="a5c-wargame-real"          # modelo forte com esforço alto: o aluno roda; aqui só o bloco
alvos=("$@"); [ ${#alvos[@]} -eq 0 ] && alvos=($(cd "$C/blocos" && ls *.sh | sed 's/\.sh$//'))
git_env=(); [ -n "${KIT_LOCAL:-}" ] && git_env=(GIT_CONFIG_COUNT=1 "GIT_CONFIG_KEY_0=url.$KIT_LOCAL.insteadOf" "GIT_CONFIG_VALUE_0=$REPO")
for b in "${alvos[@]}"; do
  case " $SEM_CAPTURA " in *" $b "*) echo "$b: sem captura (declarado)"; continue;; esac
  T=$HOME/formacao-competencia-planejamento-kit; rm -rf "$T"
  [ "$b" = a1a-baixar ] || env "${git_env[@]}" git clone -q "$REPO" "$T"
  ( cd /tmp && env "${git_env[@]}" timeout "${CAPTURA_TIMEOUT:-600}" bash "$C/blocos/$b.sh" ) 2>&1 \
    | sed "s#$HOME#~#g" > "$C/saidas/$b.txt"
  echo "$b: $(wc -l < "$C/saidas/$b.txt") linhas"
  rm -rf "$T"
done
