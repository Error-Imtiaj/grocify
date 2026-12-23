import 'package:flutter/foundation.dart';

@immutable
sealed class DashboardOverviewEvent {
  const DashboardOverviewEvent();
}

final class LoadDashboardOverview extends DashboardOverviewEvent {
  const LoadDashboardOverview();
}

final class RefreshDashboardOverview extends DashboardOverviewEvent {
  const RefreshDashboardOverview();
}