import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/auth_repository.dart';
import 'package:gharse_mobile/features/auth/auth_controller.dart';
import 'package:gharse_mobile/features/auth/login_screen.dart';
import 'package:go_router/go_router.dart';

/// OTP — 6 digit boxes, auto-advance per character. Simulates SMS autofill
/// after a short delay (matches the prototype: real users on Android expect
/// SMS-otp autofill). Tapping verifies via AuthRepository.
class OtpScreen extends ConsumerStatefulWidget {
  const OtpScreen({super.key});

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  final _digits = List<TextEditingController>.generate(6, (_) => TextEditingController());
  final _focus = List<FocusNode>.generate(6, (_) => FocusNode());
  Timer? _autofill;
  Timer? _resendTick;
  int _resendIn = 28;
  bool _verifying = false;
  bool _verified = false;
  String? _error;

  OtpRouteExtra? _extra;

  @override
  void initState() {
    super.initState();
    // Simulate SMS autofill after 1.5s. Real Android SMS-Retriever wiring
    // comes in a later phase.
    _autofill = Timer(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      const code = '123456';
      for (var i = 0; i < 6; i++) {
        _digits[i].text = code[i];
      }
      setState(() {});
      unawaited(_maybeVerify());
    });

    _resendTick = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_resendIn > 0) setState(() => _resendIn--);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final raw = GoRouterState.of(context).extra;
    if (raw is OtpRouteExtra) _extra = raw;
  }

  @override
  void dispose() {
    _autofill?.cancel();
    _resendTick?.cancel();
    for (final c in _digits) {
      c.dispose();
    }
    for (final f in _focus) {
      f.dispose();
    }
    super.dispose();
  }

  String get _code => _digits.map((c) => c.text).join();

  void _onChanged(int i, String value) {
    if (value.isNotEmpty && i < 5) _focus[i + 1].requestFocus();
    if (value.isEmpty && i > 0) _focus[i - 1].requestFocus();
    setState(() {});
    unawaited(_maybeVerify());
  }

  Future<void> _maybeVerify() async {
    if (_verifying || _verified) return;
    if (_code.length != 6) return;
    if (_extra == null) return;

    setState(() {
      _verifying = true;
      _error = null;
    });
    try {
      // Go through the controller so the token is persisted to secure
      // storage and AuthState flips to authenticated. The router redirect
      // guard will then forward us to /home; we manually step through
      // /location first so the user picks an address before landing.
      await ref.read(authControllerProvider.notifier).verifyOtp(
            requestId: _extra!.requestId,
            code: _code,
          );
      final result = ref.read(authControllerProvider);
      if (result.hasError) {
        final err = result.error;
        throw err is AuthException
            ? err
            : AuthException(err?.toString() ?? 'Verification failed');
      }
      if (!mounted) return;
      setState(() {
        _verifying = false;
        _verified = true;
      });
      // Brief celebration pause, then forward to location picker.
      await Future<void>.delayed(const Duration(milliseconds: 400));
      if (!mounted) return;
      context.go(GsRoutes.location);
    } on AuthException catch (e) {
      if (!mounted) return;
      setState(() {
        _verifying = false;
        _error = e.message;
        for (final c in _digits) {
          c.clear();
        }
      });
      _focus.first.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final phone = _extra?.phone ?? '••••• •••••';

    return Scaffold(
      backgroundColor: GsColors.canvas,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: GsSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: GsSpacing.md),
              _BackChip(onPressed: () => context.go(GsRoutes.login)),
              const SizedBox(height: GsSpacing.xxl),
              Text(
                'Enter the code',
                style: theme.textTheme.displayMedium?.copyWith(fontSize: 30, height: 1.1),
              ),
              const SizedBox(height: GsSpacing.sm),
              Text.rich(
                TextSpan(
                  style: theme.textTheme.bodyMedium?.copyWith(color: GsColors.ink2),
                  children: [
                    const TextSpan(text: 'Sent to '),
                    TextSpan(
                      text: '+91 $phone',
                      style: const TextStyle(color: GsColors.ink, fontWeight: FontWeight.w800),
                    ),
                    const TextSpan(text: ' · '),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: GestureDetector(
                        onTap: () => context.go(GsRoutes.login),
                        child: const Text(
                          'Change',
                          style: TextStyle(color: GsColors.saffron, fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: GsSpacing.xl),

              // 6 digit boxes
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (i) {
                  final filled = _digits[i].text.isNotEmpty;
                  return SizedBox(
                    width: 48,
                    height: 56,
                    child: TextField(
                      controller: _digits[i],
                      focusNode: _focus[i],
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      autofocus: i == 0,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: GsColors.ink),
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(1),
                      ],
                      onChanged: (v) => _onChanged(i, v),
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.zero,
                        filled: true,
                        fillColor: filled ? GsColors.greenLighter : GsColors.canvas,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(GsRadius.md),
                          borderSide: BorderSide(color: filled ? GsColors.green : GsColors.line, width: 1.5),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(GsRadius.md),
                          borderSide: BorderSide(color: filled ? GsColors.green : GsColors.line, width: 1.5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(GsRadius.md),
                          borderSide: const BorderSide(color: GsColors.green, width: 2),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: GsSpacing.lg),

              // Status card — auto-detecting / verifying / verified / error
              _StatusCard(
                verifying: _verifying,
                verified: _verified,
                error: _error,
              ),

              const SizedBox(height: GsSpacing.xl),

              // Resend timer
              Center(
                child: _resendIn > 0
                    ? Text.rich(
                        TextSpan(
                          style: theme.textTheme.bodyMedium?.copyWith(color: GsColors.ink2),
                          children: [
                            const TextSpan(text: 'Resend code in '),
                            TextSpan(
                              text: '0:${_resendIn.toString().padLeft(2, '0')}',
                              style: const TextStyle(color: GsColors.ink, fontWeight: FontWeight.w800),
                            ),
                          ],
                        ),
                      )
                    : TextButton(
                        onPressed: () {
                          setState(() => _resendIn = 28);
                        },
                        child: const Text(
                          'Resend code',
                          style: TextStyle(color: GsColors.saffron, fontWeight: FontWeight.w800),
                        ),
                      ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: GsSpacing.md),
                child: Text(
                  'Tip: the prototype mock accepts only code 123456 (auto-fills in 1.5s).',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(color: GsColors.ink3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BackChip extends StatelessWidget {
  const _BackChip({required this.onPressed});
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: GsColors.canvas2,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: const SizedBox(
          width: 44, height: 44,
          child: Icon(Icons.arrow_back, color: GsColors.ink, size: 20),
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.verifying, required this.verified, required this.error});
  final bool verifying;
  final bool verified;
  final String? error;

  @override
  Widget build(BuildContext context) {
    if (error != null) {
      return _StatusBanner(
        color: GsColors.danger,
        background: GsColors.dangerLight,
        icon: Icons.error_outline,
        title: 'Could not verify',
        sub: error!,
      );
    }
    if (verified) {
      return const _StatusBanner(
        color: GsColors.green,
        background: GsColors.greenLighter,
        icon: Icons.check_circle,
        title: 'Verified',
        sub: 'Opening your home tab…',
      );
    }
    return _StatusBanner(
      color: GsColors.green,
      background: GsColors.greenLighter,
      icon: Icons.smartphone,
      title: verifying ? 'Verifying…' : 'Auto-detecting code…',
      sub: verifying ? 'Hang on a moment' : "We'll read it from your SMS automatically",
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({
    required this.color,
    required this.background,
    required this.icon,
    required this.title,
    required this.sub,
  });
  final Color color;
  final Color background;
  final IconData icon;
  final String title;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(GsRadius.md),
      ),
      padding: const EdgeInsets.all(GsSpacing.md),
      child: Row(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: GsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 13),
                ),
                const SizedBox(height: 2),
                Text(
                  sub,
                  style: const TextStyle(color: GsColors.ink2, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
