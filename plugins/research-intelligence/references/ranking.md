# Recommendation ranking

Ranking separates desirability from implementation shape.

## Quick-win score

One point for each defensible `yes`:

| Axis | Question |
|---|---|
| Localized | Is the change contained to one feature or module? |
| Architecture-preserving | Does it use established boundaries and patterns? |
| Migration-free | Does it avoid coordinated data or deployment migration? |
| User-visible | Will a user, buyer, or operator notice the benefit? |
| Low regression risk | Is it bounded, testable, and readily reversible? |

Score 0–5. Use ranking, never filtering: a high-value strategic change may score zero and still belong in
the brief.

## Complexity

- `low`: additive, established pattern, one bounded surface;
- `medium`: new path or surface with local design decisions;
- `high`: multiple systems, migration, or architectural choice.

## Confidence

- `high`: direct observation plus independent corroboration;
- `medium`: one strong source or several weaker sources;
- `low`: limited evidence or a material unresolved assumption.

When uncertain, score down and name the validation question. Never turn these labels into hour estimates or
false precision.
