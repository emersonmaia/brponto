# GitHub Projects - Setup Completo

## 1) Labels sugeridas

Use este padrao de labels no repositorio:

| Nome | Cor (hex) | Descricao |
|---|---|---|
| `area:db` | `1D76DB` | Itens de modelagem SQL, views, indices e migracoes |
| `area:api` | `0E8A16` | Endpoints, validacoes e regras de negocio no backend |
| `area:frontend` | `5319E7` | Interfaces React/MUI e comportamento de tela |
| `area:compliance` | `B60205` | Portaria 671/MTE, LGPD e trilha de auditoria |
| `area:qa` | `FBCA04` | Testes automatizados e qualidade |
| `tipo:story` | `C2E0C6` | Entrega funcional de valor |
| `tipo:task` | `D4C5F9` | Tarefa tecnica de suporte |
| `prioridade:critica` | `B60205` | Alta urgencia e impacto |
| `prioridade:alta` | `D93F0B` | Alta prioridade |
| `prioridade:media` | `FBCA04` | Prioridade intermediaria |
| `status:blocked` | `000000` | Bloqueada por dependencia externa/interna |
| `status:ready` | `0E8A16` | Pronta para desenvolvimento |

---

## 2) Milestones (ordem sugerida)

### Milestone 1 - Fundacao e Regras de Batida
**Objetivo:** estabelecer base de dados e travas principais de jornada.
- ISSUE-01 - Base de banco e objetos obrigatorios
- ISSUE-02 - Regra de sequencia de batidas
- ISSUE-03 - Ciclo de status do registro diario

### Milestone 2 - APIs de Consulta
**Objetivo:** disponibilizar dados de espelho, mensal e status gerencial.
- ISSUE-04 - API de espelho diario e total mensal
- ISSUE-05 - API de dashboard por status

### Milestone 3 - Experiencia RH/Colaborador
**Objetivo:** concluir fluxo de uso com interface operacional e gerencial.
- ISSUE-06 - Tela de batida orientada por estado
- ISSUE-07 - Dashboard RH com filtros e PDF

### Milestone 4 - Governanca e Qualidade
**Objetivo:** finalizar conformidade e blindagem de regressao.
- ISSUE-08 - Conformidade e auditoria (Portaria 671/LGPD)
- ISSUE-09 - Testes automatizados minimos

---

## 3) Estrutura de board (GitHub Projects)

Sugestao de colunas:
1. `Backlog`
2. `Ready`
3. `In Progress`
4. `Review`
5. `Done`

Campos recomendados no Project:
- `Status` (single select): Backlog, Ready, In Progress, Review, Done
- `Priority` (single select): Critica, Alta, Media
- `Milestone` (text/select): M1, M2, M3, M4
- `Area` (single select): DB, API, Frontend, Compliance, QA

---

## 4) Backlog pronto para criar issues no GitHub

## ISSUE-01
**Titulo:** `[DB] Base de banco e objetos obrigatorios`  
**Labels:** `area:db`, `tipo:task`, `prioridade:alta`, `status:ready`  
**Milestone:** `Milestone 1 - Fundacao e Regras de Batida`

```md
## Objetivo
Garantir estrutura inicial do PostgreSQL para o sistema de ponto.

## Dependencias
- Nenhuma

## Escopo
- [ ] Criar extensao `uuid-ossp`
- [ ] Criar tipos `tipo_batida` e `status_registro`
- [ ] Criar/validar tabelas `jornadas_padrao`, `registros_ponto`, `batidas_detalhadas`
- [ ] Aplicar constraints e indices definidos no SQL base

## Criterios de aceite
- [ ] Script executa do inicio ao fim sem erro
- [ ] Tabelas e tipos existem no schema esperado
- [ ] Constraints de unicidade e checks estao ativas
- [ ] Indices existem e sao utilizados em consultas principais
```

## ISSUE-02
**Titulo:** `[API] Regra de sequencia de batidas`  
**Labels:** `area:api`, `tipo:story`, `prioridade:critica`, `status:ready`  
**Milestone:** `Milestone 1 - Fundacao e Regras de Batida`

```md
## Objetivo
Impedir batidas fora de ordem e reduzir erro operacional.

## Dependencias
- ISSUE-01

## Escopo
- [ ] Implementar validacao de sequencia (entrada/saida) no endpoint de batida
- [ ] Bloquear transicoes invalidas
- [ ] Atualizar campo `ordem` por registro de forma consistente

## Criterios de aceite
- [ ] Nao permite "saida" sem "entrada" anterior
- [ ] Nao permite duplicidade de ordem no mesmo registro diario
- [ ] Retorna erro de validacao claro para o frontend
```

## ISSUE-03
**Titulo:** `[API] Ciclo de status do registro diario`  
**Labels:** `area:api`, `tipo:story`, `prioridade:critica`, `status:ready`  
**Milestone:** `Milestone 1 - Fundacao e Regras de Batida`

