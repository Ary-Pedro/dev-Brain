---
tags: [lesson, docker, infra]
keywords: [docker-stats, memory-limit, cgroup, ram, admissao]
aliases: [docker-stats-teto-nao-e-consumo]
---

# Docker Stats: teto não é consumo

**Contexto:** vários containers mostram o mesmo total de RAM do host.
**Sintoma:** `~80 MiB / 13,65 GiB` interpretado como container consumindo 13 GiB.
**Causa:** lado direito é limite disponível; `HostConfig.Memory=0` significa ausência de limite explícito. Não somar esses tetos como uso.
**Diagnóstico:** comparar `docker stats --no-stream`, campos Memory/MemorySwap/State.OOMKilled do inspect e MemAvailable do host. Salvar só campos sanitizados, nunca inspect completo com environment/secrets.
**Planejamento:** dimensionar limites pela soma do conjunto ativo + margem do host; medir pico/RSS retido de jobs. Serviços leves não precisam automaticamente de 2–3 GiB. Limites de runtime não limitam BuildKit; concorrência por fila não limita soma de filas.
**Aplicação validada em 10/09:** oito containers limitados/inspecionados, API2/worker3 GiB, leves menores; OOMKilled=false no snapshot final. API/worker recriados sem remover volumes. Outros projetos podem consumir a margem depois do dimensionamento. **Pendente:** ciclo de carga monitorado, picos/latência; snapshot não prova ausência de OOM durante toda execução.
**Visto em:** [[daily/2026-09-10]] · MegaBrain: teto agregado ativo 8,75 GiB; 9,25 GiB incluindo coletor ainda não implantado.
