cd ~/formacao-competencia-planejamento-kit && git checkout -qf aula2 && git clean -fdq
claude -p "/plano inscrições da oficina de sábado (projeto em exemplos/oficina)" --model sonnet --permission-mode acceptEdits --allowedTools "Bash(python3 ferramentas/checar_plano.py:*)" < /dev/null > /dev/null
ls planos/
python3 ferramentas/checar_plano.py planos/*.md