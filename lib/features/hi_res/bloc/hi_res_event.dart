import 'package:equatable/equatable.dart';

sealed class HiResEvent extends Equatable {
  const HiResEvent();

  @override
  List<Object?> get props => [];
}

final class LoadHiResEvent extends HiResEvent {
  const LoadHiResEvent();
}

final class SearchHiResEvent extends HiResEvent {
  final String query;

  const SearchHiResEvent({required this.query});

  @override
  List<Object?> get props => [query];
}

final class FilterByCodecEvent extends HiResEvent {
  final String codec;

  const FilterByCodecEvent({required this.codec});

  @override
  List<Object?> get props => [codec];
}
