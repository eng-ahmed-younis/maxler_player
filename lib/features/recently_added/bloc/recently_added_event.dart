import 'package:equatable/equatable.dart';

abstract class RecentlyAddedEvent extends Equatable {
  const RecentlyAddedEvent();
  @override
  List<Object?> get props => [];
}

class LoadRecentlyAddedEvent extends RecentlyAddedEvent {
  const LoadRecentlyAddedEvent();
}

class SearchRecentlyAddedEvent extends RecentlyAddedEvent {
  final String query;
  const SearchRecentlyAddedEvent({required this.query});
  @override
  List<Object?> get props => [query];
}
