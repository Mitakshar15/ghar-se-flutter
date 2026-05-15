import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/widgets/branding/gs_logo.dart';
import 'package:gharse_mobile/widgets/decoration/dot_pattern.dart';
import 'package:go_router/go_router.dart';

/// Onboarding — three swipeable slides on the green dot-pattern background.
/// Big circular halo with the slide's emoji, headline, sub. Pagination dots
/// at the bottom and a saffron "Next →" CTA that advances or jumps to Login.
/// Skip in the top-right also routes to Login.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _slides = [
    _Slide(
      emoji: '🥘',
      title: 'Real food, real makers',
      body: 'Order chakli, ghee, pickles and festival sweets from trusted home cooks in your neighbourhood — not factories.',
    ),
    _Slide(
      emoji: '🪔',
      title: 'Festival-ready, weeks ahead',
      body: 'Pre-order modaka for Ganesh Chaturthi, holige for Krishna Janmashtami. Lock your maker before slots fill up.',
    ),
    _Slide(
      emoji: '🤝',
      title: 'Trust, built in',
      body: 'Sirsi Suraksha: KYC-verified makers, escrow payments, 24-hour refund window. Your money is safe till delivery.',
    ),
  ];

  final _pager = PageController();
  int _index = 0;

  @override
  void dispose() {
    _pager.dispose();
    super.dispose();
  }

  void _next() {
    if (_index < _slides.length - 1) {
      unawaited(_pager.nextPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      ));
    } else {
      context.go(GsRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: GsColors.green,
      body: Stack(
        children: [
          const Positioned.fill(child: DotPattern()),
          Positioned.fill(
            child: SafeArea(
              child: Column(
                children: [
                  // Top bar — wordmark + Skip
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: GsSpacing.xl, vertical: GsSpacing.lg),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const GsWordmark(fontSize: 22),
                        TextButton(
                          onPressed: () => context.go(GsRoutes.login),
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.white.withValues(alpha: 0.85),
                            padding: const EdgeInsets.symmetric(
                              horizontal: GsSpacing.md,
                              vertical: GsSpacing.sm,
                            ),
                            textStyle: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          child: const Text('Skip'),
                        ),
                      ],
                    ),
                  ),
                  // Slides
                  Expanded(
                    child: PageView.builder(
                      controller: _pager,
                      itemCount: _slides.length,
                      onPageChanged: (i) => setState(() => _index = i),
                      itemBuilder: (_, i) => _SlideView(slide: _slides[i]),
                    ),
                  ),
                  // Pagination dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_slides.length, (i) {
                      final active = i == _index;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 240),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 6,
                        width: active ? 22 : 6,
                        decoration: BoxDecoration(
                          color: active ? Colors.white : Colors.white.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      );
                    }),
                  ),
                  // Next CTA
                  Padding(
                    padding: const EdgeInsets.all(GsSpacing.xl),
                    child: SizedBox(
                      height: GsSpacing.primaryTap,
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _next,
                        style: FilledButton.styleFrom(
                          backgroundColor: GsColors.saffron,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(GsRadius.xl),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _index < _slides.length - 1 ? 'Next' : 'Get started',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(width: GsSpacing.sm),
                            const Icon(Icons.arrow_forward, size: 18, color: Colors.white),
                          ],
                        ),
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

class _Slide {
  const _Slide({required this.emoji, required this.title, required this.body});
  final String emoji;
  final String title;
  final String body;
}

class _SlideView extends StatelessWidget {
  const _SlideView({required this.slide});
  final _Slide slide;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.xl),
      child: Column(
        children: [
          const Spacer(),
          // Halo + emoji
          SizedBox(
            width: 200,
            height: 200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.06),
                  ),
                ),
                Text(slide.emoji, style: const TextStyle(fontSize: 88)),
              ],
            ),
          ),
          const SizedBox(height: GsSpacing.xxl),
          Text(
            slide.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
              height: 1.15,
            ),
          ),
          const SizedBox(height: GsSpacing.md),
          Text(
            slide.body,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.75),
              fontSize: 15,
              height: 1.5,
            ),
          ),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}
