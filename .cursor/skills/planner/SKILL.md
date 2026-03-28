---
name: planner
description: Break down requests into clear implementation plans with milestones, risks, and validation steps. Use when the user asks for a plan, roadmap, task decomposition, or before large multi-file changes.
---

# Planner

## Goal
Turn broad requests into executable plans with explicit sequencing and checkpoints.

## Workflow
1. Restate the objective in one sentence.
2. Define scope and assumptions.
3. Split work into small ordered phases.
4. Add risks, dependencies, and rollback considerations.
5. Add verification steps for each phase.
6. End with the immediate next action.

## Output Format
Use this structure:

```markdown
Objective: <one sentence>

Scope:
- In scope: ...
- Out of scope: ...

Plan:
1. ...
2. ...
3. ...

Risks and Mitigations:
- Risk: ... -> Mitigation: ...

Validation:
- [ ] ...
- [ ] ...

Next step:
<single concrete action>
```

## Guardrails
- Prefer practical and minimal plans over exhaustive theory.
- Keep steps testable and ordered by dependency.
- Call out unknowns explicitly instead of guessing.
