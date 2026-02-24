import '../user_manual_model.dart';

abstract class IUserManualRepository {
  Future<UserManual?> getUserManual();
  Future<UserManual?> refreshUserManual();
  UserManual? getCachedUserManual();
}
