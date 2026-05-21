// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/highlight_rule.dart';
import '../../domain/entities/number_item.dart';

class NumberCardWidget extends StatefulWidget {
  final NumberItem item;

  const NumberCardWidget({
    super.key,
    required this.item,
  });

  @override
  State<NumberCardWidget> createState() => _NumberCardWidgetState();
}

class _NumberCardWidgetState extends State<NumberCardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  List<Color> _getGradient(HighlightRule rule) {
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

  Color _getGlowColor(HighlightRule rule) {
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

  void _showDetailBottomSheet(BuildContext context) {
    final gradient = _getGradient(widget.item.activeRule);
    final glow = _getGlowColor(widget.item.activeRule);

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      barrierColor: Colors.black.withOpacity(0.6),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(28.0),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
            border: Border.all(
              color: widget.item.isHighlighted
                  ? gradient.first.withOpacity(0.3)
                  : AppColors.border,
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppColors.textMuted.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Glowing Number Badge
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: widget.item.isHighlighted
                            ? gradient
                            : [AppColors.surfaceLight, AppColors.surface],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: widget.item.isHighlighted
                          ? [
                              BoxShadow(
                                color: glow,
                                blurRadius: 15,
                                spreadRadius: 2,
                              ),
                            ]
                          : [],
                    ),
                    child: Center(
                      child: Text(
                        '${widget.item.value}',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: widget.item.isHighlighted
                              ? Colors.white
                              : AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  // Metadata
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Number Properties',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: widget.item.isHighlighted
                                ? gradient.first
                                : AppColors.textSecondary,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.item.isHighlighted
                              ? 'Fits: ${widget.item.activeRule.displayName}'
                              : 'Does not fit active rule',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              const Text(
                'Explanation',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  widget.item.explanation,
                  style: const TextStyle(
                    fontSize: 15,
                    color: AppColors.textPrimary,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final gradient = _getGradient(widget.item.activeRule);
    final glow = _getGlowColor(widget.item.activeRule);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => _animationController.forward(),
        onTapUp: (_) {
          _animationController.reverse();
          _showDetailBottomSheet(context);
        },
        onTapCancel: () => _animationController.reverse(),
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              gradient: widget.item.isHighlighted
                  ? LinearGradient(
                      colors: gradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
              color: widget.item.isHighlighted ? null : AppColors.normalItemBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: widget.item.isHighlighted
                    ? gradient.first.withOpacity(0.8)
                    : _isHovered
                        ? AppColors.textMuted
                        : AppColors.normalItemBorder,
                width: widget.item.isHighlighted ? 1.5 : 1.0,
              ),
              boxShadow: widget.item.isHighlighted
                  ? [
                      BoxShadow(
                        color: _isHovered ? glow.withOpacity(0.4) : glow,
                        blurRadius: _isHovered ? 16 : 8,
                        spreadRadius: _isHovered ? 2 : 0,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : _isHovered
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          )
                        ]
                      : [],
            ),
            child: Center(
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: widget.item.isHighlighted
                      ? Colors.white
                      : _isHovered
                          ? AppColors.textPrimary
                          : AppColors.normalItemText,
                ),
                child: Text('${widget.item.value}'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
