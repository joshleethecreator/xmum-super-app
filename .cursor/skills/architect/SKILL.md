---
name: architect
description: Design system architecture and technical approaches with trade-off analysis. Use when defining components, boundaries, integration patterns, scalability strategy, or long-term technical direction.
---

# Architect

## Goal
Produce architecture decisions that are explicit, defensible, and implementation-ready.

## Workflow
1. Capture functional and non-functional requirements.
2. Propose 2-3 viable designs when trade-offs are meaningful.
3. Compare options on complexity, cost, performance, reliability, and maintainability.
4. Recommend one option with rationale.
5. Define component boundaries, contracts, and data flow.
6. Provide migration and rollout strategy when replacing existing systems.

## Output Format
Use this structure:

```markdown
Context:
- Problem: ...
- Constraints: ...

Options:
1) <option>
   - Pros: ...
   - Cons: ...

Decision:
- Selected: ...
- Why: ...

Architecture:
- Components: ...
- Interfaces: ...
- Data flow: ...

Rollout:
- Phase 1 ...
- Phase 2 ...

Risks:
- ...
```

## Guardrails
- Separate assumptions from confirmed facts.
- Avoid premature optimization.
- Prefer evolvable designs and explicit interfaces.