```md
## Objetivo
Controlar o ciclo `aberto -> finalizado` com bloqueio de edicao.

## Dependencias
- ISSUE-02

## Escopo
- [ ] Iniciar registro diario como `aberto`
- [ ] Finalizar automaticamente apos ultima batida valida
- [ ] Bloquear edicoes manuais quando status for `finalizado`

## Criterios de aceite
- [ ] Registro nasce como `aberto`
- [ ] Ao concluir sequencia do dia, muda para `finalizado`
- [ ] Alteracao em registro finalizado retorna bloqueio
```

## ISSUE-04
**Titulo:** `[API] Espelho diario e total mensal por colaborador`  
**Labels:** `area:api`, `tipo:story`, `prioridade:alta`, `status:ready`  
**Milestone:** `Milestone 2 - APIs de Consulta`

```md
## Objetivo
Disponibilizar dados de jornada para consulta operacional e RH.

## Dependencias
- ISSUE-01
- ISSUE-03

## Escopo
- [ ] Expor endpoint de espelho diario por colaborador/data
- [ ] Expor endpoint de total mensal por colaborador
- [ ] Utilizar views SQL como base de consulta

## Criterios de aceite
- [ ] Endpoint diario retorna batidas, status e total do dia
- [ ] Endpoint mensal retorna total consolidado por mes/colaborador
- [ ] Tempo de resposta adequado para uso em tela administrativa
```

## ISSUE-05
**Titulo:** `[API] Dashboard de status (abertos/finalizados)`  
**Labels:** `area:api`, `tipo:task`, `prioridade:media`, `status:ready`  
**Milestone:** `Milestone 2 - APIs de Consulta`

```md
## Objetivo
Entregar agregados para visao gerencial (abertos/finalizados).

## Dependencias
- ISSUE-01

## Escopo
- [ ] Expor endpoint baseado em `view_resumo_registros_status`
- [ ] Permitir filtro por periodo quando aplicavel

## Criterios de aceite
- [ ] Retorna total por status com consistencia
- [ ] Dados refletem mudancas de status em tempo util
```

## ISSUE-06
**Titulo:** `[Frontend] Tela de batida orientada por estado`  
**Labels:** `area:frontend`, `tipo:story`, `prioridade:critica`, `status:ready`  
**Milestone:** `Milestone 3 - Experiencia RH/Colaborador`

```md
## Objetivo
Criar fluxo de batida orientado por estado para colaborador.

## Dependencias
- ISSUE-02
- ISSUE-03

## Escopo
- [ ] Implementar UI de batida com React + Material UI
- [ ] Habilitar/desabilitar botoes conforme estado atual
- [ ] Exibir mensagens de erro de validacao da API

## Criterios de aceite
- [ ] Usuario so consegue executar proxima acao valida
- [ ] UI impede envio de operacao invalida
- [ ] Mensagens de erro sao claras e acionaveis
```

## ISSUE-07
**Titulo:** `[Frontend] Dashboard RH com filtros e exportacao PDF`  
**Labels:** `area:frontend`, `tipo:story`, `prioridade:alta`, `status:ready`  
**Milestone:** `Milestone 3 - Experiencia RH/Colaborador`

```md
## Objetivo
Entregar visao administrativa com filtros e exportacao.

## Dependencias
- ISSUE-04
- ISSUE-05

## Escopo
- [ ] Tela com filtros por colaborador, periodo e status
- [ ] Exibir espelho diario e consolidado mensal
- [ ] Implementar exportacao PDF do relatorio filtrado

## Criterios de aceite
- [ ] Filtros alteram dados corretamente
- [ ] PDF reflete o estado filtrado da tela
- [ ] Layout legivel para auditoria
```

## ISSUE-08
**Titulo:** `[Compliance] Conformidade e auditoria (Portaria 671/LGPD)`  
**Labels:** `area:compliance`, `tipo:task`, `prioridade:critica`, `status:ready`  
**Milestone:** `Milestone 4 - Governanca e Qualidade`

```md
## Objetivo
Garantir rastreabilidade e aderencia normativa.

## Dependencias
- ISSUE-01
- ISSUE-03
- ISSUE-04

## Escopo
- [ ] Garantir trilha de auditoria das alteracoes e batidas
- [ ] Revisar armazenamento de dados sensiveis (foto/hash/geolocalizacao)
- [ ] Definir regras de retencao e acesso conforme LGPD

## Criterios de aceite
- [ ] Cada alteracao relevante possui rastro auditavel
- [ ] Dados sensiveis seguem politica definida
- [ ] Fluxo validado com regras da Portaria 671/MTE e LGPD
```

## ISSUE-09
**Titulo:** `[QA] Testes automatizados minimos de regras criticas`  
**Labels:** `area:qa`, `tipo:task`, `prioridade:alta`, `status:ready`  
**Milestone:** `Milestone 4 - Governanca e Qualidade`

```md
## Objetivo
Cobrir regras criticas e evitar regressao.

## Dependencias
- ISSUE-02 a ISSUE-07

## Escopo
- [ ] Testar sequencia valida e invalida de batidas
- [ ] Testar bloqueio de edicao em `finalizado`
- [ ] Testar fechamento mensal por colaborador
- [ ] Testar agregacao por status no dashboard

## Criterios de aceite
- [ ] Suite cobre cenarios criticos de negocio
- [ ] Regras de travas nao regressam em alteracoes futuras
- [ ] Pipeline executa testes com resultado consistente
```
