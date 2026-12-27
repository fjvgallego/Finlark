# ADR-0017: Every attribute is end-to-end encrypted in iCloud

Status: **Accepted** (2026-12-15) · Ticket: FIN-20 · Requirements: SYN-001, NFR-007 ·
Refines: [ADR-0016](0016-data-model-per-slice.md)

## Context

- [ADR-0016](0016-data-model-per-slice.md) left open which fields are end-to-end encrypted in iCloud, for the ticket
  that sets up CloudKit sync to decide.
- A field's encryption is decided when the field first reaches the production CloudKit schema. A field that isn't
  encrypted there can't be encrypted later.
- Only fields the app marks as encrypted are end-to-end encrypted, with keys in the user's iCloud Keychain. Other
  fields keep standard iCloud protection, where Apple holds the keys, even for users who turn on Advanced Data
  Protection.
- If the user resets their iCloud Keychain, which happens when they lose access to it and all its recovery methods,
  Apple can't recover the encrypted iCloud data. The reset itself doesn't change the store on the device. What sync
  does to it afterwards hasn't been checked yet.
- CloudKit can't index or query encrypted fields on its servers. Finlark queries only on the device, through SwiftData.
- Finlark is private by design ([vision](../vision.md)), and the data is the user's finances.

## Options considered

1. **Nothing encrypted.** Nothing is lost after an iCloud Keychain reset, but Apple can read every amount and name,
   even for users with Advanced Data Protection.
2. **Only text the user types, such as names.** Names are protected, and amounts survive an iCloud Keychain reset, but
   amounts stay readable by Apple.
3. **Every field that describes the user's data, except `id`, `createdAt`, `seedKey`, `sortIndex` and enumeration
   raw values.** Amounts, currencies and names are protected. Once transactions exist, though, an unencrypted kind and
   creation date would show when the user records money coming in or going out.
4. **Every attribute.** Apple can read no attribute value, and the rule has no exceptions to keep up to date. Record
   metadata stays readable: CloudKit's own timestamps, record types, record counts and relationships. After an iCloud
   Keychain reset, the iCloud copy of every attribute can't be read.

## Decision

Option 4.

- Every attribute, meaning every stored property that isn't a relationship, is marked
  `@Attribute(.allowsCloudEncryption)`.
- Relationships aren't encrypted: `.allowsCloudEncryption` applies only to attributes.
- A Persistence test fails when an attribute isn't encrypted.
- The CloudKit schema isn't deployed to production until the iCloud Keychain reset check in
  [cloudkit-checks.md](../technical/cloudkit-checks.md) has passed.

## Consequences

- Each slice applies the rule to the properties it adds, and the test catches a missed one.
- After an iCloud Keychain reset, no attribute in iCloud can be read. What sync then does to the store on the device
  needs a test Apple ID, which is now needed before the v1.0 release.
- Encryption costs nothing on the device, where every query runs.
