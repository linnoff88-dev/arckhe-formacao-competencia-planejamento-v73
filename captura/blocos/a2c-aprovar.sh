cd ~/formacao-competencia-planejamento-kit && git checkout -q aula2 && mkdir -p planos
cp exemplos/oficina/plano.md planos/oficina.md
python3 ferramentas/aprovar.py planos/oficina.md
cat planos/APROVADO