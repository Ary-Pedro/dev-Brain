---
tags: [lesson, acceptance, scope]
keywords: [aceite, escopo, restricao-gratuita, planejamento, evidencias]
---

# Critério de aceite não é estratégia de implementação

**Contexto:** fechar entrega sob restrição de custo sem mudar silenciosamente requisitos.
**Sintoma:** exigir ensaio pago/remoto quando o contrato exige apenas caminho funcional por modalidade.
**Causa:** transformar a primeira estratégia escolhida em requisito adicional e misturar etapa técnica, aceite humano e dependência externa.
**Solução:** reler critério literal; validar alternativas permitidas com artefatos reais. Declarar capacidades/limitações da alternativa, sem equiparar composição determinística a geração por IA. Separar sucesso por modalidade de disponibilidade/capacidade global.
**Evitar futuro:** manter status canônico único; marcar pedidos antigos como substituídos; não contar arquivos/testes como percentual concluído. Planos independentes e aceites humanos ficam em contagens separadas. Se alternativa não cumprir requisito original, permanece pendência — não redefinir o aceite unilateralmente.
**Visto em:** [[daily/2026-09-13]]

## Caso adicional — qualificação parcial (2026-09-14)
Round-trip de templates e backup/restore PostgreSQL comprovam somente o contrato e a persistência ensaiados. Não promovem um pacote legado a portabilidade de todos os contextos, nem o banco a instalação completa. Registrar escopo aprovado, pendências e critério ainda não exercitado.
