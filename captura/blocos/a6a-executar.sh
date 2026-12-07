cd ~/formacao-competencia-planejamento-kit && git checkout -qf aula6 && git clean -fdq && mkdir -p planos
cp exemplos/oficina/plano.md planos/oficina.md
python3 ferramentas/aprovar.py planos/oficina.md
claude -p "$(cat prompts/executar.md)" --model haiku --effort low --permission-mode acceptEdits --allowedTools "Bash(cd:*)" "Bash(python3 testes_inscricoes.py)" < /dev/null > /dev/null
ls planos/ exemplos/oficina/
cd exemplos/oficina && python3 testes_inscricoes.py