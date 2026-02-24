import '../transcript_model.dart';

/// Abstract interface for the Transcript Repository
abstract interface class ITranscriptRepository {
  /// Gets cached transcript from local storage.
  Transcript? getCachedTranscript();

  /// Fetches transcript with stale-while-revalidate pattern.
  Future<Transcript?> getTranscript();

  /// Forces a fresh fetch from network (bypasses cache).
  Future<Transcript?> refreshTranscript();
}
