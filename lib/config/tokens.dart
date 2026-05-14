import 'package:flutter/material.dart';

/// Brand design tokens. Mirror of `gharse-web/src/config/tokens.ts`. Keep
/// both files in sync — colour drift between web and mobile is a brand bug.
///
/// All `Color` literals live here. Components should never type a hex
/// directly; pull from `GsColors`.
abstract final class GsColors {
  // Primary — deep forest green (heritage, trust, premium)
  static const green = Color(0xFF0B5D4D);
  static const greenDark = Color(0xFF063C32);
  static const greenMid = Color(0xFF147A66);
  static const greenLight = Color(0xFFE8F3F0);
  static const greenLighter = Color(0xFFF4F9F7);

  // Accent — hot saffron (CTAs, urgency, deals)
  static const saffron = Color(0xFFF25F0C);
  static const saffronDark = Color(0xFFD14906);
  static const saffronLight = Color(0xFFFFF0E5);

  // Premium — brass / gold (Plus, awards, hampers)
  static const brass = Color(0xFFC8A04D);
  static const brassDark = Color(0xFF9C7A2F);
  static const brassLight = Color(0xFFFAF3E0);

  // Semantic
  static const veg = Color(0xFF16A34A);
  static const danger = Color(0xFFC53030);
  static const dangerLight = Color(0xFFFEE2E2);

  // Ink — text colours, warm-tinted so we don't feel institutional
  static const ink = Color(0xFF171717);
  static const ink2 = Color(0xFF525252);
  static const ink3 = Color(0xFF9CA3AF);
  static const ink4 = Color(0xFFD4D4D4);

  // Surfaces
  static const canvas = Color(0xFFFFFFFF);
  static const canvas2 = Color(0xFFFAFAF9);
  static const canvas3 = Color(0xFFF4F4F2);
  static const cream = Color(0xFFFBF7F0);
  static const creamDark = Color(0xFFF5EFE0);
  static const line = Color(0xFFEBEAE5);
  static const lineSoft = Color(0xFFF1F0EC);
  static const lineDark = Color(0xFFD6D2C8);
}

/// Type scale + spacing. Tier-3 users see one step bigger than tier-1
/// conventions (per the UX discussion). Keep the comments around the values.
abstract final class GsType {
  /// 11px caption — section labels, kickers
  static const xs = 11.0;

  /// 13px body fine print
  static const sm = 13.0;

  /// 15px body — one step UP from the 14 we'd ship to tier-1
  static const md = 15.0;

  /// 18px section title
  static const lg = 18.0;

  /// 22px display small — top-bar titles
  static const xl = 22.0;

  /// 28px display medium — section heroes
  static const xxl = 28.0;

  /// 40px display large — landing-style heroes (rare on mobile)
  static const display = 40.0;
}

abstract final class GsRadius {
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
}

abstract final class GsSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;

  /// Minimum tap-target side for tier-3 audience.
  /// 48 is Material standard; 52 is what we ship as the floor.
  static const minTap = 52.0;

  /// Primary-CTA tap target — 56 for one-handed thumb reach with gloves on.
  static const primaryTap = 56.0;
}
