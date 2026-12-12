import '../entities/shift_dashboard.dart';

abstract class ShiftRepository {
  Future<ShiftDashboard> getCurrentShift();
}