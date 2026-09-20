abstract class HistoryEvent {
  const HistoryEvent();

  const factory HistoryEvent.loadHistory() = LoadHistoryEvent;
  const factory HistoryEvent.clearHistory() = ClearHistoryEvent;
}

class LoadHistoryEvent extends HistoryEvent {
  const LoadHistoryEvent();
}

class ClearHistoryEvent extends HistoryEvent {
  const ClearHistoryEvent();
}
