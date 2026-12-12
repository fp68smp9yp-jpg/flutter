import '../models/analytics_models.dart';
import '../models/overview_models.dart';

abstract class AnalyticsRepository {
  Future<ShiftOverviewData> getShiftOverview({
    required OverviewPeriod period,
  });

  Future<AnalyticsReportData> getAnalyticsReport({
    required AnalyticsPeriodType periodType,
    CustomDateRangeParam? customRange,
  });

  Future<String> exportReport({
    required AnalyticsPeriodType periodType,
    CustomDateRangeParam? customRange,
  });
}