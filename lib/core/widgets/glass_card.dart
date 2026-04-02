import 'dart:ui';
import 'package:flutter/material.dart';
import '../utils/theme.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double? padding;
  final double borderRadius;
  final EdgeInsets? customPadding;
  final Gradient? gradient;
  final VoidCallback? onTap;
  final double margin;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = 20,
    this.borderRadius = 20,
    this.customPadding,
    this.gradient,
    this.onTap,
    this.margin = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(margin),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Ink(
            decoration: BoxDecoration(
              gradient: gradient ??
                  LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppTheme.cardBg,
                      AppTheme.cardBg.withOpacity(0.7),
                    ],
                  ),
              borderRadius: BorderRadius.circular(borderRadius),
              border: Border.all(
                color: Colors.white.withOpacity(0.08),
                width: 0.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: AppTheme.glowGold.withOpacity(0.05),
                  blurRadius: 30,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(borderRadius),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Padding(
                  padding: customPadding ?? EdgeInsets.all(padding ?? 0),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
