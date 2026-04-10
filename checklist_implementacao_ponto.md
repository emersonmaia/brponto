# Checklist de Implementacao - Sistema de Ponto

## 1) Banco de dados (PostgreSQL)
- [ ] Criar extensoes e tipos (`uuid-ossp`, `tipo_batida`, `status_registro`).
- [ ] Validar criacao das tabelas principais (`registros_ponto`, `batidas_detalhadas`, `jornadas_padrao`).
- [ ] Garantir constraint de unicidade por colaborador/data em `registros_ponto`.
- [ ] Garantir constraint de ordem por registro em `batidas_detalhadas` (`registro_ponto_id`, `ordem`).
- [ ] Confirmar indices de performance por colaborador/data, status e horario.
- [ ] Publicar views analiticas (`view_espelho_ponto`, `view_horas_mensais_colaborador`, `view_resumo_registros_status`).

## 2) Regras de negocio (travas de batida)
- [ ] Impedir batidas fora de ordem (saida sem entrada anterior, etc.).
- [ ] Suportar fluxo de ate 8 batidas diarias.
- [ ] Alterar status para `finalizado` apos a ultima batida do dia.
- [ ] Bloquear edicao manual de registros com status `finalizado`.
- [ ] Tratar cenarios de escala 12x36 e virada de dia.

## 3) Backend (API)
- [ ] Expor endpoint para registrar batida com validacao de sequencia.
- [ ] Expor endpoint para consultar espelho diario e total mensal por colaborador.
- [ ] Expor endpoint para dashboard de status (abertos/finalizados).
- [ ] Registrar auditoria basica por batida (geolocalizacao e hash de foto, quando aplicavel).
- [ ] Retornar erros de validacao claros para o frontend.

## 4) Frontend (React + MUI + Formik/Yup)
- [ ] Implementar tela de batida com botoes guiados por estado do dia.
- [ ] Bloquear acoes invalidas na UI conforme status e sequencia.
- [ ] Criar dashboard com filtros por colaborador e periodo.
- [ ] Exibir total de horas diario/mensal usando as views/endpoints.
- [ ] Disponibilizar exportacao em PDF dos espelhos de ponto.

## 5) Conformidade (Portaria 671/MTE e LGPD)
- [ ] Garantir trilha de auditoria dos registros.
- [ ] Definir politica de armazenamento e retencao de dados sensiveis.
- [ ] Garantir integridade e rastreabilidade dos ajustes manuais.
- [ ] Validar fluxo de assinatura eletronica para fechamento quando aplicavel.

## 6) Testes minimos recomendados
- [ ] Teste de sequencia valida de batidas (completa).
- [ ] Teste de sequencia invalida (bloqueio esperado).
- [ ] Teste de bloqueio de edicao em status `finalizado`.
- [ ] Teste de fechamento mensal (soma de horas por colaborador).
- [ ] Teste de consulta por status para dashboard.
