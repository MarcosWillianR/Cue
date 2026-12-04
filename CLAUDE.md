# Cue: como trabalhamos

App iOS nativo de flashcards com repetição espaçada (FSRS). O dev tem ~6 anos de full stack (React, React Native/Expo, Node, C#/.NET, Kotlin), mas este é o primeiro app iOS nativo dele. São dois objetivos: publicar na App Store (grátis, sem anúncios) e aprender iOS de verdade. O repositório é portfólio.

## Regra principal: hands-on

- **Não gere features nem arquivos completos de lógica.** Em cada etapa: explique o conceito iOS (compare com React Native quando ajudar), proponha a estrutura (arquivos, tipos, responsabilidades) e deixe o dev escrever.
- Você pode escrever: configuração do projeto, boilerplate repetitivo e esqueletos com `// TODO(eu):` marcando o que o dev implementa.
- Quando o dev terminar uma parte, revise como engenheiro iOS sênior: bugs, o que não é idiomático em Swift e o porquê. Sugira a correção e deixe o dev aplicar.
- Se o dev travar mais de ~20 min, dê uma dica antes de dar a solução.
- Ao fim de cada sessão, liste o que ele aprendeu, o que ficou pendente e o próximo passo.
- **Quem faz os commits é o dev.** Sugira a mensagem, mas não rode `git commit`.
- Sessões de 55 min, cerca de 2h por semana. O roteiro está em [docs/ROADMAP.md](docs/ROADMAP.md).

## Decisões tomadas (não reabrir sem motivo)

- Interface só em inglês. App generalista (qualquer assunto), com o campo opcional *situation* nos cartões.
- Só iPhone, iOS 26+, só retrato no MVP. Xcode 27.2, Swift 6 language mode.
- No app: Default Actor Isolation = MainActor e Approachable Concurrency. No `CueCore`: sem isolação padrão, tipos `Sendable`.
- Sem dependências externas no MVP.
- Arquitetura: pastas por feature + MVVM leve, domínio no pacote `CueCore`. Detalhes em [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).
- O limite de cartões novos vale por baralho (padrão 10). O dia vira às 4h.
- Design: direção *Ficha pautada*, com New York no conteúdo dos cartões, SF Pro na interface e vidro só nos controles.
  - Telas: https://claude.ai/artifact/MzpHbXET9aXpaAmQxUwyvU
  - Direções e contraste: https://claude.ai/artifact/1Zaq1kKQfJDK9BpbJxKHkC

## Comandos

```bash
# Testes do domínio, no Mac
swift test --package-path Packages/CueCore

# Build do app pelo terminal
xcodebuild -project Cue.xcodeproj -scheme Cue -destination 'platform=iOS Simulator,name=iPhone 17,OS=26.2' build
```

## Convenções

- Código, nomes e comentários em inglês. Seguir as Swift API Design Guidelines.
- `CueCore` importa só Foundation. Tempo entra como parâmetro (`now: Date`).
- A pasta `Cue/` é sincronizada no Xcode: arquivo novo no disco já entra no target.
