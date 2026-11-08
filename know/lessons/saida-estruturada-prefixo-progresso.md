---
tags: [lesson, tooling, observability]
keywords: [scanner, stdout, json, exit-code, progresso, bandit, findings]
aliases: [saida-estruturada-prefixo-progresso]
---

# Saída estruturada pode vir após texto de progresso

**Sintoma:** Um scanner encontra achados, mas a aplicação marca a execução como falha e omite os indicadores.

**Causa:** A ferramenta escreve uma linha de progresso antes do JSON e retorna código diferente de zero para achados. O consumidor tenta interpretar stdout inteiro como JSON e usa o código de saída sozinho para decidir o estado.

**Solução:** Para formatos estruturados conhecidos, decodifique o objeto JSON a partir do início do payload e trate achados válidos como execução concluída, preservando o código de saída e os resultados.

**Evitar futuro:** Tenha regressões para JSON puro, JSON com prefixo de progresso, achados com código de saída 1 e falha sem resultado estruturado. Não converta falha de ferramenta em sucesso sem métricas válidas.
