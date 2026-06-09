/// Sync-state of a session (reflected by the icon in the card).
enum SessionStatus { syncing, error, completed }

/// Immutable value object representing one field session.
class SessionData {
  final String name;
  final String date;
  final int total;
  final int pending;
  final int submitted;
  final SessionStatus status;

  const SessionData({
    required this.name,
    required this.date,
    required this.total,
    required this.pending,
    required this.submitted,
    required this.status,
  });
}
