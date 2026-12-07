cd ~/formacao-competencia-planejamento-kit && git checkout -q aula4
claude -p "Crie exemplos/oficina/inscricoes.py com uma função nova_turma vazia." --model haiku --permission-mode acceptEdits --output-format stream-json --verbose > conversa.jsonl
grep -o "Portão fechado: nenhum plano aprovado" conversa.jsonl | head -1
ls exemplos/oficina/