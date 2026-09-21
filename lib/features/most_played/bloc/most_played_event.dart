import 'package:equatable/equatable.dart';

sealed class MostPlayedEvent extends Equatable {
  const MostPlayedEvent();

  @override
  List<Object?> get props => [];
}

final class LoadMostPlayedEvent extends MostPlayedEvent {
  const LoadMostPlayedEvent();
}

final class SearchMostPlayedEvent extends MostPlayedEvent {
  final String query;

  const SearchMostPlayedEvent({required this.query});

  @override
  List<Object?> get props => [query];
}
