import '../../../../core/network/dio_client.dart';
import '../../domain/entities/staff_member.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  final DioClient client;

  AuthRepositoryImpl({required this.remote, required this.client});

  @override
  Future<StaffMember> login({required String login, required String password}) async {
    final raw = await remote.login(login: login, password: password);
    if (raw.isEmpty) return StaffMember.empty();

    client.setToken(raw['access_token']?.toString());
    final user = raw['user'] as Map<String, dynamic>? ?? raw;
    return _mapStaff(user);
  }

  @override
  Future<StaffMember> getCurrentStaff() async {
    final raw = await remote.getCurrentStaff();
    if (raw.isEmpty) return StaffMember.empty();
    return _mapStaff(raw);
  }

  @override
  Future<void> logout() async {
    client.setToken(null);
  }

  StaffMember _mapStaff(Map<String, dynamic> json) {
    return StaffMember(
      id: json['id']?.toString() ?? '',
      fullName: json['full_name']?.toString() ?? '',
      role: json['role']?.toString() ?? '',
      shiftTitle: json['shift_title']?.toString() ?? '',
    );
  }
}