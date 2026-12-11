# PLANO — Planejar antes de construir (Formação Competência com Agentes · curso 3 de 15)

- Público: quem já usa o Claude Code e quer planejar trabalho maior sem se perder.
- Promessa: sair com um jeito próprio de planejar (skill `/plano`), um portão que impede código antes do seu OK,
  um war game para trabalho arriscado, um executor barato que segue o plano a frio, feedback no trecho e
  passagem de turno entre sessões, ferramentas e máquinas.
- Formato: ARCKHÉ AI Learning v7.3. Curso em `~/projetos/formacao-competencia-planejamento-v73`, kit em
  `~/projetos/formacao-competencia-planejamento-kit` (tags `aula1`…`aula9`). Nada publicado.
- Caso condutor (nosso): inscrições de uma oficina gratuita de bicicleta de uma associação de bairro (12 vagas,
  lista de espera). Os exemplos da fonte (chatbot de site, site de agência, painel de cliente) não entram.

## Aulas

| # | aula (slug) | objetivo | diagrama (fluxo) | prática ("pronto quando") | aula-fonte | atualizado em |
|---|---|---|---|---|---|---|
| 1 | minerar-padroes | medir quanto um setup pesa no contexto e tirar de um framework só os padrões que valem | framework → medir → minerar (3 subagentes) → nativo? → 1 peça pequena | `medir.py` no seu projeto + `padroes.md` com 3 padrões, cada um com "já existe nativo?" | 017 | 07/12/2026: BMAD, GSD (arquivado → GSD Core), Superpowers; `/context`; rules com `paths:` |
| 2 | seu-plano | rodar `/plano` e receber um plano com suposições com evidência, decisões travadas e fases com "pronto quando" | pedido → lê o código → detalhe? → pergunta (≤ 4) → suposições → decisões → plano → portão | `/plano` de uma tarefa sua → `checar_plano.py` diz `OK:` | 018 | 07/12/2026: skills (`SKILL.md`, `$ARGUMENTS`, hot reload desde 2.1.0), AskUserQuestion, plan mode |
| 3 | plano-em-html | transformar o plano numa página com abas e revisar consequências de 1ª, 2ª e 3ª ordem | .md → html (6 abas) → você lê → "e X?" → plano de novo | `plano_html.py` → página com 6 abas; 1 consequência de 3ª ordem nova no seu plano | 020 | 07/12/2026: artigo "Using Claude Code: The unreasonable effectiveness of HTML" (claude.com, 20/05/2026) |
| 4 | portao-e-arquivo | ligar dois ganchos: nada de código antes do OK, e cópia datada de cada versão do plano | Write/Edit → em planos/? → aprovado? → sha igual? → grava; depois → arquiva | os 3 testes do portão com as saídas 2, 0, 2 + agente barrado de verdade | 018 (hard gate), 020 (hook de arquivo) | 07/12/2026: eventos de hook, JSON do stdin (capturado real), exit 2 no PreToolUse, `$CLAUDE_PROJECT_DIR` |
| 5 | wargame | simular a execução com o modelo forte: caminho crítico e, por fase, otimista, pessimistas com resposta e saída | plano → modelo forte → por fase: otimista / pessimista → resposta → saída → versão | `/wargame` de uma tarefa sua → `checar_wargame.py` diz `OK:`; `versoes/v1.md` existe | 021 | 07/12/2026: `--model`, `--effort` (low…max), `/effort` |
| 6 | executor-a-frio | entregar o plano aprovado a uma sessão nova, com modelo mais barato, e conferir pelo "pronto quando" | aprovado → sessão nova → lê tudo → fase → pronto? → (3×) → log | executor roda a fase 1 → `OK: 6 testes` + `planos/oficina-log.md` | 020 (sessão nova), 021 (executor a frio) | 07/12/2026: `claude -p`, `--model haiku`, `--effort low`, `--allowedTools` (rodado de verdade) |
| 7 | feedback-no-trecho | comentar dentro do plano e ver o Claude responder em cada comentário, sem reescrever o resto | você comenta → regra (paths) → muda o trecho → responde no comentário → pendentes? | 2 comentários seus → `comentarios.py` com `Pendentes: 0` | 022 | 07/12/2026: rules com `paths:`; Google Workspace CLI (`gws drive comments`) como alternativa citada, sem uso |
| 8 | handoff-portatil | fechar a sessão com handoff, retomar com prime e levar as skills para o Codex | sessão → /handoff → latest.md → sessão nova → /prime → Codex (.agents/skills) | `handoff.py conferir` → `OK:`; `espelhar_skills.py --conferir` → `OK:` | 019, 023 (parcial), 024 (modelo × ferramenta × arquivos) | 07/12/2026: AGENTS.md no Claude Code (só sem CLAUDE.md; senão `@AGENTS.md`), Codex lê AGENTS.md, skills em `.agents/skills` (a frase do `/import` saiu da aula na revisão 1) |
| 9 | outra-maquina | levar planos, handoffs e skills para outra máquina pelo git, sem segredo junto, e retomar com /prime; ou dirigir de longe | máquina A → mala.py → (segredo: barra) → ponte git → máquina B → /prime; ou Remote Control | `mala.py` → `OK:`; `/prime` na outra máquina traz a próxima ação | 024 | 07/12/2026: Remote Control (`claude --remote-control`, `/remote-control`; roda na máquina local; Pro, Max, Ultra, Team, Enterprise; sem chave de API); Tailscale MagicDNS (ligado por padrão em tailnets criadas desde 20/10/2022; `ssh usuario@nome-da-maquina`) |

