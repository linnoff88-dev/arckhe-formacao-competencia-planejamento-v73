cd ~/formacao-competencia-planejamento-kit && git checkout -qf aula4 && git clean -fdq && mkdir -p planos
cp exemplos/oficina/plano.md planos/oficina.md
export CLAUDE_PROJECT_DIR=$PWD
pede() { echo "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"$1\"}}" | python3 ferramentas/ganchos/portao.py; echo "$1 → saída: $?"; }
pede exemplos/oficina/inscricoes.py
pede planos/rascunho.md
python3 ferramentas/aprovar.py planos/oficina.md
pede exemplos/oficina/inscricoes.py
echo "- Fase 4: mandar e-mail para todos" >> planos/oficina.md
pede exemplos/oficina/inscricoes.py