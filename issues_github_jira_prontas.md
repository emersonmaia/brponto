# Issues prontas (GitHub e Jira)

## Como usar
- **GitHub:** copie cada bloco em "Formato GitHub".
- **Jira:** use "Summary" e "Description" do bloco em "Formato Jira".

---

## ISSUE-01

### Formato GitHub
**Titulo:** `[DB] Base de banco e objetos obrigatorios`

**Descricao:**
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

### Formato Jira
**Summary:** `[DB] Base de banco e objetos obrigatorios`  
**Description:**
Objetivo: Garantir estrutura inicial do PostgreSQL para o sistema de ponto.

Dependencias: Nenhuma.

Escopo:
- Criar extensao uuid-ossp
- Criar tipos tipo_batida e status_registro
- Criar/validar tabelas jornadas_padrao, registros_ponto e batidas_detalhadas
- Aplicar constraints e indices definidos no SQL base

Criterios de aceite:
- Script executa sem erro
- Tabelas e tipos existentes no schema esperado
- Constraints e checks ativos
- Indices criados e utilizados nas consultas principais

---

## ISSUE-02

### Formato GitHub
**Titulo:** `[API] Regra de sequencia de batidas`

**Descricao:**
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

### Formato Jira
**Summary:** `[API] Regra de sequencia de batidas`  
**Description:** Objetivo, dependencias, escopo e criterios iguais ao bloco GitHub.

---

## ISSUE-03

### Formato GitHub
**Titulo:** `[API] Ciclo de status do registro diario`

**Descricao:**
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

### Formato Jira
**Summary:** `[API] Ciclo de status do registro diario`  
**Description:** Objetivo, dependencias, escopo e criterios iguais ao bloco GitHub.

---

## ISSUE-04

### Formato GitHub
**Titulo:** `[API] Espelho diario e total mensal por colaborador`

**Descricao:**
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

### Formato Jira
**Summary:** `[API] Espelho diario e total mensal por colaborador`  
**Description:** Objetivo, dependencias, escopo e criterios iguais ao bloco GitHub.

---

## ISSUE-05

### Formato GitHub
**Titulo:** `[API] Dashboard de status (abertos/finalizados)`

**Descricao:**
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

### Formato Jira
**Summary:** `[API] Dashboard de status (abertos/finalizados)`  
**Description:** Objetivo, dependencias, escopo e criterios iguais ao bloco GitHub.

---

## ISSUE-06

### Formato GitHub
**Titulo:** `[Frontend] Tela de batida orientada por estado`

**Descricao:**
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

### Formato Jira
**Summary:** `[Frontend] Tela de batida orientada por estado`  
**Description:** Objetivo, dependencias, escopo e criterios iguais ao bloco GitHub.

---

## ISSUE-07

### Formato GitHub
**Titulo:** `[Frontend] Dashboard RH com filtros e exportacao PDF`

**Descricao:**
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

### Formato Jira
**Summary:** `[Frontend] Dashboard RH com filtros e exportacao PDF`  
**Description:** Objetivo, dependencias, escopo e criterios iguais ao bloco GitHub.

---

## ISSUE-08

### Formato GitHub
**Titulo:** `[Compliance] Conformidade e auditoria (Portaria 671/LGPD)`

**Descricao:**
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

### Formato Jira
**Summary:** `[Compliance] Conformidade e auditoria (Portaria 671/LGPD)`  
**Description:** Objetivo, dependencias, escopo e criterios iguais ao bloco GitHub.

---

## ISSUE-09

### Formato GitHub
**Titulo:** `[QA] Testes automatizados minimos de regras criticas`

**Descricao:**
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

### Formato Jira
**Summary:** `[QA] Testes automatizados minimos de regras criticas`  
**Description:** Objetivo, dependencias, escopo e criterios iguais ao bloco GitHub.

---

## Ordem sugerida de criacao no board
1. ISSUE-01  
2. ISSUE-02  
3. ISSUE-03  
4. ISSUE-04 e ISSUE-05  
5. ISSUE-06  
6. ISSUE-07  
7. ISSUE-08  
8. ISSUE-09
