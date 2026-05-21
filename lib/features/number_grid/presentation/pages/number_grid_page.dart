// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/highlight_rule.dart';
import '../bloc/number_grid_bloc.dart';
import '../bloc/number_grid_event.dart';
import '../bloc/number_grid_state.dart';
import '../widgets/number_card_widget.dart';
import '../widgets/rule_selector_widget.dart';

class NumberGridPage extends StatelessWidget {
  const  NumberGridPage({super.key});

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Number Matrix',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                          letterSpacing: -0.5,
                        ),
                      ),
                      // Dynamic status badge
                      BlocBuilder<NumberGridBloc, NumberGridState>(
                        builder: (context, state) {
                          if (state is NumberGridLoaded) {
                            final count = state.numbers
                                .where((n) => n.isHighlighted)
                                .length;
                            final gradient = _getRuleGradient(state.activeRule);
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(colors: gradient),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '$count Highlighted',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Visualizing patterns from 1 to 100',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            // Rule Selector Row
            BlocBuilder<NumberGridBloc, NumberGridState>(
              builder: (context, state) {
                final activeRule = state is NumberGridLoaded
                    ? state.activeRule
                    : HighlightRule.odd;
                return RuleSelectorWidget(
                  activeRule: activeRule,
                  onRuleChanged: (rule) {
                    context.read<NumberGridBloc>().add(
                          LoadGridNumbersEvent(rule: rule),
                        );
                  },
                );
              },
            ),

            const SizedBox(height: 8),

            // Description of active rule
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: BlocBuilder<NumberGridBloc, NumberGridState>(
                builder: (context, state) {
                  if (state is NumberGridLoaded) {
                    final rule = state.activeRule;
                    final gradient = _getRuleGradient(rule);
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.border,
                          width: 1.0,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: gradient.first.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.info_outline_rounded,
                              color: gradient.first,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  rule.displayName,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  rule.description,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.textSecondary,
                                    height: 1.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),

            const SizedBox(height: 16),

            // Grid Section
            Expanded(
              child: BlocBuilder<NumberGridBloc, NumberGridState>(
                builder: (context, state) {
                  if (state is NumberGridLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.accent,
                      ),
                    );
                  }

                  if (state is NumberGridLoaded) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: GridView.builder(
                        physics: const BouncingScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 5,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: state.numbers.length,
                        itemBuilder: (context, index) {
                          final item = state.numbers[index];
                          
                          // Subtle fade-in transition using TweenAnimationBuilder
                          // to create a staggered feel on build
                          return TweenAnimationBuilder<double>(
                            duration: Duration(milliseconds: 150 + (index % 10) * 15),
                            tween: Tween(begin: 0.0, end: 1.0),
                            curve: Curves.easeOut,
                            builder: (context, value, child) {
                              return Transform.scale(
                                scale: value,
                                child: Opacity(
                                  opacity: value,
                                  child: child,
                                ),
                              );
                            },
                            child: NumberCardWidget(item: item),
                          );
                        },
                      ),
                    );
                  }

                  if (state is NumberGridError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.error_outline_rounded,
                              color: Colors.redAccent,
                              size: 48,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              state.message,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
