/// Synchronization state for offline-first local records and outbox items.
enum SyncStatus {
  /// Saved locally and queued to be pushed to `hanjo-erp`.
  pending,

  /// Currently being uploaded to `hanjo-erp`.
  syncing,

  /// Confirmed persisted on `hanjo-erp`.
  synced,

  /// Last sync attempt failed and awaits retry.
  failed,
}
