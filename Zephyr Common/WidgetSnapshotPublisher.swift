import Foundation
import WidgetKit
import libZephyr

/**
 Writes the widget's snapshot to the shared container and reloads its
 timeline, away from the main actor.

 The write is file I/O in the app group container, which a busy disk can stall
 for seconds, and the app publishes on every status refresh. Snapshots are
 written one at a time in the order they were published; one superseded before
 its turn comes is never written at all, because the widget only ever shows
 the newest.
 */
final class WidgetSnapshotPublisher: Sendable {
  private let pending: AsyncStream<SyncStatusSnapshot>.Continuation

  init() {
    let (snapshots, pending) = AsyncStream.makeStream(
      of: SyncStatusSnapshot.self,
      bufferingPolicy: .bufferingNewest(1)
    )
    self.pending = pending
    Task.detached(priority: .utility) {
      for await snapshot in snapshots {
        try? snapshot.write()
        WidgetCenter.shared.reloadTimelines(ofKind: SyncStatusSnapshot.widgetKind)
      }
    }
  }

  /// Hands a snapshot over to be written, returning at once.
  func publish(_ snapshot: SyncStatusSnapshot) {
    pending.yield(snapshot)
  }

  deinit {
    pending.finish()
  }
}
