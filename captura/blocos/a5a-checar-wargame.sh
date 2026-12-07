cd ~/formacao-competencia-planejamento-kit && git checkout -qf aula5 && git clean -fdq
python3 ferramentas/checar_wargame.py exemplos/war-games/oficina-janeiro/wargame.md
python3 ferramentas/checar_wargame.py exemplos/war-games/ceu-azul/wargame.md; echo "saída: $?"