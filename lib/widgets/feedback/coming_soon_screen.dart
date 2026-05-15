import 'package:flutter/material.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:go_router/go_router.dart';

/// Reusable "Coming soon" screen for routes that exist in nav menus but
/// haven't been built yet. Cheaper than littering app.dart with bespoke
/// placeholders.
class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({
    required this.title,
    required this.subtitle,
    this.emoji = '🚧',
    super.key,
  });

  final String title;
  final String subtitle;
  final String emoji;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: GsColors.ink),
          // Reached via context.go (e.g. from Account nav rows) clears
          // the stack — fall back to /account so back is never a no-op.
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go(GsRoutes.account),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: GsColors.ink,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: GsColors.line, height: 1, thickness: 1),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(GsSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 48)),
              const SizedBox(height: GsSpacing.md),
              Text(
                title,
                style: const TextStyle(
                  color: GsColors.ink,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: GsColors.ink2,
                  fontSize: GsType.sm,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
