# Issues Tecnicas - Ordem de Implementacao

## ISSUE-01 - Base de banco e objetos obrigatorios
**Objetivo:** Garantir estrutura inicial do PostgreSQL para o sistema de ponto.  
**Dependencias:** Nenhuma.

**Escopo**
- Criar extensao `uuid-ossp`.
- Criar tipos `tipo_batida` e `status_registro`.
- Criar/validar tabelas `jornadas_padrao`, `registros_ponto`, `batidas_detalhadas`.
- Aplicar constraints e indices definidos no SQL base.

**Criterios de aceite**
- Script executa do inicio ao fim sem erro.
- Tabelas e tipos existem no schema esperado.
- Constraints de unicidade e checks estao ativas.
- Indices existem e sao utilizados em consultas principais.

---

## ISSUE-02 - Regra de sequencia de batidas (backend)
**Objetivo:** Impedir batidas fora de ordem e reduzir erro operacional.  
**Dependencias:** ISSUE-01.

**Escopo**
- Implementar validacao de sequencia (entrada/saida) no endpoint de batida.
- Bloquear transicoes invalidas.
- Atualizar campo `ordem` por registro de forma consistente.

**Criterios de aceite**
- Nao permite "saida" sem "entrada" anterior.
- Nao permite duplicidade de ordem dentro do mesmo registro diario.
- Retorna erro de validacao claro para o frontend.

---

## ISSUE-03 - Ciclo de status do registro diario
**Objetivo:** Controlar o ciclo `aberto -> finalizado` com bloqueio de edicao.  
**Dependencias:** ISSUE-02.

**Escopo**
- Iniciar registro diario como `aberto`.
- Finalizar automaticamente apos ultima batida valida.
- Bloquear edicoes manuais quando status for `finalizado`.

**Criterios de aceite**
- Registro nasce como `aberto`.
- Ao concluir sequencia do dia, muda para `finalizado`.
- Tentativa de alterar batida em registro finalizado retorna bloqueio.

---

## ISSUE-04 - API de espelho diario e total mensal
**Objetivo:** Disponibilizar dados de jornada para consulta operacional e RH.  
**Dependencias:** ISSUE-01, ISSUE-03.

**Escopo**
- Expor endpoint de espelho diario por colaborador/data.
- Expor endpoint de total mensal por colaborador.
- Utilizar views SQL como base de consulta.

**Criterios de aceite**
- Endpoint diario retorna batidas, status e total do dia.
- Endpoint mensal retorna total consolidado por mes/colaborador.
- Tempo de resposta adequado para uso em tela administrativa.

---

## ISSUE-05 - API de dashboard por status
**Objetivo:** Entregar agregados para visao gerencial (abertos/finalizados).  
**Dependencias:** ISSUE-01.

**Escopo**
- Expor endpoint baseado em `view_resumo_registros_status`.
- Permitir filtro por periodo quando aplicavel.

**Criterios de aceite**
- Retorna total por status com consistencia.
- Dados refletem mudancas de status em tempo util.

---

## ISSUE-06 - Tela de batida (frontend)
**Objetivo:** Criar fluxo de batida orientado por estado para colaborador.  
**Dependencias:** ISSUE-02, ISSUE-03.

**Escopo**
- Implementar UI de batida com React + Material UI.
- Habilitar/desabilitar botoes conforme estado atual.
- Exibir mensagens de erro de validacao da API.

**Criterios de aceite**
- Usuario so consegue executar proxima acao valida.
- UI impede envio de operacao invalida.
- Mensagens de erro sao claras e acionaveis.

---

## ISSUE-07 - Dashboard RH com filtros e PDF
**Objetivo:** Entregar visao administrativa com filtros e exportacao.  
**Dependencias:** ISSUE-04, ISSUE-05.

**Escopo**
- Tela com filtros por colaborador, periodo e status.
- Exibir espelho diario e consolidado mensal.
- Implementar exportacao PDF do relatorio filtrado.

**Criterios de aceite**
- Filtros alteram dados corretamente.
- PDF reflete exatamente o estado filtrado da tela.
- Layout do relatorio e legivel para auditoria.

---

## ISSUE-08 - Conformidade e auditoria (RH/LGPD)
**Objetivo:** Garantir rastreabilidade e aderencia normativa.  
**Dependencias:** ISSUE-01, ISSUE-03, ISSUE-04.

**Escopo**
- Garantir trilha de auditoria das alteracoes e batidas.
- Revisar armazenamento de dados sensiveis (foto/hash/geolocalizacao).
- Definir regras de retencao e acesso conforme LGPD.

**Criterios de aceite**
- Cada alteracao relevante possui rastro auditavel.
- Dados sensiveis seguem politica definida.
- Fluxo validado com regras de Portaria 671/MTE e LGPD.

---

## ISSUE-09 - Testes automatizados minimos
**Objetivo:** Cobrir regras criticas e evitar regressao.  
**Dependencias:** ISSUE-02 a ISSUE-07.

**Escopo**
- Testar sequencia valida e invalida de batidas.
- Testar bloqueio de edicao em `finalizado`.
- Testar fechamento mensal por colaborador.
- Testar agregacao por status no dashboard.

**Criterios de aceite**
- Suite cobre os cenarios criticos de negocio.
- Regras de travas nao regressam em alteracoes futuras.
- Pipeline executa testes com resultado consistente.

---

## Ordem sugerida de sprint
1. ISSUE-01  
2. ISSUE-02  
3. ISSUE-03  
4. ISSUE-04 e ISSUE-05 (paralelo)  
5. ISSUE-06  
6. ISSUE-07  
7. ISSUE-08  
8. ISSUE-09