## Conferências (07/12/2026, docs oficiais; Claude Code 2.1.337, codex-cli 0.174.0)

- Plan mode: Shift+Tab (default → acceptEdits → plan), `/plan`, `--permission-mode plan` — https://code.claude.com/docs/en/permission-modes
- AskUserQuestion: nome confirmado, múltipla escolha com "Other"; **limite de perguntas por chamada não confirmado** (a aula diz "a nossa regra: até 4", não "o limite da ferramenta"). Em `-p` não há quem responda: a skill grava "Perguntas em aberto" — https://code.claude.com/docs/en/tools-reference
- Skills: `.claude/skills/<nome>/SKILL.md`, `description`, `argument-hint`, `$ARGUMENTS`; hot reload desde a 2.1.0; commands fundidos em skills — https://code.claude.com/docs/en/skills
- Hooks: PreToolUse/PostToolUse, matcher, `type: command`, exit 2 bloqueia no PreToolUse e não no PostToolUse; stdin com `tool_name`, `tool_input.file_path`, `cwd` (conferido com o JSON real gravado numa bancada) — https://code.claude.com/docs/en/hooks
- Rules: `.claude/rules/*.md`, campo `paths:` (não `globs:`), com paths carrega sob demanda — https://code.claude.com/docs/en/memory
- `/context`, `/effort` (low, medium, high, xhigh, max), `--effort`, `/clear` — https://code.claude.com/docs/en/commands
- AGENTS.md: o Claude Code lê nativo só sem CLAUDE.md; com CLAUDE.md, `@AGENTS.md` — https://code.claude.com/docs/en/memory
- Codex: AGENTS.md; skills em `.agents/skills` com `name` e `description` — https://developers.openai.com/codex/guides/agents-md , https://developers.openai.com/codex/skills
- Remote Control: https://code.claude.com/docs/en/remote-control — Tailscale MagicDNS: https://tailscale.com/kb/1081/magicdns (Tailscale SSH com regras de acesso não é ensinado: a aula usa o ssh comum pelo nome da máquina).
- Frameworks: BMAD (github.com/bmad-code-org/BMAD-METHOD), Superpowers (github.com/obra/superpowers), GSD arquivado, continua como GSD Core (github.com/open-gsd/gsd-core). Na aula só como exemplo de "framework grande", sem números deles.
- Google Workspace CLI: github.com/googleworkspace/cli, `gws drive comments`/`replies`. Citado como caminho para quem trabalha em Docs; o kit usa comentários no próprio arquivo (sem API, sem conta de serviço).

