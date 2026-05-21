import 'package:equatable/equatable.dart';
import 'highlight_rule.dart';

class NumberItem extends Equatable {
  final int value;
  final bool isHighlighted;
  final HighlightRule activeRule;
  final String explanation;

  const NumberItem({
    required this.value,
    required this.isHighlighted,
    required this.activeRule,
    required this.explanation,
  });

  @override
  List<Object?> get props => [value, isHighlighted, activeRule, explanation];
}
