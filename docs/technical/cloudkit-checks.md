# CloudKit checks before the schema goes to production

[ADR-0012](../adr/0012-v1-data-model.md) relies on behavior that community examples support but Apple's
documentation doesn't: how SwiftData syncs the many-to-many link between shares and split items, and fields marked
`.allowsCloudEncryption`. These checks confirm both on the CloudKit development environment. Run them before the
schema is deployed to production, and again after any schema change before it's deployed.

## What you need

- The app target with the iCloud capability (CloudKit, container `iCloud.com.fjvgallego.Finlark`), Push
  Notifications, and the Remote notifications background mode.
- Two devices, or a device and a simulator, signed into the same Apple ID, running debug builds from Xcode.
- Console.app, or Xcode's console, filtered on subsystem `com.fjvgallego.Finlark` and category `CloudKitCheck`.

The launch arguments below only exist in debug builds ([ADR-0007](../adr/0007-testing-strategy.md)). They open a store
in the app's default location that syncs to the container's development environment.

## Steps

1. **Save the sample split on the first device.** In the scheme's Run arguments, add `-cloudKitCheckSeed`, then run.
   The log says the sample split was saved, then reports every 15 seconds for 5 minutes. The report should read
   `PASSED`, with 2 shares, 2 items, 2 people, 1 repayment, shares per item `[2, 1]` and items per share `[2, 1]`.
2. **Check the record types in the CloudKit Console** (Development environment, Schema, Record Types):
   - Every `name`, `note` and `…Minor` field, and `seedKey`, `symbolName` and `colorName`, is shown as encrypted. No
     other field is. The Console shows fields with a `CD_` prefix, such as `CD_name` on `CD_Person`.
   - The many-to-many link between shares and split items has its own record type (`CDMR`).
3. **Read the sample split on the second device.** Replace the argument with `-cloudKitCheckReport` and run. Within
   the 5 minutes of reports, one should read `PASSED` with the same numbers as step 1. `encrypted values match true`
   confirms that names, amounts, the seed key, and the category's icon and color arrived intact. The note is checked
   too, because the report finds the sample split by its note.
4. **Clean up.** Delete the app from both devices. The sample records stay in the development environment. Reset it
   from the CloudKit Console before a debug build first opens the App Group store
   ([ADR-0009](../adr/0009-store-location.md)), or the sample split syncs into it.

Record the results in the Testing section of the pull request that ran the checks.

## Not checked

What happens to the store on a device after an iCloud Keychain reset. Running it on a personal Apple ID deletes real
passwords and end-to-end encrypted data, so it waits until a test Apple ID is available, and the pull request lists it
under Follow-ups. ADR-0012 already accepts that encrypted fields can't be restored from iCloud after a reset.