## Corrigido / cortado em relação à fonte

- Números sem fonte fora: custo de framework (US$ 30 × 0,50, 100 mil tokens), "70 % já é nativo", "20 % mais tokens em HTML", setup de terceiros (linhas de CLAUDE.md, PRs por semana). A aula 1 mede com o `medir.py` (estimativa declarada) e manda conferir no `/context`.
- Escritos do zero (não vieram na fonte): a skill de plano, o gancho que arquiva, o portão, a skill de war game, os prompts de execução e de migração, o checador de cada artefato.
- Nomes de modelo: só aliases do CLI (`opus`, `sonnet`, `haiku`); nada de versão.
- Fora deste curso: mineração de conversas antigas e CLAUDE.md enxuto (curso 2, contexto); hooks a fundo (curso 4); interfaces de terceiros para comandar várias máquinas, acesso remoto de tela e dev box 24/7 (curso 15, agentic-os); Google Docs com conta de serviço (sem API).
- Segurança dita na aula 4: o portão não cobre escrita pelo terminal (Bash); é contra pressa, não um cofre.

## Execução com modelo nas capturas (assinatura, nada de API)

- a2a: `/plano` com `--model sonnet` (1 chamada). a4c, a6a, a7b: `--model haiku` (1 chamada cada). "Pronto quando" estrutural.
- a5c (war game com opus, esforço alto): só o bloco, sem captura (o aluno roda).

## Revisão 1 (07/12/2026, nota 6,5, reprovado) — o que mudou

- Estado que sobrava entre aulas: o primeiro bloco de cada aula (2 a 9) começa com `git checkout -qf aulaN && git clean -fdq`; `testes/rodar.py` ignora `versoes/` e `conversa.jsonl`. Prova: as aulas 1→9 rodadas em ordem numa bancada só (`captura/em-ordem.sh`).
- Aula 4: o grep do agente barrado procura só "Portão fechado".
- Aula 1: comando de clone com `../framework-estudado`; o pedido de `prompts/minerar.md` grava o `padroes.md`; linha na primeira prática sobre a pasta local do kit enquanto o GitHub dá 404.
- Tema que faltava (aula-fonte 024): aula 9 nova, com `ferramentas/mala.py` (tag `aula9`).
- Sugestões: quizzes reequilibrados; `--allowedTools` da aula 6 só com `cd` e o teste; glossário no início; `cp -r` pronto na aula 2; frase do `/import` cortada; aula 5 diz o que fazer sem opus; capa e heróis das aulas 6 e 8 refeitos pelo Codex mostrando o problema.

## Revisão 2 (07/12/2026, nota 7, reprovado) — o que mudou

- Aula 5: seção "A escada: quanto planejar" escrita; bloco do war game sem a linha colada; exercício com o `cp` da skill wargame, `checar_wargame.py` e `versionar.py`.
- Aula 6: exercício com a cópia do `prompts/executar.md` e como trocar o `--allowedTools` pelo "pronto quando" do aluno.
- Kit: o portão agora barra o agente de gravar `planos/APROVADO` pelo Write (teste novo; 17 testes na aula 8, 19 na aula 9); a regra de comentários pede que a recusa comece com "não fiz, porque".
- Sugestões: herói do início refeito com a casa torta e a cancela (alt igual à imagem); heróis de Plano, Página e Handoff refeitos pelo Codex; tamanhos das respostas equilibrados (a certa é a mais longa em 3 de 32 e a 2ª mais longa em 10); nota do `/context` × `medir.py`; aviso de sobrescrita do `settings.json` e como desligar o portão; furo novo na aula 3 (adiamento pela chuva, que o plano não cobre); aula 7 aceita a ideia da recusa; aula 8 lista o que copiar; glossário com slug, subagente, TL;DR e `git switch -qC`, e o sha256 explicado na aula 2.

