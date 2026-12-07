cd ~/formacao-competencia-planejamento-kit && git checkout -q aula4 && mkdir -p planos
cp exemplos/oficina/plano.md planos/oficina.md
export CLAUDE_PROJECT_DIR=$PWD
echo '{"tool_name":"Write","tool_input":{"file_path":"planos/oficina.md"}}' | python3 ferramentas/ganchos/arquivar.py
echo '{"tool_name":"Write","tool_input":{"file_path":"exemplos/oficina/README.md"}}' | python3 ferramentas/ganchos/arquivar.py
ls planos/arquivo/