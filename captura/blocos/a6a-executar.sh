cd ~/formacao-competencia-planejamento-kit && git checkout -q aula6 && mkdir -p planos
cp exemplos/oficina/plano.md planos/oficina.md
python3 ferramentas/aprovar.py planos/oficina.md
claude -p "$(cat prompts/executar.md)" --model haiku --effort low --permission-mode acceptEdits --allowedTools "Bash(python3:*)" "Bash(cd:*)" > /dev/null
ls planos/ exemplos/oficina/
cd exemplos/oficina && python3 testes_inscricoes.py