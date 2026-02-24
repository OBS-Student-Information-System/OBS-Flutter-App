import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../auth/data/repositories/auth_repository.dart';
import '../domain/services/i_gpa_service.dart';

part 'gpa_service.g.dart';

@Riverpod(keepAlive: true)
IGpaService gpaService(GpaServiceRef ref) {
  // Since authRepositoryProvider is a FutureProvider, we watch it so we have a dependency link.
  // Actually, we can read/watch it. Using watch can trigger rebuilds on auth changes.
  return GpaService(ref: ref);
}

/// Domain service responsible for managing the student's Cumulative GPA.
/// Extracts this responsibility away from the GradesRepository to respect SRP.
class GpaService implements IGpaService {
  final GpaServiceRef ref;

  GpaService({required this.ref});

  @override
  String? getGpa() {
    // Auth repository caches GPA synchronously.
    return ref.read(authRepositoryProvider).valueOrNull?.getGpa();
  }

  @override
  Future<void> saveGpa(String gpa) async {
    final authRepo = await ref.read(authRepositoryProvider.future);
    await authRepo.saveGpa(gpa);
  }
}
