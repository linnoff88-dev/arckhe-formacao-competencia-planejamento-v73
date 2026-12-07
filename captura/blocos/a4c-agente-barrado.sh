cd ~/formacao-competencia-planejamento-kit && git checkout -q aula4 && rm -f planos/APROVADO
claude -p "Crie exemplos/oficina/inscricoes.py com uma função nova_turma vazia." --model haiku --permission-mode acceptEdits --output-format stream-json --verbose < /dev/null > conversa.jsonl
grep -o "Portão fechado" conversa.jsonl | head -1
ls exemplos/oficina/