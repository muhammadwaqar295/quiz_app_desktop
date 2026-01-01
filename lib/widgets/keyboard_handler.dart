import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Mixin for handling keyboard input on desktop
mixin KeyboardHandlerMixin {
  /// Handle arrow key navigation
  void handleArrowKey(LogicalKeyboardKey key, Function(int) onNavigate) {
    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.arrowUp) {
      onNavigate(-1);
    } else if (key == LogicalKeyboardKey.arrowRight ||
        key == LogicalKeyboardKey.arrowDown) {
      onNavigate(1);
    }
  }

  /// Check if Enter key was pressed
  bool isEnterKey(LogicalKeyboardKey key) {
    return key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.space;
  }

  /// Check if Escape key was pressed
  bool isEscapeKey(LogicalKeyboardKey key) {
    return key == LogicalKeyboardKey.escape;
  }

  /// Check if Tab key was pressed
  bool isTabKey(LogicalKeyboardKey key) {
    return key == LogicalKeyboardKey.tab;
  }
}

/// Widget that captures keyboard input for navigation
class KeyboardNavigationHandler extends StatefulWidget {
  final Widget child;
  final VoidCallback? onEscape;

  const KeyboardNavigationHandler({
    super.key,
    required this.child,
    this.onEscape,
  });

  @override
  State<KeyboardNavigationHandler> createState() =>
      _KeyboardNavigationHandlerState();
}

class _KeyboardNavigationHandlerState extends State<KeyboardNavigationHandler> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _focusNode,
      onKey: (node, event) {
        if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
          widget.onEscape?.call();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: widget.child,
    );
  }
}

/// Custom button with hover effect for desktop
class DesktopButton extends StatefulWidget {
  final VoidCallback onPressed;
  final Widget child;
  final Color? backgroundColor;
  final Color? hoverColor;
  final EdgeInsets padding;
  final BorderRadius borderRadius;

  const DesktopButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.backgroundColor,
    this.hoverColor,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
  });

  @override
  State<DesktopButton> createState() => _DesktopButtonState();
}

class _DesktopButtonState extends State<DesktopButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: _isHovered
                ? (widget.hoverColor ?? Colors.blue.shade400)
                : (widget.backgroundColor ?? Colors.blue),
            borderRadius: widget.borderRadius,
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

/// Card with hover effect for desktop
class DesktopCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color? color;
  final double? elevation;
  final bool isSelected;

  const DesktopCard({
    super.key,
    required this.child,
    this.onTap,
    this.color,
    this.elevation,
    this.isSelected = false,
  });

  @override
  State<DesktopCard> createState() => _DesktopCardState();
}

class _DesktopCardState extends State<DesktopCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: widget.color ?? Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(
                  _isHovered || widget.isSelected ? 0.15 : 0.08,
                ),
                blurRadius: _isHovered || widget.isSelected ? 16 : 8,
                offset: Offset(0, _isHovered || widget.isSelected ? 8 : 4),
              ),
            ],
            border: widget.isSelected
                ? Border.all(color: Colors.blue, width: 2)
                : null,
          ),
          child: widget.child,
        ),
      ),
    );
  }
}
