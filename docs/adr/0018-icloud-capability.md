# ADR-0018: The iCloud capability with one CloudKit container, and remote notifications

Status: **Accepted** (2026-12-15) · Ticket: FIN-20 · Requirements: SYN-001, C-5, NFR-006

## Context

- SYN-001 syncs all data through the CloudKit private database, and the store lives in the App Group container
  ([ADR-0009](0009-store-location.md)).
- SwiftData syncs only when the app has the iCloud capability with a CloudKit container.
- CloudKit tells a device about changes made on another device with a silent push notification. Without the Remote
  notifications background mode, the app picks up those changes only when it next fetches them.
- Finlark has no network use except CloudKit (C-5, NFR-006). CloudKit's silent pushes travel over APNs and count as
  CloudKit's network use.
- Adding a capability or entitlement needs an ADR ([ADR-0015](0015-adrs-for-hard-to-reverse-decisions.md)).

## Options considered

1. **The iCloud capability with the container `iCloud.com.fjvgallego.Finlark`, and the Remote notifications background
   mode.** Changes from other devices arrive while the app runs or is suspended. Push Notifications is added with it,
   for CloudKit's silent pushes only. Finlark doesn't send pushes of its own (it has no backend).
2. **The iCloud capability only.** One entitlement fewer, but changes from other devices arrive later.

## Decision

Option 1.

- The app target has the iCloud capability with CloudKit and the container `iCloud.com.fjvgallego.Finlark`, Push
  Notifications, and the Remote notifications background mode.
- The app target names the container and the App Group on the `ModelConfiguration`, instead of letting SwiftData pick
  the first one in the entitlements.
- UI tests and previews use an in-memory store that doesn't sync ([ADR-0007](0007-testing-strategy.md)). CI builds
  without code signing, so without entitlements ([ADR-0011](0011-build-and-ci.md)).

## Consequences

- The container's identifier can't change once it holds users' data: a new container starts empty.
- The CloudKit schema is created in the development environment as the app saves records. Deploying it to production
  is part of releasing v1.0 (FIN-57).
- Every archive for distribution must have `aps-environment` set to `production`. FIN-57's release checks confirm it.
- Push Notifications doesn't ask the user for permission, because silent pushes show nothing. Local due notifications
  ask for permission as NTF-004 says, when that slice is built.
