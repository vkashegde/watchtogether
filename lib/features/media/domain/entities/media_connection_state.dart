/// `unconfigured` is distinct from `disconnected`: it means there's no
/// point even offering a "connect" action yet (no LiveKit URL/token
/// available), rather than "available but not currently connected."
enum MediaConnectionState { unconfigured, disconnected, connecting, connected, failed }
