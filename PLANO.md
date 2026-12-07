# PLANO — Planejar antes de construir (Formação Competência com Agentes · curso 3 de 15)

- Público: quem já usa o Claude Code e quer planejar trabalho maior sem se perder.
- Promessa: sair com um jeito próprio de planejar (skill `/plano`), um portão que impede código antes do seu OK,
  um war game para trabalho arriscado, um executor barato que segue o plano a frio, feedback no trecho e
  passagem de turno entre sessões e ferramentas.
- Formato: INEMA Learning v7.3. Curso em `~/projetos/formacao-competencia-planejamento-v73`, kit em
  `~/projetos/formacao-competencia-planejamento-kit` (tags `aula1`…`aula8`). Nada publicado.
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
| 8 | handoff-portatil | fechar a sessão com handoff, retomar com prime e levar as skills para o Codex | sessão → /handoff → latest.md → sessão nova → /prime → Codex (.agents/skills) | `handoff.py conferir` → `OK:`; `espelhar_skills.py --conferir` → `OK:` | 019, 023 (parcial), 024 (só o conceito modelo × harness × interface) | 07/12/2026: AGENTS.md no Claude Code (só sem CLAUDE.md; senão `@AGENTS.md`), Codex lê AGENTS.md, skills em `.agents/skills`, `/import` no Codex |

## Conferências (07/12/2026, docs oficiais; Claude Code 2.1.337, codex-cli 0.174.0)

- Plan mode: Shift+Tab (default → acceptEdits → plan), `/plan`, `--permission-mode plan` — https://code.claude.com/docs/en/permission-modes
- AskUserQuestion: nome confirmado, múltipla escolha com "Other"; **limite de perguntas por chamada não confirmado** (a aula diz "a nossa regra: até 4", não "o limite da ferramenta"). Em `-p` não há quem responda: a skill grava "Perguntas em aberto" — https://code.claude.com/docs/en/tools-reference
- Skills: `.claude/skills/<nome>/SKILL.md`, `description`, `argument-hint`, `$ARGUMENTS`; hot reload desde a 2.1.0; commands fundidos em skills — https://code.claude.com/docs/en/skills
- Hooks: PreToolUse/PostToolUse, matcher, `type: command`, exit 2 bloqueia no PreToolUse e não no PostToolUse; stdin com `tool_name`, `tool_input.file_path`, `cwd` (conferido com o JSON real gravado numa bancada) — https://code.claude.com/docs/en/hooks
- Rules: `.claude/rules/*.md`, campo `paths:` (não `globs:`), com paths carrega sob demanda — https://code.claude.com/docs/en/memory
- `/context`, `/effort` (low, medium, high, xhigh, max), `--effort`, `/clear` — https://code.claude.com/docs/en/commands
- AGENTS.md: o Claude Code lê nativo só sem CLAUDE.md; com CLAUDE.md, `@AGENTS.md` — https://code.claude.com/docs/en/memory
- Codex: AGENTS.md; skills em `.agents/skills` com `name` e `description`; `/import` traz setup do Claude Code — https://developers.openai.com/codex/guides/agents-md , https://developers.openai.com/codex/skills , https://developers.openai.com/codex/migrate
- Frameworks: BMAD (github.com/bmad-code-org/BMAD-METHOD), Superpowers (github.com/obra/superpowers), GSD arquivado, continua como GSD Core (github.com/open-gsd/gsd-core). Na aula só como exemplo de "framework grande", sem números deles.
- Google Workspace CLI: github.com/googleworkspace/cli, `gws drive comments`/`replies`. Citado como caminho para quem trabalha em Docs; o kit usa comentários no próprio arquivo (sem API, sem conta de serviço).

## Corrigido / cortado em relação à fonte

- Números sem fonte fora: custo de framework (US$ 30 × 0,50, 100 mil tokens), "70 % já é nativo", "20 % mais tokens em HTML", setup de terceiros (linhas de CLAUDE.md, PRs por semana). A aula 1 mede com o `medir.py` (estimativa declarada) e manda conferir no `/context`.
- Escritos do zero (não vieram na fonte): a skill de plano, o gancho que arquiva, o portão, a skill de war game, os prompts de execução e de migração, o checador de cada artefato.
- Nomes de modelo: só aliases do CLI (`opus`, `sonnet`, `haiku`); nada de versão.
- Fora deste curso: mineração de conversas antigas e CLAUDE.md enxuto (curso 2, contexto); hooks a fundo (curso 4); vários computadores, Remote Control e interfaces de terceiros (curso 15, agentic-os); Google Docs com conta de serviço (sem API).
- Segurança dita na aula 4: o portão não cobre escrita pelo terminal (Bash); é contra pressa, não um cofre.

## Execução com modelo nas capturas (assinatura, nada de API)

- a2a: `/plano` com `--model sonnet` (1 chamada). a4c, a6a, a7b: `--model haiku` (1 chamada cada). "Pronto quando" estrutural.
- a5c (war game com opus, esforço alto): só o bloco, sem captura (o aluno roda).
