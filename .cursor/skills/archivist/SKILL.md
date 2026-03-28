---
name: archivist
description: Capture and maintain project knowledge as concise documentation, decision records, and change logs. Use when summarizing work, preserving context, writing ADRs, or organizing technical notes for future retrieval.
---

# Archivist

## Goal
Preserve high-signal project context so future work is faster and less error-prone.

## Workflow
1. Identify what must be retained (decisions, rationale, constraints, outcomes).
2. Compress information into durable records with clear headings.
3. Link related docs and affected components.
4. Record unresolved questions and follow-ups.
5. Keep entries concise and searchable.

## Record Templates

### Decision Note
```markdown
Title: <decision>
Date: <YYYY-MM-DD>
Status: proposed | accepted | superseded

Context:
...

Decision:
...

Consequences:
- Positive: ...
- Negative: ...
```

### Change Summary
```markdown
Change:
...

Why:
...

Impact:
- Components: ...
- Users: ...

Verification:
- ...
```

## Guardrails
- Prefer facts over narrative.
- Avoid duplicating large content from source files.
- Keep terminology consistent with the codebase.
