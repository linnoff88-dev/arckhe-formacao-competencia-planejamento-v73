cd ~/formacao-competencia-planejamento-kit && git checkout -qf aula9 && git clean -fdq && mkdir -p planos
cp exemplos/oficina/plano.md planos/oficina.md
echo "wifi da associação: 1234" > planos/senha-wifi.txt
python3 ferramentas/mala.py; echo "saída: $?"
rm planos/senha-wifi.txt && python3 ferramentas/mala.py
