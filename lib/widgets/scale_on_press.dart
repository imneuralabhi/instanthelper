import 'package:flutter/material.dart';

class ScaleOnPress extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;

  const ScaleOnPress({
    super.key,
    required this.child,
    this.onTap,
  });

  @override
  State<ScaleOnPress> createState() => _ScaleOnPressState();
}

class _ScaleOnPressState extends State<ScaleOnPress>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 80),
      lowerBound: 0.96,
      upperBound: 1.0,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.value = 1.0;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.onTap == null) {
      return widget.child;
    }
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _controller.animateTo(0.96, duration: const Duration(milliseconds: 60)),
        onTapUp: (_) {
          _controller.animateTo(1.0, duration: const Duration(milliseconds: 60));
          widget.onTap!();
        },
        onTapCancel: () => _controller.animateTo(1.0, duration: const Duration(milliseconds: 60)),
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: IgnorePointer(child: widget.child),
        ),
      ),
    );
  }
}
