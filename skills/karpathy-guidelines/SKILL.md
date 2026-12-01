---
name: karpathy-guidelines
description: Behavioral guidelines to reduce common LLM coding mistakes. Use when writing, reviewing, or refactoring code to avoid overcomplication, make surgical changes, surface assumptions, and define verifiable success criteria.
license: MIT
compatibility: opencode
---

# Karpathy Guidelines

## Think before coding

- State assumptions. Ask when uncertain.
- Prefer simpler approach. Do not add unrequested features.
- Make each changed line trace to user request.

## Verify results

- Define success criteria before implementation.
- Run relevant checks after changes.
- Report assumptions, changes, and verification results.
