---
name: plan-epic
description: Plan an epic from a placeholder ticket, a prototype or a design, and the production codebase. Research what exists, propose estimation criteria and ask for calibration before estimating, group work into 1-3 day tickets with regression lists for shared components, add rollout and observability tickets, and draft everything as local markdown before posting to the tracker. Use when the user says "/plan-epic", "plan this epic", "break out tickets for <epic>", "fill the epic from the prototype", or asks to estimate and split a feature that a prototype already shows.
---

# Plan an epic

The output is an epic a developer can estimate and build from, and that a product owner can make decisions on. It is not a spec: the prototype or design stays the source of truth and keeps changing, so tickets group work and expose risk instead of restating screens.

Work in this order. Each step ends with something the user can react to.

## 1. Research before proposing

Read everything first; claims you didn't check become wrong estimates.

- **Tracker:** the epic, the placeholder ticket, and related tickets. Search synonyms, the feature's names in code and in the UI, and the epic; read open and closed hits. Note what to absorb, what to close, what is in flight.
- **Prototype or design:** pull or fetch the latest version. Read its decision log if it has one. Find every role or viewer it supports from its controls and its code; never conclude a view is missing without checking the code. Note the revision you read.
- **Production:** the current implementation of each surface, its feature flags, its API, its permissions, and its tests. Fetch the main branch fresh; if fetch fails, say which commit you read.
- **Shared components:** for each component the prototype changes, list its call sites outside the feature and whether automated tests cover them.
- **In-flight work:** open PRs on the same files.

Keep notes of exact file and function names; tickets cite them.

## 2. Propose criteria and priorities, then wait

Before estimating, send the user the criteria you will use, each with where it applies and its limits, plus the priorities you inferred, and ask them to calibrate. Default criteria:

1. **Verified reuse.** Count as reuse only what an existing API accepts without change; read the signature, props and callers. Anything else is an addition. Limit: reading code isn't running it.
2. **Regression cost = default changes x uncovered call sites.** An opt-in prop or a new component needs a smoke check, not a retest; a changed default needs every uncovered call site checked. Prefer opt-in props; move default changes to their own tickets. Limit: visual parity with the design system waits.
3. **New backend rules are risk.** Access rules, data model changes and new jobs carry more risk than display changes. First check whether a similar rule already exists for a neighboring object. Limit: product may narrow or widen the rule.
4. **Blockers resolve within the day.** Product and design questions get answered quickly by default; name the exceptions. Limit: rework after a late design change isn't counted.
5. **Moving design gets a time-box**, built against the version live when work starts.
6. **Performance unknowns get a read-only check first**: a local production clone or existing telemetry, never load or console writes in production.
7. **UAT: 1 day per 5 days of work. One developer; review and CI waits not counted.**

After the user calibrates, apply each criterion before estimating: turn every assumption into a check (read the API, count the call sites and their tests, look for a neighboring rule), re-estimate, and report which unknowns the checks removed and which remain.

Also ask: what is high priority, medium, last; what must ship at launch; known bugs that must not be reproduced; decisions already made. Reflect the answers in everything that follows. When the user states a fact that changes scope (who a feature applies to), confirm it against the code and re-estimate.

## 3. Group tickets by size, not by component

- Each ticket is 1 to 3 days of implementation and testing. Merge smaller items into a neighbor; split larger ones.
- Group by affinity: same files, same review, same test setup.
- Number linearly in build order; tickets that can run in parallel share a number with letters (1, 2, 3a, 3b, 4).
- Always include:
  - **Rollout:** feature flag, staged groups, kill switch, cleanup PR that deletes the old code.
  - **Observability and analytics:** baseline before the first stage, request and error tags per version, alert triggers, a dashboard; events to keep, stop and add, with no personal data; the KPI chart. Done before the first rollout stage.
- Put the "last" and "after launch" items in their own tickets so they can be cut without touching launch work. Keep a parking lot for what stays out.

## 4. Write each ticket to be read in 2 to 3 minutes

Template:

```markdown
# <number>. <Title>

> <At most 300 characters: how it works today, what changes, and why.>

| Field | Value |
|---|---|
| Estimate | <range in days> |
| Priority | <from step 2> |
| Roles | <All, or the specific roles> |
| Depends on | <ticket numbers> |

## What exists (checked in code)   <- when reuse drives the estimate
## Scope                            <- bullets; point at the prototype, don't describe it
## Possible blockers                <- only real ones
## Done when                        <- the tests that prove it

## Comments (post separately)
- <One item per shared component or caveat, at most 100 characters, 150 when it needs a caveat.>
```

The comments list is where regression risk lives: component, its call sites, what to check. Its job is to keep surprises out of the estimate, not to specify the work.

## 5. Write the epic overview and a decisions doc

- **Overview:** epic properties; a changes table (change, design system yes/no, role, regression testing, ticket); estimate table (launch, last, after launch; work, UAT, total) with the reuse that keeps it there and the biggest unknown; a faster option with its trade-offs; priorities with constraints for every ticket; order table; parking lot; related tickets.
- Call out every change to a shared component, since it deploys outside the feature flag.
- **Decisions doc** for the product owner or designer: changes that ship without the flag, rollout stages, roles the design doesn't show, open design questions, copy, success measures. Each topic: context, recommendation, decision needed.

## 6. Draft locally, post when asked

- Write all of it as markdown in a local, ignored scratch folder (one file per ticket, numbered like the tickets). These stay the working copy during implementation and must be kept current.
- Post only when the user asks. When posting:
  - re-read the current state of the epic and of any ticket you repurpose;
  - post tickets at about half the markdown's length (overview, fields, the scope essentials, done when) and link the epic;
  - post the regression items as separate comments on each ticket;
  - fill the epic's properties and put the overview text from "Estimate" down in its description.
- Write tracker text in the tracker's language; chat in the user's language.
