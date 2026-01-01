import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_theme.dart';

/// A reusable card component with consistent styling across the app
/// Supports hover effects, custom content, and shadow depth
class AppCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets? padding;
  final double? height;
  final double? width;
  final Color? backgroundColor;
  final bool enableHover;
  final bool enableBorder;
  final double? borderRadius;

  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.height,
    this.width,
    this.backgroundColor,
    this.enableHover = true,
    this.enableBorder = true,
    this.borderRadius,
  });

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: widget.enableHover
          ? (_) => setState(() => _isHovered = true)
          : null,
      onExit: widget.enableHover
          ? (_) => setState(() => _isHovered = false)
          : null,
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: widget.height,
          width: widget.width,
          padding:
              widget.padding ?? const EdgeInsets.all(AppTheme.spacingLarge),
          decoration: BoxDecoration(
            color: widget.backgroundColor ?? AppColors.surface,
            borderRadius: BorderRadius.circular(
              widget.borderRadius ?? AppTheme.radiusMedium,
            ),
            border: widget.enableBorder
                ? Border.all(
                    color: _isHovered && widget.enableHover
                        ? AppColors.primary.withOpacity(0.2)
                        : AppColors.border,
                    width: _isHovered && widget.enableHover ? 1.5 : 1,
                  )
                : null,
            boxShadow: _isHovered && widget.enableHover
                ? AppTheme.shadowsMedium
                : [
                    BoxShadow(
                      color: const Color(0x08000000),
                      blurRadius: 2,
                      offset: const Offset(0, 1),
                    ),
                  ],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

/// A card for displaying statistics with large numbers and labels
class StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;
  final Color? color;
  final String? subtitle;
  final VoidCallback? onTap;

  const StatCard({
    super.key,
    required this.label,
    required this.value,
    this.icon,
    this.color,
    this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppTheme.spacingLarge),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Container(
              padding: const EdgeInsets.all(AppTheme.spacingMedium),
              decoration: BoxDecoration(
                color: (color ?? AppColors.primary).withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
              ),
              child: Icon(icon, color: color ?? AppColors.primary, size: 24),
            ),
            const SizedBox(height: AppTheme.spacingMedium),
          ],
          Text(
            value,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              color: color ?? AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppTheme.spacingSmall),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          if (subtitle != null) ...[
            const SizedBox(height: AppTheme.spacingSmall),
            Text(
              subtitle!,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.greyText),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}
