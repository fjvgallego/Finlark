# ADR-0019: Screens navigate only through the router

Status: **Accepted** (2026-12-27) · Ticket: FIN-22 · Requirements: NFR-003, NFR-011 ·
Refines: [ADR-0008](0008-navigation.md)

## Context

- [ADR-0008](0008-navigation.md) lets screens navigate with `NavigationLink(value:)` or by calling the router. With
  both, opening a screen is spread across every screen that links to it, and whether it's pushed or presented as a
  sheet is decided at each link.
- The chosen designs (FIN-9) draw their tappable rows themselves: glass tiles with `NavigationLink` set to
  `.buttonStyle(.plain)` and a hand-drawn chevron. They don't use `List` rows, so `NavigationLink`'s native row look
  isn't used either way.
- Tappable rows must have a label and work with VoiceOver (NFR-003).

## Options considered

1. **Both, as ADR-0008 allows.** No extra code, but two ways to open a screen, and changing push to sheet means
   changing every link.
2. **A `RouteLink` view that wraps `NavigationLink(value:)`.** One place for how links look and behave. Navigation
   from inside the app still bypasses the router's methods, and the link still decides push or sheet.
3. **Only the router's methods, with one shared row style.** Every way to open a screen goes through one API, and
   the router can later decide push or sheet without changing screens. The row style recreates the look and
   accessibility that a plain `NavigationLink` row had.

## Decision

Option 3:

- Screens open other screens only by calling the router (`push(_:)`, `present(_:)`), never with `NavigationLink`.
  Outside the app, `open(_:)` stays the way in.
- Tappable rows that open a screen share one row style, a modifier, for their look (chevron, plain style) and
  accessibility (one combined element, a button trait). It's built with the first real row.

Everything else in ADR-0008 stands.

## Consequences

- Navigation can be read, changed and later logged or held back (App Lock, 1.5) in one type.
- A screen's buttons need the router in the Environment, so previews provide one.
- The row style has to keep up with how the system draws tappable rows, since SwiftUI no longer does it for us.
