# Product vision

- Status: draft | approved
- Owner (human): <name>   Last reviewed: <date>

> The product's WHY, one level above the specs. Owned by the human; agents propose changes, never make them.
> Every spec traces to at least one goal below (`Vision goals:` line in its header); `scripts/check.sh` enforces it.
> Keep it to one page. If a feature fits no goal, either the feature or this page is wrong: decide which.

## 1. Problem
<2–4 sentences: what is painful today, for whom, and what it costs (time, errors, money).>

## 2. Users
| User | What they need | How often |
|---|---|---|
| <role> | <outcome they want> | <daily / per order / ...> |

## 3. Goals
> Stable ids. Retire a goal by marking it `(retired)`, never by reusing its id.

| Id | Goal (an outcome, not a feature) | Success measure (a number you can check) |
|---|---|---|
| G-01 | <e.g. orders reach the ERP without manual re-entry> | <e.g. ≥ 95% of orders synced automatically within 5 min> |
| G-02 | <...> | <...> |

## 4. Non-goals
- <what this product deliberately does not do, so nobody builds it by accident>

## 5. Constraints
- <hard external facts: systems we must integrate with, regulations, deadlines, budget, hosting rules>

## 6. Initial idea
<The original idea in your own words, as it was first described. Keep it for context; the goals above are what counts.>
