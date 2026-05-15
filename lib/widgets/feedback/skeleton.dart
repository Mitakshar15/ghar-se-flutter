import 'package:flutter/material.dart';
import 'package:gharse_mobile/config/tokens.dart';

/// Skeleton — shimmer-style placeholder block.
///
/// Tier-3 audience defaults from CLAUDE.md: skeleton over spinner so the
/// UI feels alive on slow networks. Use this anywhere you would have
/// dropped a `CircularProgressIndicator`.
class Skeleton extends StatefulWidget {
  const Skeleton({
    super.key,
    this.width,
    this.height = 16,
    this.borderRadius = 8,
  });

  /// `null` = stretch to parent width.
  final double? width;
  final double height;
  final double borderRadius;

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, _) {
        final t = _ctrl.value;
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: Color.lerp(GsColors.canvas3, GsColors.canvas2, t),
            borderRadius: BorderRadius.circular(widget.borderRadius),
          ),
        );
      },
    );
  }
}

/// SkeletonCard — common case: a card-sized rounded block.
class SkeletonCard extends StatelessWidget {
  const SkeletonCard({super.key, this.height = 120});
  final double height;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: 6),
      child: Skeleton(
        height: height,
        borderRadius: GsRadius.lg,
      ),
    );
  }
}
