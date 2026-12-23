
enum HistoryDateRange {
  allTime,
  last7Days,
  last30Days,
  thisYear,
}

abstract class HistoryEvent {
  const HistoryEvent();
}

class LoadHistory extends HistoryEvent {
  const LoadHistory();
}

class ChangeHistoryDateRange extends HistoryEvent {
  const ChangeHistoryDateRange(this.range);

  final HistoryDateRange range;
}
