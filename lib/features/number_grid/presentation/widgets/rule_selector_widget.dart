// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/highlight_rule.dart';

class RuleSelectorWidget extends StatelessWidget {
  final HighlightRule activeRule;
  final ValueChanged<HighlightRule> onRuleChanged;

  const RuleSelectorWidget({
    super.key,
    required this.activeRule,
    required this.onRuleChanged,
  });

  IconData _getRuleIcon(HighlightRule rule) {
    switch (rule) {
      case HighlightRule.odd:
        return Icons.looks_one_outlined;
      case HighlightRule.even:
        return Icons.looks_two_outlined;
      case HighlightRule.prime:
        return Icons.auto_awesome;
      case HighlightRule.fibonacci:
        return Icons.insights;
    }
  }

  List<Color> _getRuleGradient(HighlightRule rule) {
    switch (rule) {
      case HighlightRule.odd:
        return AppColors.oddGradient;
      case HighlightRule.even:
        return AppColors.evenGradient;
      case HighlightRule.prime:
        return AppColors.primeGradient;
      case HighlightRule.fibonacci:
        return AppColors.fibonacciGradient;
    }
  }

  Color _getRuleGlow(HighlightRule rule) {
    switch (rule) {
      case HighlightRule.odd:
        return AppColors.oddGlow;
      case HighlightRule.even:
        return AppColors.evenGlow;
      case HighlightRule.prime:
        return AppColors.primeGlow;
      case HighlightRule.fibonacci:
        return AppColors.fibonacciGlow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: HighlightRule.values.length,
        itemBuilder: (context, index) {
          final rule = HighlightRule.values[index];
          final isSelected = rule == activeRule;
          final gradient = _getRuleGradient(rule);
          final glow = _getRuleGlow(rule);
          
          return AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            margin: EdgeInsets.only(
              left: index == 0 ? 16 : 8,
              right: index == HighlightRule.values.length - 1 ? 16 : 0,
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => onRuleChanged(rule),
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? LinearGradient(
                            colors: gradient,
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: isSelected ? null : AppColors.surface,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: isSelected
                          ? gradient.first.withOpacity(0.8)
                          : AppColors.border,
                      width: isSelected ? 1.5 : 1.0,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: glow,
                              blurRadius: 10,
                              spreadRadius: 1,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : [],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _getRuleIcon(rule),
                        size: 20,
                        color: isSelected ? Colors.white : AppColors.textSecondary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        rule.displayName,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
