import 'package:equatable/equatable.dart';
import '../../domain/entities/highlight_rule.dart';

abstract class NumberGridEvent extends Equatable {
  const NumberGridEvent();

  @override
  List<Object?> get props => [];
}

class LoadGridNumbersEvent extends NumberGridEvent {
  final HighlightRule rule;

  const LoadGridNumbersEvent({required this.rule});

  @override
  List<Object?> get props => [rule];
}
