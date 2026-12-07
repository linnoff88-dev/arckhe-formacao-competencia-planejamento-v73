cd ~/formacao-competencia-planejamento-kit && git checkout -qf aula3 && git clean -fdq && mkdir -p planos
cp exemplos/oficina/plano.md planos/oficina.md
python3 ferramentas/plano_html.py planos/oficina.md