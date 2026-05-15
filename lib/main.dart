import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load .env up-front so `Env.*` getters see real values on first
  // access. Failure is non-fatal: `.env` may be absent in CI or fresh
  // clones — Env getters fall back to compile-time defines and then to
  // hardcoded values. We try `.env` and `.env.local` in that order so
  // contributors can layer a personal override on top.
  try {
    await dotenv.load();
  } on Object {
    // No .env in the bundle — fine, we'll use --dart-define + fallbacks.
  }

  // Lock to portrait — Ghar Se is a phone-first product. Landscape can
  // land later if there's a real reason for it.
  unawaited(
    SystemChrome.setPreferredOrientations(const [
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]),
  );

  runApp(const ProviderScope(child: GharSeApp()));
}
