cd ~/formacao-competencia-planejamento-kit && git checkout -q aula9 && git switch -qC minha-maquina && mkdir -p planos
[ -f planos/oficina.md ] || cp exemplos/oficina/plano.md planos/oficina.md
python3 ferramentas/handoff.py novo oficina fase 2 > /dev/null
python3 ferramentas/mala.py > /dev/null && echo "mala: ok"
git add planos handoffs .claude AGENTS.md CLAUDE.md && git status --short
git commit -qm "plano e handoff da oficina" && echo "commit: plano e handoff da oficina"
PONTE=$(mktemp -d)/ponte.git && git init -q --bare "$PONTE" && git push -q "$PONTE" HEAD:main && echo "push: ok"
B=$(mktemp -d)/maquina-b && git clone -q -b main "$PONTE" "$B" && cd "$B" && echo "na máquina B:"
ls planos handoffs .claude/skills
python3 ferramentas/checar_plano.py planos/oficina.md
