---
name: search-role-relevance
description: Use when building or debugging keyword filters that match roles from search results, especially when long descriptions contain company boilerplate.
---

# Search role relevance

Use this short review loop for a role or category filter:

1. Capture at least one real false positive and one expected positive from the source response.
2. Inspect which generated query group is treated as role terms; do not accidentally mix seniority, location, contract, or company context into the role filter.
3. Match complete terms with word boundaries. Prioritize the title; use specific role or stack signals in the description.
4. Do not let a generic acronym or company boilerplate alone classify a long posting. Keep literal searches unfiltered when no role group was supplied.
5. Add a focused assertion for the false positive and positive example, rebuild the runtime image, then verify the filter with the next distinct allowed collection.

Project evidence and limits: [[know/lessons/filtro-relevancia-termo-generico-boilerplate]]; [[daily/2026-12-14]]. The Lever fix was self-checked after Docker rebuild, but no post-fix live collection has yet exercised it.