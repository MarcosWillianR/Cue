# Roteiro

Sessões de 55 minutos, cerca de duas por semana. Cada sessão termina com um entregável e, ao fim de cada etapa, um commit pequeno.

## Etapa 0 · Design

- [x] **S1** Pesquisa (HIG, Liquid Glass, apps de flashcards) e três direções visuais. Escolhida: *Ficha pautada*.
- [x] **S2** Todas as telas do MVP e os tokens finais (cor, tipografia, pauta, movimento).

## Etapa 1 · Setup

- [ ] **S3** Projeto no Xcode 27, estrutura de pastas, pacote `CueCore`, README, `.gitignore`, decisão de arquitetura.
- [ ] **S4** Repositório no GitHub, CI (build + testes no GitHub Actions), target de testes do app, primeiro teste com Swift Testing, cores e tipografia no Asset Catalog.

## Etapa 2 · Modelos SwiftData

- [ ] **S5** `Deck` e `Card` com relacionamento e regra de exclusão.
- [ ] **S6** `ReviewLog`, campos de agendamento do FSRS, `ModelContainer` em memória para testes.

## Etapa 3 · FSRS

- [ ] **S7** Teoria: curva de esquecimento, retrievability, stability, difficulty. Tipos do domínio e dados de teste tirados da implementação de referência.
- [ ] **S8** Estabilidade e dificuldade iniciais, retrievability.
- [ ] **S9** Próxima estabilidade (lembrou / esqueceu), próxima dificuldade, intervalo a partir da retenção desejada.
- [ ] **S10** Passos de aprendizado e reaprendizado; comparação de sequências inteiras com a referência.
- [ ] **S11** Fila do dia: limite de novos por baralho, virada do dia às 4h, ordem dos cartões.

## Etapa 4 · Telas

- [ ] **S12** Lista de baralhos, estado vazio, novo baralho.
- [ ] **S13** Tela do baralho e editor de cartão.
- [ ] **S14** `StudySession` (`@Observable`): máquina de estados testada.
- [ ] **S15** `IndexCard`, `RuledBackground` e `FlipCard`.
- [ ] **S16** `RatingBar`, transição para a pilha, hápticos.
- [ ] **S17** Acessibilidade: tamanhos AX, VoiceOver, Reduzir Movimento.
- [ ] **S18** Título serifado (`UINavigationBarAppearance`) e revisão do modo escuro.
- [ ] **S19** Stats: revisões por dia com Swift Charts.
- [ ] **S20** Stats: sequência de dias e previsão da semana.

## Etapa 5 · Notificações, CSV, polimento

- [ ] **S21** Lembrete diário (`UNUserNotificationCenter`), reagendado ao fim de cada sessão.
- [ ] **S22** Exportar CSV.
- [ ] **S23** Importar CSV (parser no `CueCore`, mapeamento de colunas).
- [ ] **S24** Settings, estados vazios, auditoria final de acessibilidade.

## Etapa 6 · App Store

- [ ] **S25** Ícone no Icon Composer, versão e build.
- [ ] **S26** Política de privacidade, App Privacy ("Data Not Collected"), registro no App Store Connect.
- [ ] **S27** Screenshots e textos da loja.
- [ ] **S28** Archive e TestFlight.
- [ ] **S29** Correções do TestFlight e envio para revisão.
