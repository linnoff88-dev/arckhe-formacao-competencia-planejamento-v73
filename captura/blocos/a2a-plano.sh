cd ~/formacao-competencia-planejamento-kit && git checkout -q aula2
claude -p "/plano inscrições da oficina de sábado (projeto em exemplos/oficina)" --model sonnet --permission-mode acceptEdits --allowedTools "Bash(python3 ferramentas/checar_plano.py:*)" > /dev/null
ls planos/
python3 ferramentas/checar_plano.py planos/*.md