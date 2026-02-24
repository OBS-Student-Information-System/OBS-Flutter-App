import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/personal_info_repository.dart';
import '../domain/personal_info_model.dart';

part 'personal_info_provider.g.dart';

@riverpod
Stream<PersonalInfoModel> personalInfo(PersonalInfoRef ref) {
  final repository = ref.watch(personalInfoRepositoryProvider);
  // SWR stream that emits cached data first, then remote data.
  return repository.getPersonalInfo(forceRefresh: false);
}