## Revisão 3 (07/12/2026, nota 7, reprovado) — o que mudou

- Kit: `plano_html.py` confere o sha256 no Estado (como o portão: plano mudado depois do OK aparece "fechado") e mostra todas as linhas de cada ordem nas Consequências; 2 testes novos (20 na aula 8, 22 na aula 9). `prompts/minerar.md` pede "até 3" padrões.
- Aula 1: bloco "Enquanto o kit não está no GitHub" (igual ao curso 1; sai na publicação) no lugar da nota da primeira prática; "pronto" com até 3 linhas.
- Aulas 3, 4, 7, 8, 9: `cp` completo nos exercícios; aula 4 com a junção do `settings.json` pedida ao Claude e o aviso de que o portão barra todo arquivo fora de planos/; "pronto" das aulas 4 e 7 conta o sentido, não a frase.
- Aulas 2 e 8: aviso de que a skill pessoal com o mesmo nome vence a do projeto (conferido em https://code.claude.com/docs/en/skills, 07/12/2026: "personal over project").
- Glossário sem repetição, com plan mode, Codex, MCP e plugins, BMAD e --allowedTools; perl descrito como é; 2 quizzes com a certa de tamanho igual às outras.

## Revisão 4 (07/12/2026)

- Defeito: o `mala.py` dava falsa segurança. Agora ele olha todo arquivo que o git levaria (`git ls-files` + novos não ignorados), barra pelo nome (`.env`, chaves, credenciais, `settings.local.json`) e pelo conteúdo (`senha:`/`token=`/`api_key`, chave privada, prefixos `sk-`, `ghp_`, `github_pat_`, `AKIA`, `xox?-`) e sai 1. Teste novo no kit com o cenário do revisor (`.env` na raiz, `notas-acesso.md` com token, chave dentro do plano): `OK: 23 testes`. A aula 9 manda ler o `git status` antes do push; a máquina B simulada mostra o `git status` e recebe um handoff.
- Sugestões: aviso da licença para ler `../framework-estudado` e do custo (aula 1); aviso de que o war game passa de 10 min (aula 5); aviso de skill pessoal + `/skills` no bloco de cópia (aulas 2 e 8); exemplo da aula 7 alinhado à regra; linha exata para desligar o portão (aula 4); bloco "O que usar para planejar" (Claude Code × Codex × MCP × plugin, conferido em code.claude.com/docs/en/plugins e /mcp em 07/12/2026) na aula 8; quizzes rebalanceados (a certa deixou de ser a mais curta em 11 perguntas; sobra 03.1, de rótulos "1ª/2ª/3ª ordem", e 06.1, com 3 letras de diferença).
- Fica para a publicação: o "PRO" do cabeçalho e o link do kit (404 até o push), por ordem do coordenador.

## Revisão 5 (07/12/2026): aprovado, nota 8,5; sugestões aplicadas

- Aula 4: o "pronto quando" diz o pedido ("crie teste.py que imprime oi"), qual arquivo não pode aparecer (`teste.py`) e manda apagar `planos/APROVADO` antes.
- Aula 5: se interromper o /wargame, o que foi gravado fica em `war-games/[tarefa]/wargame.md`.
- Aula 8: exemplo concreto de MCP no planejamento (MCP do GitHub: o /plano lê a issue e os comentários).
- Aula 9: `git init && git add -A && git commit -m inicio` (depois do mala.py) e onde criar o repositório privado (GitHub, New repository, Private).
- Aula 3: figura refeita pelo Codex image_gen (checklist com a caixa vazia apontada), alt atualizado.
- Quizzes: a certa como mais longa caiu de 15 para 9 de 32 (inclui empates); a mais curta ficou em 3.
- Não mexido: o "PRO" e o bloco do kit local, por ordem do coordenador.
