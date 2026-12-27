# CloudKit checks

Checks run by hand on the CloudKit development container `iCloud.com.fjvgallego.Finlark`, because CI builds without
code signing and can't reach iCloud ([ADR-0011](../adr/0011-build-and-ci.md)). Each check records its result below.
These checks run again whenever a slice adds or changes a stored property. They're part of the manual checks before
each release ([ADR-0007](../adr/0007-testing-strategy.md)), and the CloudKit schema isn't deployed to production until
the iCloud Keychain reset check has passed ([ADR-0017](../adr/0017-encrypted-fields.md)).

## Before you start

- A debug build signed with the project's Apple Developer team, on a device or simulator signed in to iCloud.
- If the development schema already has `CD_Account` or `CD_Category` from a build without encrypted fields, reset the
  development environment in the CloudKit Console first. A field's encryption can't change once it exists in a schema.

## Encrypted fields sync and read back

[ADR-0017](../adr/0017-encrypted-fields.md).

1. On the first device, delete Finlark, install the debug build and finish onboarding with a starting balance that
   isn't zero.
2. In the CloudKit Console, open the container's development schema. Every `CD_` field that holds an attribute of
   `CD_Account` or `CD_Category` is encrypted. Relationship fields, and the fields and record types SwiftData adds
   itself, such as `CD_entityName`, aren't.
3. On a second device signed in to the same iCloud account, install the debug build and wait on the first onboarding
   step without tapping. Once the records arrive, the app leaves onboarding and shows the tab bar. Once Settings is
   built, check there that the currency, starting balance and categories match the first device's.

## Store after an iCloud Keychain reset

Required before the production deploy. Skipped until a test Apple ID is available, because the reset would make the
owner's own encrypted iCloud data unreadable. When it runs: reset the test account's iCloud Keychain, open Finlark on a
device that already has data, and record whether the store on the device is kept, uploaded again or emptied.

## Results

| Check | Date | Devices | Result |
|---|---|---|---|
| Encrypted fields sync and read back | | | Not run yet |
| Store after an iCloud Keychain reset | | | Skipped: no test Apple ID |
