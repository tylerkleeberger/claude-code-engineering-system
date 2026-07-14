# Review protocol

The swarm separates discovery from judgment so one context does not author, review, and validate its own
claims.

## Fixed subject

Before dispatch, record one immutable subject manifest:

- subject type: `plan` or `change`;
- intended base and exact diff or plan path;
- governing issue, acceptance criteria, and repository instructions;
- allowed source scope for verification;
- output path.

Every specialist receives the same manifest and owns one lens. Specialists may inspect adjacent source only
to test a claim about the fixed subject. They do not edit files.

## Two passes

1. **Discovery:** independent specialist sessions return candidates in the finding schema.
2. **Recheck:** a fresh verifier tries to falsify every candidate, checks cited context, removes duplicates,
   and rejects preferences without a concrete failure.

Parallelism is for independent discovery, not for simultaneous edits. Run specialists concurrently in
batches supported by the host. The parent session remains the coordinator and owns synthesis.

## Finding schema

```text
lens: <lens>
severity: P0 | P1 | P2 | P3
subject: <tight file:line or quoted plan claim>
trigger: <specific input, state, or violated contract>
impact: <observable failure>
evidence:
  - <path:line or authoritative source>
fix: <practical direction, not a full rewrite>
confidence: high | medium | low
```

A specialist returning zero findings is a valid result. Completing each applicable lens is required;
manufacturing a finding is not.

## Verdict gate

The parent presents verified findings and residual gaps to a human owner. Only the owner chooses among:

- `READY`: no unresolved P0/P1 findings;
- `READY WITH ACCEPTED RISK`: every remaining material finding has an explicit disposition;
- `REVISE`: at least one material finding remains unresolved.

The plugin never edits the subject, marks a plan approved, or creates a pull request without an explicit
follow-on request.
