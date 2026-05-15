import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/features/auth/auth_controller.dart';
import 'package:gharse_mobile/widgets/branding/gs_logo.dart';
import 'package:gharse_mobile/widgets/decoration/dot_pattern.dart';
import 'package:go_router/go_router.dart';

/// Splash — Ghar Se app icon + wordmark on a dot-textured green background.
///
/// Auto-advances after a short delay AND once secure-storage hydration is
/// complete. Authenticated users go straight to /home; everyone else lands
/// on /onboard. Pixel-matches the prototype at ~/Downloads/gharse_mobile.html.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  Timer? _minDisplay;
  bool _minDisplayElapsed = false;

  @override
  void initState() {
    super.initState();
    // Keep the splash on screen for at least ~1.8s so it feels like a
    // brand moment rather than a flicker.
    _minDisplay = Timer(const Duration(milliseconds: 1800), () {
      if (!mounted) return;
      setState(() => _minDisplayElapsed = true);
      _maybeAdvance();
    });
  }

  @override
  void dispose() {
    _minDisplay?.cancel();
    super.dispose();
  }

  void _maybeAdvance() {
    if (!_minDisplayElapsed) return;
    final auth = ref.read(authControllerProvider);
    if (auth.isLoading) return;
    if (!mounted) return;
    final next = switch (auth.value) {
      AuthAuthenticated() => GsRoutes.home,
      _ => GsRoutes.onboard,
    };
    context.go(next);
  }

  @override
  Widget build(BuildContext context) {
    // Watch so we re-evaluate the moment auth hydration completes.
    ref.listen(authControllerProvider, (_, _) => _maybeAdvance());

    return Scaffold(
      backgroundColor: GsColors.green,
      body: Stack(
        children: [
          const Positioned.fill(child: DotPattern()),
          Positioned.fill(
            child: SafeArea(
              child: Column(
                children: [
                  const Spacer(),
                  // App icon + saffron sparkle
                  const GsAppIcon(size: 100),
                  const SizedBox(height: GsSpacing.xl),
                  const GsWordmark(),
                  const SizedBox(height: GsSpacing.lg),
                  // Decorative "घर से" with short side lines
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(width: 32, height: 1, color: Colors.white24),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: GsSpacing.sm),
                        child: Text(
                          'घर से',
                          style: TextStyle(
                            color: Colors.white,
                            fontStyle: FontStyle.italic,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Container(width: 32, height: 1, color: Colors.white24),
                    ],
                  ),
                  const SizedBox(height: GsSpacing.md),
                  Text(
                    'home-made, delivered',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.75),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(flex: 2),
                  // Tagline anchored to the bottom
                  Padding(
                    padding: const EdgeInsets.only(bottom: GsSpacing.xl),
                    child: Text(
                      'MADE IN SIRSI, KARNATAKA',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.45),
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
