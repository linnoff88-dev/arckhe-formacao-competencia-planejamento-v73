cd ~/formacao-competencia-planejamento-kit && git checkout -qf aula7 && git clean -fdq && mkdir -p planos
cp exemplos/oficina/plano.md planos/oficina.md
perl -pi -e 's/^(- S1 · São 12 vagas por oficina)/$1 <!-- \@voce: são 10 vagas, não 12 -->/' planos/oficina.md
perl -pi -e 's/^(- Resumo: imprimir confirmados e espera)/$1 <!-- \@voce: a lista precisa do telefone? responda antes de mudar -->/' planos/oficina.md
python3 ferramentas/comentarios.py; echo "saída: $?"