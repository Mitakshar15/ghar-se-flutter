import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:go_router/go_router.dart';

/// Splash — Ghar Se logo on the brand-green background, auto-advances to
/// the home screen after a short delay. Mirrors the prototype.
///
/// Phase-0 stub: jumps directly to /home. Phase 1 will route through
/// Onboarding → Login → OTP → Location → Home, gated by auth state.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  /// Cached so we can cancel on dispose — otherwise widget tests fail with
  /// "A Timer is still pending even after the widget tree was disposed."
  Timer? _advance;

  @override
  void initState() {
    super.initState();
    _advance = Timer(const Duration(milliseconds: 1600), () {
      if (!mounted) return;
      context.go(GsRoutes.home);
    });
  }

  @override
  void dispose() {
    _advance?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GsColors.greenDark,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Ghar Se.',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: Colors.white,
                  ),
            ),
            const SizedBox(height: GsSpacing.sm),
            Text(
              'घर से',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: GsColors.brass,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w400,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
