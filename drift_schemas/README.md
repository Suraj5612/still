Snapshots of each database schema version, used to test migrations.

After raising `schemaVersion` and writing the `onUpgrade` step:

    dart run build_runner build
    dart run drift_dev schema dump lib/core/database/app_database.dart drift_schemas/
    dart run drift_dev schema generate drift_schemas/ test/generated_migrations/

Then add an upgrade test to test/core/database/migration_test.dart. Never edit
or delete the snapshot of a version that has been installed on a phone.
