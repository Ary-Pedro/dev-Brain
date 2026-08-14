---
token_policy: summary-first
type: lesson
scope: cross-repo
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
tags: [lesson, docker, clickhouse, langfuse]
keywords: [clickhouse, docker-compose, healthcheck, wget, replicatedmergetree, cluster, langfuse, s3, region-missing]
aliases: [clickhouse-docker-healthcheck-cluster-s3]
---
# Langfuse v3 self-host (Docker Compose): trio de erros ClickHouse/S3 na primeira subida

**Contexto:** subir Langfuse v3 self-hosted via Docker Compose, que depende de ClickHouse (analytics store) além de Postgres/Redis/S3-compatível (MinIO).

**Sintoma (3 erros em sequência, cada um só aparece depois de corrigir o anterior):**
1. Healthcheck do `clickhouse` falha mesmo o serviço subindo — imagem alpine não tem `wget`.
2. Migrations do Langfuse falham: "Applying clickhouse migrations failed" — engine `ReplicatedMergeTree` exige config de cluster/Keeper que não existe num single-node.
3. Ingestão de eventos retorna 500 com "Region is missing" ao tentar subir pro S3-compatível (MinIO).

**Causa:**
1. Imagem `clickhouse-server` alpine não inclui `wget`/`curl` por padrão.
2. Compose sem `CLICKHOUSE_CLUSTER_ENABLED` fica default assumindo cluster real.
3. SDKs S3 (incl. o client do Langfuse) exigem uma região explícita mesmo apontando pra MinIO local, que não tem conceito de região.

**Solução:**
1. Healthcheck: usar `clickhouse-client --user <user> --password <pass> --query 'SELECT 1'` em vez de `wget`.
2. Setar `CLICKHOUSE_CLUSTER_ENABLED: "false"` no environment do `langfuse-worker`/`langfuse-web`.
3. Setar `LANGFUSE_S3_EVENT_UPLOAD_REGION: us-east-1` (qualquer região válida — MinIO ignora, mas o SDK exige o campo preenchido).

**Evitar futuro:** ao configurar Langfuse self-host (ou qualquer stack com ClickHouse single-node + S3-compatível), aplicar os 3 ajustes de saída — não esperar os erros aparecerem um por vez.

**Visto em:** [[daily/2026-07-19]] · projeto MegaBrain, `docker-compose.yml` (perfil `evals`)
