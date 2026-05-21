import 'package:equatable/equatable.dart';
import '../../domain/entities/highlight_rule.dart';
import '../../domain/entities/number_item.dart';

abstract class NumberGridState extends Equatable {
  const NumberGridState();

  @override
  List<Object?> get props => [];
}

class NumberGridInitial extends NumberGridState {
  const NumberGridInitial();
}

class NumberGridLoading extends NumberGridState {
  const NumberGridLoading();
}

class NumberGridLoaded extends NumberGridState {
  final List<NumberItem> numbers;
  final HighlightRule activeRule;

  const NumberGridLoaded({
    required this.numbers,
    required this.activeRule,
  });

  @override
  List<Object?> get props => [numbers, activeRule];
}

class NumberGridError extends NumberGridState {
  final String message;

  const NumberGridError({required this.message});

  @override
  List<Object?> get props => [message];
}
