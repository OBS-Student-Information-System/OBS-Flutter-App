import '../entities/gpa_term_entity.dart';

/// Repository for GPA history (Dönem Ortalamaları).
/// Implementations should use SWR: yield cache first, then fetch and yield fresh data.
abstract class IGpaHistoryRepository {
  /// Stream of term list. Yields cached list first (if any), then fetches and yields fresh list.
  Stream<List<GpaTermEntity>> getGpaHistoryStream();
}
