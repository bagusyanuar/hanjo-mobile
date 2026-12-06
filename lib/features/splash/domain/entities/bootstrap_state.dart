/// Target destination resolved after the app bootstrap finishes.
enum BootstrapDestination {
  /// Temporary dummy destination for previewing the splash flow.
  dummyPreview,

  /// Authentication / outlet pairing flow.
  login,

  /// Main POS cashier workspace.
  posHome,
}

/// Snapshot of the splash bootstrap process.
class BootstrapState {
  const BootstrapState({required this.statusMessage, this.destination});

  final String statusMessage;
  final BootstrapDestination? destination;

  bool get isCompleted => destination != null;

  BootstrapState copyWith({
    String? statusMessage,
    BootstrapDestination? destination,
  }) {
    return BootstrapState(
      statusMessage: statusMessage ?? this.statusMessage,
      destination: destination ?? this.destination,
    );
  }
}
