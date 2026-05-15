import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/auth_repository.dart';
import 'package:go_router/go_router.dart';

/// Login — phone number entry. Matches the prototype:
///   • back arrow top-left
///   • "What's your phone number?" headline + small sub
///   • 🇮🇳 flag + "+91" chip + 10-digit input
///   • Terms + Privacy line
///   • Big green Continue → CTA
///   • "OR CONTINUE WITH" divider + Google + Email options
///
/// On Continue, calls AuthRepository.requestOtp and routes to /sign-in/otp
/// carrying the requestId via go_router extra so OTP can verify with the
/// same handshake.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _controller = TextEditingController();
  bool _busy = false;
  String? _error;

  bool get _valid => _controller.text.length == 10;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    if (!_valid || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final phone = _controller.text;
      final req = await ref.read(authRepositoryProvider).requestOtp(phone);
      if (!mounted) return;
      // Pass the requestId + phone to the OTP screen via go_router extra.
      context.go(
        GsRoutes.otp,
        extra: OtpRouteExtra(requestId: req.requestId, phone: phone),
      );
    } on AuthException catch (e) {
      if (!mounted) return;
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: GsColors.canvas,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: GsSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: GsSpacing.md),
              _BackChip(onPressed: () => context.go(GsRoutes.onboard)),
              const SizedBox(height: GsSpacing.xxl),
              Text(
                "What's your\nphone number?",
                style: theme.textTheme.displayMedium?.copyWith(
                  fontSize: 32,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: GsSpacing.sm),
              Text(
                "We'll send a one-time code to verify it",
                style: theme.textTheme.bodyMedium?.copyWith(color: GsColors.ink2),
              ),
              const SizedBox(height: GsSpacing.xxl),

              // Phone input: flag + +91 chip + number field, framed in one outline.
              _PhoneField(
                controller: _controller,
                onSubmit: _continue,
                onChanged: () => setState(() {}),
                hasError: _error != null,
              ),
              if (_error != null) ...[
                const SizedBox(height: GsSpacing.sm),
                Text(
                  _error!,
                  style: const TextStyle(color: GsColors.danger, fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ],
              const SizedBox(height: GsSpacing.md),

              // Terms + privacy fine-print
              _TermsLine(theme: theme),
              const SizedBox(height: GsSpacing.xl),

              // Continue CTA
              SizedBox(
                height: GsSpacing.primaryTap,
                width: double.infinity,
                child: FilledButton(
                  onPressed: _valid && !_busy ? _continue : null,
                  style: FilledButton.styleFrom(
                    backgroundColor: _valid ? GsColors.green : GsColors.ink4,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: GsColors.ink4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(GsRadius.xl)),
                  ),
                  child: _busy
                      ? const SizedBox(
                          width: 22, height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Continue',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: Colors.white, fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(width: GsSpacing.sm),
                            const Icon(Icons.arrow_forward, size: 18, color: Colors.white),
                          ],
                        ),
                ),
              ),

              const SizedBox(height: GsSpacing.xxl),
              const _OrDivider(),
              const SizedBox(height: GsSpacing.lg),
              Row(
                children: [
                  Expanded(child: _SocialButton(icon: Icons.g_mobiledata, label: 'Google', onPressed: () {})),
                  const SizedBox(width: GsSpacing.md),
                  Expanded(child: _SocialButton(icon: Icons.mail_outline, label: 'Email', onPressed: () {})),
                ],
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Lightweight route-extra so we don't depend on a global state holder for a
/// transient OTP handshake.
class OtpRouteExtra {
  const OtpRouteExtra({required this.requestId, required this.phone});
  final String requestId;
  final String phone;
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

class _PhoneField extends StatelessWidget {
  const _PhoneField({
    required this.controller,
    required this.onSubmit,
    required this.onChanged,
    required this.hasError,
  });
  final TextEditingController controller;
  final VoidCallback onSubmit;
  final VoidCallback onChanged;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(
          color: hasError ? GsColors.danger : GsColors.ink,
          width: hasError ? 1.5 : 2,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.md),
      child: Row(
        children: [
          const Text('🇮🇳', style: TextStyle(fontSize: 22)),
          const SizedBox(width: GsSpacing.sm),
          const Text(
            '+91',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: GsColors.ink),
          ),
          const SizedBox(width: GsSpacing.xs),
          const Icon(Icons.keyboard_arrow_down, color: GsColors.ink2, size: 18),
          Container(
            width: 1, height: 24,
            margin: const EdgeInsets.symmetric(horizontal: GsSpacing.md),
            color: GsColors.line,
          ),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              onChanged: (_) => onChanged(),
              onSubmitted: (_) => onSubmit(),
              style: const TextStyle(
                fontSize: 17, fontWeight: FontWeight.w700, color: GsColors.ink, letterSpacing: 0.4,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                hintText: '98765 43210',
                hintStyle: TextStyle(color: GsColors.ink3, fontWeight: FontWeight.w700),
                contentPadding: EdgeInsets.symmetric(vertical: 16),
                isDense: true,
                fillColor: Colors.transparent,
                filled: false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TermsLine extends StatelessWidget {
  const _TermsLine({required this.theme});
  final ThemeData theme;
  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: theme.textTheme.bodySmall?.copyWith(color: GsColors.ink2),
        children: const [
          TextSpan(text: 'By continuing, you agree to our '),
          TextSpan(
            text: 'Terms',
            style: TextStyle(decoration: TextDecoration.underline, color: GsColors.ink, fontWeight: FontWeight.w700),
          ),
          TextSpan(text: ' and '),
          TextSpan(
            text: 'Privacy Policy',
            style: TextStyle(decoration: TextDecoration.underline, color: GsColors.ink, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: GsColors.line)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: GsSpacing.md),
          child: Text(
            'OR CONTINUE WITH',
            style: TextStyle(
              color: GsColors.ink2, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.8,
            ),
          ),
        ),
        Expanded(child: Container(height: 1, color: GsColors.line)),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.icon, required this.label, required this.onPressed});
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: GsSpacing.minTap,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, color: GsColors.ink, size: 22),
        label: Text(
          label,
          style: const TextStyle(color: GsColors.ink, fontWeight: FontWeight.w800, fontSize: 14),
        ),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: GsColors.line, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(GsRadius.lg)),
        ),
      ),
    );
  }
}
