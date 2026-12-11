# Planejar antes de construir (curso ARCKHÉ AI, formato v7.3)

![ARCKHÉ AI](capa/capa.png)


Formação Competência com Agentes · curso 3 de 15. Curso aberto e gratuito do ARCKHÉ AI para quem já usa o
Claude Code e quer planejar trabalho maior sem o agente se perder: skill `/plano`, plano em página, portão
que barra código antes do OK, arquivo de versões, war game, executor a frio, feedback no trecho e handoff/prime e o projeto levado para outra máquina.

- Kit (repo próprio, uma tag por aula): `~/projetos/formacao-competencia-planejamento-kit` (destino: `linnoff88-dev/formacao-competencia-planejamento-kit`)
- Plano do curso, conferências datadas e o que foi corrigido: [PLANO.md](PLANO.md)
- **Status: nada publicado** (sem remote). O Nei revisa abrindo o `index.html` por HTTP local.

## O processo, do início ao fim

1. 🧠 Planejar as aulas e o mapa das peças com a análise da fonte (PLANO.md, com a tabela e as conferências datadas).
2. 🧠 Montar o kit em `~/projetos/formacao-competencia-planejamento-kit` e rodar `python3 testes/rodar.py` (19 testes, sem modelo).
3. ⚙️ Refazer a história do kit com uma tag por aula (`aula1`…`aula9`) sempre que um arquivo do kit mudar.
4. 🧠 Escrever cada bloco que o aluno cola em `captura/blocos/<aula><letra>-<nome>.sh`.
5. ⚙️ Capturar as saídas reais (e provar que as aulas rodam em ordem: `KIT_LOCAL=… bash captura/em-ordem.sh`): `KIT_LOCAL=$HOME/projetos/formacao-competencia-planejamento-kit bash captura/capturar.sh` (sem `KIT_LOCAL`, clona do GitHub). Os blocos a2a, a4c, a6a e a7b chamam o Claude pela assinatura (🤖 `claude -p`).
6. 🧠 Escrever as aulas em `conteudo/pt/aulas/*.json` com os marcadores `@@bloco:x@@`, `@@saida:x@@`, `@@arquivo:aulaN:caminho@@` (cópia com marcadores guardada fora do repo antes do passo 7).
7. ⚙️ Resolver e conferir: `python3 ~/.claude/skills/formato-curso-v73/scripts/resolver-kit.py .` e `… --conferir`.
8. ⚙️ Imagens pelo Codex image_gen (assinatura): `bash imagens.sh`.
9. ⚙️ Gerar e validar: `python3 gerar.py && python3 validar.py --links`.
10. ⚙️ Conferir as telas: `node ~/.claude/skills/formato-curso-v73/scripts/conferir-tela.cjs .` (1366 e 390 px, capturas em `.telas/`).
11. 🤖 Revisor independente (Agent novo), nota em `~/projetos/wifi/scripts/revisor-nota.py`.
12. 🧠 Publicar só depois da revisão do Nei: commit + push, Pages, portal.

## Mais no ARCKHÉ AI

- [Ficha deste curso](https://linnoff88-dev.github.io/arckhe-formacao-competencia-planejamento-v73/cursos/397-formacao-competencia-com-agentes-3-planejar-antes-de-construir-v7-3/)
- [Guia: como aprender inteligência artificial](https://linnoff88-dev.github.io/arckhe-formacao-competencia-planejamento-v73/aprender-inteligencia-artificial/)
- [Todos os cursos](https://linnoff88-dev.github.io/arckhe-formacao-competencia-planejamento-v73/cursos/)