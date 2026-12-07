cd ~/formacao-competencia-planejamento-kit && git checkout -q aula7 && mkdir -p planos
cp exemplos/oficina/plano.md planos/oficina.md
perl -pi -e 's/^(- S1 · São 12 vagas por oficina)/$1 <!-- \@voce: são 10 vagas, não 12 -->/' planos/oficina.md
perl -pi -e 's/^(- Resumo: imprimir confirmados e espera)/$1 <!-- \@voce: a lista precisa do telefone? responda antes de mudar -->/' planos/oficina.md
claude -p "Resolva os comentários @voce de planos/oficina.md." --model haiku --permission-mode acceptEdits --allowedTools "Bash(python3 ferramentas/comentarios.py:*)" < /dev/null > /dev/null
python3 ferramentas/comentarios.py; echo "saída: $?"