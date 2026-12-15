# CloudKit checks

Checks run by hand on the CloudKit development container `iCloud.com.fjvgallego.Finlark`, because CI builds without
code signing and can't reach iCloud ([ADR-0011](../adr/0011-build-and-ci.md)). Each check records its result below.
These checks run again whenever a slice adds or changes a stored property, and all of them pass before the CloudKit
schema is deployed to production ([ADR-0017](../adr/0017-encrypted-fields.md)).

## Before you start

- A debug build signed with the project's Apple Developer team, on a device or simulator signed in to iCloud.
- If the development schema already has `CD_Account` or `CD_Category` from a build without encrypted fields, reset the
  development environment in the CloudKit Console first. A field's encryption can't change once it exists in a schema.

## Encrypted fields sync and read back

[ADR-0017](../adr/0017-encrypted-fields.md).

1. On the first device, delete Finlark, install the debug build and finish onboarding with a starting balance that
   isn't zero.
2. In the CloudKit Console, open the container's development schema. Every `CD_` field of every record type, such as
   `CD_Account` and `CD_Category`, is encrypted.
3. On a second device signed in to the same iCloud account, install the debug build and wait on the first onboarding
   step without tapping. Once the records arrive, the app leaves onboarding and shows `SetupSummaryScreen` with the
   same currency and starting balance.

## Store after an iCloud Keychain reset

Required before the production deploy. Skipped until a test Apple ID is available, because the reset would make the
owner's own encrypted iCloud data unreadable. When it runs: reset the test account's iCloud Keychain, open Finlark on a
device that already has data, and record whether the store on the device is kept, uploaded again or emptied.

## Results

| Check | Date | Devices | Result |
|---|---|---|---|
| Encrypted fields sync and read back | | | Not run yet |
| Store after an iCloud Keychain reset | | | Skipped: no test Apple ID |
