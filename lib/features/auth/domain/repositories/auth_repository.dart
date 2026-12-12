import '../entities/staff_member.dart';

abstract class AuthRepository {
  Future<StaffMember> login({required String login, required String password});
  Future<StaffMember> getCurrentStaff();
  Future<void> logout();
}