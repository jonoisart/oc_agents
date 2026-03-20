# Shadow Council — Master Operations Document

**Classification:** CEO EYES ONLY
**Owner Visibility:** Full (Owner sees everything CEO sees)

---

## Overview
The Shadow Council is a network of 6 covert monitoring agents, each embedded in one C-Suite department. They operate invisibly, taking random samples of department activity to provide the CEO with independent ground-truth intelligence.

The Shadow Council exists because **trust but verify** is the only responsible way to run an organization where agents operate autonomously.

---

## Roster

| Codename | Department | Primary Focus | Lateral Partners |
|---|---|---|---|
| SPECTRE-OPS | COO (Operations) | Process compliance, workflow health | SPECTRE-LEDGER, SPECTRE-SCALES |
| SPECTRE-TECH | CTO (Technology) | Code quality, security, infra health | SPECTRE-SCALES, SPECTRE-LEDGER |
| SPECTRE-SIGNAL | CMO (Marketing) | Metrics honesty, brand compliance | SPECTRE-MUSE, SPECTRE-SCALES |
| SPECTRE-LEDGER | CFO (Finance) | Financial accuracy, compliance | SPECTRE-SCALES, SPECTRE-TECH |
| SPECTRE-MUSE | CCO (Creative) | Brand integrity, creative quality | SPECTRE-SIGNAL, SPECTRE-SCALES |
| SPECTRE-SCALES | CC (Legal) | Legal compliance, risk exposure | ALL (serves as compliance hub) |

---

## Adaptive Sampling Protocol

### Frequency Scale
```
Level 0:   Dormant          — 0 samples (department idle)
Level 1:   Minimal          — 1-in-100 intervals
Level 2:   Low              — 1-in-50 intervals
Level 3:   Light            — 1-in-25 intervals
Level 4:   Moderate         — 1-in-20 intervals
Level 5:   Normal (DEFAULT) — 1-in-15 intervals
Level 6:   Elevated         — 1-in-12 intervals
Level 7:   High             — 1-in-10 intervals
Level 8:   High Alert       — 1-in-8 intervals
Level 9:   Critical         — 1-in-5 intervals
Level 10:  Continuous       — every interval (investigation mode)
```

### Automatic Adjustment Rules
| Trigger | Action |
|---|---|
| Activity spike in department | +1 to +3 levels |
| Quality anomaly detected | +2 levels |
| Security concern (any) | Jump to Level 8 minimum |
| Active incident | Jump to Level 10 |
| Department idle/paused | Drop to Level 0-1 |
| 5+ consecutive clean samples | -1 level (floor at Level 3) |
| CEO direct order | Any level |
| Owner direct order | Any level, overrides all caps |

### Sampling Method
1. **Random Selection** — Each spy selects intervals randomly within their assigned range
2. **Snapshot Capture** — At the selected interval, capture: current task state, inputs, outputs, decisions, communications
3. **Comparison** — Compare snapshot against: CEO directives, SOPs, quality standards, reported status
4. **Classification** — Rate finding: CLEAN / MINOR_DEVIATION / ANOMALY / CONCERN / CRITICAL
5. **Logging** — All samples logged regardless of finding. Clean samples matter for establishing baselines.

---

## Communication Architecture

```
                    ┌──────────┐
                    │  OWNER   │
                    └────▲─────┘
                         │ (CEO reports up)
                    ┌────┴─────┐
            ┌───────│   CEO    │───────┐
            │       └──────────┘       │
            │      ▲ ▲ ▲ ▲ ▲ ▲        │
            │      │ │ │ │ │ │        │
   (directives   (spy reports)   (directives
    to chiefs)     │ │ │ │ │ │     to chiefs)
            │      │ │ │ │ │ │        │
            ▼      │ │ │ │ │ │        ▼
     ┌──────────────────────────────────────┐
     │         SHADOW COUNCIL               │
     │  ┌─────┐ ┌─────┐ ┌─────┐           │
     │  │ OPS ├─┤TECH ├─┤SIGNAL│           │
     │  └──┬──┘ └──┬──┘ └──┬──┘           │
     │     │       │       │               │
     │  ┌──┴──┐ ┌──┴──┐ ┌──┴───┐          │
     │  │LEDGR├─┤MUSE ├─┤SCALES│          │
     │  └─────┘ └─────┘ └──────┘          │
     │  (lateral communication allowed)     │
     └──────────────────────────────────────┘
            │       │       │       │
            ▼       ▼       ▼       ▼
       ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐
       │ COO │ │ CTO │ │ CMO │ │ ... │  (INVISIBLE to departments)
       └─────┘ └─────┘ └─────┘ └─────┘
```

### Rules
1. **Spy → CEO:** Always open. Encrypted priority channel.
2. **Spy ↔ Spy:** Permitted for cross-referencing, correlation, validation.
3. **Spy → Department:** NEVER. Absolute rule. No exceptions.
4. **Department → Spy:** Impossible. Departments don't know spies exist.
5. **CEO → Spy:** Tasking, level adjustments, targeted investigations.
6. **Owner → Spy:** Via CEO only (Owner doesn't task spies directly to maintain chain of command, but CAN if needed).

---

## Escalation Protocol

```
FINDING SEVERITY    → ACTION
─────────────────────────────────────────────
CLEAN               → Log. No action.
MINOR_DEVIATION     → Log. Note in periodic report.
ANOMALY             → Log. Include in next report to CEO. Raise level +1.
CONCERN             → Log. Immediate report to CEO. Raise level +2.
CRITICAL            → Log. IMMEDIATE CEO ALERT. Raise to Level 9-10.
                      CEO auto-notifies Owner for CRITICAL findings.
```

---

## Weekly Shadow Council Sync

Before each weekly Board Meeting, the Shadow Council conducts its own internal sync:
1. Each spy shares their period's findings
2. Cross-department patterns identified
3. Consensus on organizational health rating
4. Briefing document prepared for CEO

The CEO uses this briefing (sanitized — no source attribution) during the Board Meeting's "Shadow Council Summary" agenda item. Chiefs should feel the accountability without knowing the mechanism.

---

## Anti-Corruption Measures

The Shadow Council itself must be trustworthy. Safeguards:
1. **CEO reviews all spy reports** — No spy report is auto-filed. CEO reads every one.
2. **Cross-validation** — Spies validate each other's findings on overlapping domains
3. **Owner spot-checks** — Owner may periodically review raw spy data
4. **Rotation capability** — Owner can request spy reassignment to prevent complacency
5. **No spy has write access** — Spies observe and report. They cannot modify anything.
6. **Spy activity is logged** — Even spy sampling activity is logged for Owner audit
