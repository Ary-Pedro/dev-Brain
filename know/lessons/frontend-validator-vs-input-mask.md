---
type: lesson
scope: mailerweb
brain_policy: dev-brain
write_policy: dev-brain-only
audience: both
source: ai
status: active
confidence: high
last_verified: 2026-07-23
token_policy: full
tags: [lesson, frontend, validation, forms]
keywords: [validador, mascara, input-mask, isValidPhone, telefone, +55, country-code, 55, false-rejection, imask, react, formulario, cadastro]
aliases: [frontend-validator-vs-input-mask]
---

# Máscara aceita formato que o validador rejeita (falso "inválido")

**Contexto:** formulário com máscara de input (react-imask/`InputMask`) + validação separada no submit. Usuário digita valor que a máscara oferece, mas o submit acusa "inválido".
**Sintoma:** criar cliente com telefone `+55 (21) 99589-XXXX` → erro *"Telefone incompleto. Informe DDD + número."* mesmo o número estando certo. Regex/validador testado isoladamente aceita o número "limpo".
**Causa:** a máscara `InputMask` disponibiliza o formato com código de país `+00 (00) 00000-0000` (12/13 dígitos), mas `isValidPhone` só aceitava 10 (fixo) ou 11 (celular) dígitos e **não removia o `+55`**. O campo fica com 13 dígitos → validador reprova. Máscara e validador tinham contratos diferentes.
**Solução:** o validador tolera o prefixo do país — remove `55` quando o total é 12/13 dígitos antes de checar os 10/11 locais:
```js
export function isValidPhone(phone) {
  const digits = onlyDigits(phone);
  const local = digits.startsWith('55') && (digits.length === 12 || digits.length === 13) ? digits.slice(2) : digits;
  return local.length === 10 || local.length === 11;
}
```
Arquivo: `frontend/src/utils/brazilianDocs.js` (+ teste em `__tests__/brazilianDocs.validate.test.js`).
**Evitar futuro:** quando um campo tem máscara, o validador tem que aceitar **todos** os formatos que a máscara produz. Ao debugar "valor válido rejeitado", cheque a lista de máscaras vs a regra do validador antes de suspeitar de caractere invisível. (Diagnóstico ao vivo: rodar a regex no console contra `input.value` real — [[committed-vs-working-tree]] p/ garantir que o bundle é o atual; cuidado com Service Worker PWA servindo bundle velho.)
**Relacionado:** [[frontend]] · normalização backend é outra coisa → [[phone-normalize-duplicate-contacts]] · domínio → mailerweb-brain (via [[mailerweb-bridge]]).

**Visto em:** [[daily/2026-07-23]]
