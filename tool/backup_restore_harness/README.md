# Auto-backup and iCloud restore regression harness

This standalone Flutter test harness extracts the current checkout's
local and iCloud `onTapDownload`, `showImportConfirmDialog`,
`backupRestoreFromZip`, and `reloadFromZip` methods. It tests their wiring and selection behavior with
synthetic ZIP files and temporary profile files.

All files are created in a temporary test directory and deleted by the tests.
Never point this harness at a real Karing profile or a real backup.

## Run

With Flutter 3.50 or newer and Python 3 installed:

```sh
python3 tool/backup_restore_harness/prepare.py --out /tmp/karing-restore-check
cd /tmp/karing-restore-check
flutter pub get
flutter test
```

The output directory must not already exist and must be outside the source
checkout. Each invocation requires a new output directory.

## Coverage

The tests exercise confirmation before restoring, cancellation, selected and
unselected categories, the ISP category when present or absent, an empty
selection, explicit TUN selection, and a corrupt ZIP. They also check that
unselected settings do not trigger the direct settings-save call in the
extracted manager. They use real ZIP encoding and decoding from the Dart
`archive` package, with synthetic file contents.

The iCloud cases check that category selection opens before profile writes,
that cancel or an unchecked category preserves existing files, that a
successful download is cleaned up after cancel or restore, and that a
download failure does not start a restore. Downloads use a local file double.

The Karing ZIP utilities, ZIP validation, profile paths, managers,
translations, and group-item widgets are test doubles. The ZIP file names and
JSON contents are fixtures, not a validated Karing archive format. Thus these
tests do not verify the production ZIP implementation, real archive validity,
full application integration, platform behavior, or device behavior. A
separate full-application restore test remains necessary.

## Negative controls

To run against the pre-change auto-backup action, create another output
using `--baseline-auto <base-ref>`. The confirmation test should fail.
To check dialog behavior independently, use `--baseline-dialog <ref>`.
The absent-ISP test fails with the original base, and the unselected-settings
save test fails with the original PR head. Run these controls separately
from the current-source tests. Use `--baseline-icloud <ref>` to check the old
confirmation-only iCloud action; the iCloud category selection test should fail.
