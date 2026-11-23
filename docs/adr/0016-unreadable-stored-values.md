# ADR-0016: A record is left out only when a value calculations need can't be read

Status: **Accepted** (2026-11-23) · Ticket: FIN-19 · Requirements: C-3, NFR-005, NFR-010, PLN-003, REC-003, REC-004,
REC-005, A-08 · Refines: [ADR-0012](0012-v1-data-model.md), [ADR-0013](0013-gregorian-days.md)

## Context

- A newer version of Finlark on another device can store values this version can't read: a new enumeration case, or a
  currency added to ISO 4217 later. Under C-3 every property has a default or is optional, so a value that hasn't
  synced yet reads as its default.
- [ADR-0012](0012-v1-data-model.md), [ADR-0013](0013-gregorian-days.md) and
  [ADR-0014](0014-append-only-currency-table.md) leave Persistence to decide what such a value means, without
  crashing. ADR-0012 calls it "a safe fallback". This changes how stored data is read, so it gets an ADR.
- A pending item, a template's values on a day and a month's plan each come from several records. Leaving out one of
  them makes the others give an older or wrong result.

## Options considered

1. **A fallback value per field**, such as reading an unknown kind as an expense. Everything stays visible, but a
   guess can change a balance or spending (NFR-005).
2. **Leave out every record with a value that can't be read.** Nothing is guessed, but a new split mode would hide a
   whole expense from the balance, although its amount can be read.
3. **Leave out a record only when a value that calculations need can't be read.** Values only some features use read
   as unknown, and those features skip the record.

## Decision

Option 3:

- **Needed values:** amounts and their currency codes, days and months (except a transaction's
  `recurringOccurrenceDay`), the kind of a transaction or template revision, a revision's frequency, and an occurrence
  record's outcome. A record where one of these can't be read is unreadable (`isReadable` in Persistence). It's left
  out of every calculation and list, and so are the records under it, as for a record whose parent hasn't synced
  (ADR-0012). The defaults of needed values can't be read on purpose: an empty currency code, kind, frequency or
  outcome, day `0`, month `0`. An amount that hasn't synced is unreadable through its currency code.
- **Other values** read as unknown and don't hide the record. A split with an unknown split mode still counts, by its
  stored amounts. A category with an unknown kind keeps its transactions. A transaction with only half of its link to
  a template, or an occurrence day that can't be read, counts as variable spending (PLN-003). This refines ADR-0012's
  "transactions without `recurringTemplateID`": a transaction counts as recurring only when its whole link can be
  read.
- **Results built from several records:** a recurring template with a revision or occurrence record left out is left
  out whole, and so is a category's plan, for every month, when one of its planned amounts is left out. Neither falls
  back to older values. What the Plan shows for such a category is decided in the Plan ticket.

## Consequences

- No value is guessed, and an expense only disappears when its amount, currency, date or kind can't be read.
- Totals still leave out records that are left out. An unreadable repayment makes its share look less paid until the
  app is updated or the value syncs.
- A feature that needs an unknown value, such as editing a split whose mode is unknown, has to handle it. Each feature
  ticket decides how.
- Persistence tests cover `isReadable`. Leaving out records under an unreadable one, and whole templates and plans, is
  tested by the tickets that read them.
