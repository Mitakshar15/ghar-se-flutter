/// BUSINESS — the single source of truth for contractual numbers, mirrored
/// from `gharse-web/src/content/business/terms.ts`. Same rule: never type
/// "8%" or "₹500" anywhere else in the codebase. Import from here.
///
/// To change a term:
///   1. Edit the value below.
///   2. Run `flutter test` — display helpers are tested.
///   3. Commit. Every consumer picks up the new value on next build.
abstract final class BusinessTerms {
  static const commissionPct = 8;
  static const securityDepositInr = 500;
  static const platformFeeInr = 10;
  static const plusYearlyInr = 199;
  static const payoutWindowMinHours = 24;
  static const payoutWindowMaxHours = 48;
  static const refundWindowHours = 24;
  static const fssaiRegistrationCostInr = 0; // free for makers via Ghar Se
}

/* -------------------------------------------------------------------------
 * Display helpers — co-located so the value and its formatting travel
 * together. If we add a translation for any of these (Kannada/Hindi), the
 * helper would take a `Locale` param and switch.
 * ---------------------------------------------------------------------- */

String commissionDisplay() => '${BusinessTerms.commissionPct}% commission';

String securityDepositDisplay() =>
    '₹${BusinessTerms.securityDepositInr} refundable security deposit';

String payoutWindowDisplay() =>
    '${BusinessTerms.payoutWindowMinHours}-${BusinessTerms.payoutWindowMaxHours}h after delivery';

/// Prose form: "24-48 hours". Used inside FAQ answers and longer copy.
String payoutWindowProse() =>
    '${BusinessTerms.payoutWindowMinHours}-${BusinessTerms.payoutWindowMaxHours} hours';

String refundWindowDisplay() => '${BusinessTerms.refundWindowHours}-hour refund window';

String plusYearlyDisplay() => '₹${BusinessTerms.plusYearlyInr}/year';

/// Pre-built string used in the "For Makers" fine-print line on the web.
/// Reused here so a change in commission/deposit ripples through every
/// surface, including marketing pages and the mobile maker onboarding.
String forMakersFineprint() => [
      'Free to join',
      securityDepositDisplay(),
      commissionDisplay(),
      'No subscription',
    ].join(' · ');
