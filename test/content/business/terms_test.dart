import 'package:flutter_test/flutter_test.dart';
import 'package:gharse_mobile/content/business/terms.dart';

void main() {
  group('BusinessTerms', () {
    test('commission is a valid percentage', () {
      expect(BusinessTerms.commissionPct, inInclusiveRange(0, 100));
    });

    test('payout window min <= max', () {
      expect(BusinessTerms.payoutWindowMinHours, lessThanOrEqualTo(BusinessTerms.payoutWindowMaxHours));
    });
  });

  group('display helpers', () {
    test('commissionDisplay formats with %', () {
      expect(commissionDisplay(), matches(RegExp(r'^\d+(\.\d+)?% commission$')));
    });

    test('securityDepositDisplay carries rupee prefix', () {
      expect(securityDepositDisplay(), startsWith('₹'));
      expect(securityDepositDisplay(), contains('refundable security deposit'));
    });

    test('payoutWindowDisplay short form', () {
      expect(
        payoutWindowDisplay(),
        '${BusinessTerms.payoutWindowMinHours}-${BusinessTerms.payoutWindowMaxHours}h after delivery',
      );
    });

    test('payoutWindowProse long form', () {
      expect(
        payoutWindowProse(),
        '${BusinessTerms.payoutWindowMinHours}-${BusinessTerms.payoutWindowMaxHours} hours',
      );
    });

    test('forMakersFineprint composes from canonical terms', () {
      final line = forMakersFineprint();
      expect(line, contains('Free to join'));
      expect(line, contains('₹${BusinessTerms.securityDepositInr}'));
      expect(line, contains('${BusinessTerms.commissionPct}%'));
      expect(line, contains('No subscription'));
    });
  });
}
