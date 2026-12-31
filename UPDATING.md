# Save and update checklist

1. Save in game, quit, and copy the app’s Documents folder to a separate location. Keep a copy of your last working IPA.
2. Install the new IPA with the same signing team and effective bundle ID you used for this beta. An iOS signing service can rewrite bundle IDs. A different ID can create a separate app with an empty save folder.
3. Check the file-select screen before making a new save. If progress is missing, stop and check the app identity. Do not delete the previous app or overwrite your backup.
4. To roll back, first back up the latest save separately. Re-sign and install your previous version using its original identity. A newer save format may require your older backup.

The beta has its own default app ID. It will not automatically import the files of an upstream installation. Keep backups private.
