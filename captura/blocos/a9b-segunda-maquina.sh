cd ~/formacao-competencia-planejamento-kit && git checkout -q aula9 && git switch -qC minha-maquina && mkdir -p planos
[ -f planos/oficina.md ] || cp exemplos/oficina/plano.md planos/oficina.md
git add planos .claude AGENTS.md CLAUDE.md && git commit -qm "plano da oficina" && echo "commit: plano da oficina"
PONTE=$(mktemp -d)/ponte.git && git init -q --bare "$PONTE" && git push -q "$PONTE" HEAD:main && echo "push: ok"
B=$(mktemp -d)/maquina-b && git clone -q -b main "$PONTE" "$B" && cd "$B" && echo "na máquina B:"
ls planos .claude/skills
python3 ferramentas/checar_plano.py planos/oficina.md
