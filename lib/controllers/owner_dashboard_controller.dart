import 'package:flutter/foundation.dart';
import '../models/analytics_models.dart';
import '../models/auth_models.dart';
import '../models/overview_models.dart';
import '../repositories/analytics_repository.dart';
import '../repositories/auth_repository.dart';
import '../repository_impl/analytics_repository_impl.dart';
import '../repository_impl/auth_repository_impl.dart';

class OwnerDashboardController extends ChangeNotifier {
  final AnalyticsRepository _analyticsRepository;
  final AuthRepository _authRepository;

  OwnerDashboardController({
    AnalyticsRepository? analyticsRepository,
    AuthRepository? authRepository,
  })  : _analyticsRepository = analyticsRepository ?? AnalyticsRepositoryImpl(),
        _authRepository = authRepository ?? AuthRepositoryImpl();

  int currentTabIndex = 0; // 0 = Обзор, 1 = Аналитика
  StaffUser? user;

  // Состояние вкладки «Обзор»
  OverviewPeriod overviewPeriod = OverviewPeriod.today;
  bool isOverviewLoading = false;
  String? overviewError;
  ShiftOverviewData? overviewData;

  // Состояние вкладки «Аналитика»
  AnalyticsPeriodType analyticsPeriod = AnalyticsPeriodType.today;
  CustomDateRangeParam? customDateRange;
  bool isAnalyticsLoading = false;
  String? analyticsError;
  AnalyticsReportData? analyticsData;
  String? exportStatusMessage;

  Future<void> init({StaffUser? initialUser}) async {
    user = initialUser;
    notifyListeners();

    // Подгружаем актуальный профиль с бэкенда
    try {
      user = await _authRepository.getCurrentUser();
      notifyListeners();
    } catch (_) {}

    await Future.wait([
      loadOverview(period: overviewPeriod),
      loadAnalytics(periodType: analyticsPeriod, customRange: customDateRange),
    ]);
  }

  void selectTab(int index) {
    if (currentTabIndex == index) return;
    currentTabIndex = index;
    notifyListeners();
  }

  void openAnalyticsTabFromOverview() {
    currentTabIndex = 1;
    notifyListeners();
    if (analyticsData == null) {
      loadAnalytics(periodType: analyticsPeriod, customRange: customDateRange);
    }
  }

  Future<void> loadOverview({required OverviewPeriod period}) async {
    overviewPeriod = period;
    isOverviewLoading = true;
    overviewError = null;
    notifyListeners();

    try {
      overviewData = await _analyticsRepository.getShiftOverview(period: period);
    } catch (e) {
      overviewError = e.toString();
    } finally {
      isOverviewLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadAnalytics({
    required AnalyticsPeriodType periodType,
    CustomDateRangeParam? customRange,
  }) async {
    analyticsPeriod = periodType;
    if (customRange != null) {
      customDateRange = customRange;
    }
    isAnalyticsLoading = true;
    analyticsError = null;
    notifyListeners();

    try {
      analyticsData = await _analyticsRepository.getAnalyticsReport(
        periodType: periodType,
        customRange: customRange ?? customDateRange,
      );
    } catch (e) {
      analyticsError = e.toString();
    } finally {
      isAnalyticsLoading = false;
      notifyListeners();
    }
  }

  Future<void> exportCurrentReport() async {
    exportStatusMessage = null;
    notifyListeners();
    try {
      exportStatusMessage = await _analyticsRepository.exportReport(
        periodType: analyticsPeriod,
        customRange: customDateRange,
      );
    } catch (e) {
      exportStatusMessage = 'Ошибка экспорта: $e';
    }
    notifyListeners();
  }
}