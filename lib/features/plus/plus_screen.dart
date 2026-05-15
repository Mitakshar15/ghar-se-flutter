import 'package:flutter/material.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/content/business/terms.dart';
import 'package:gharse_mobile/utils/format.dart';
import 'package:go_router/go_router.dart';

/// PlusScreen — promote the ₹199/year Ghar Se Plus subscription.
class PlusScreen extends StatelessWidget {
  const PlusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GsColors.canvas2,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: GsColors.brassDark,
            surfaceTintColor: GsColors.brassDark,
            foregroundColor: Colors.white,
            elevation: 0,
            expandedHeight: 240,
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [GsColors.brassDark, GsColors.brass],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: GsSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'GHAR SE PLUS',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: GsSpacing.sm),
                        const Text(
                          'Festival-ready,\nevery time.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            height: 1.05,
                          ),
                        ),
                        const SizedBox(height: GsSpacing.sm),
                        Text(
                          'Just '
                          '${formatRupees(BusinessTerms.plusYearlyInr)} for a '
                          'whole year of home-cooked perks.',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.92),
                            fontSize: GsType.sm,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: GsSpacing.lg),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverList.list(
            children: const [
              SizedBox(height: GsSpacing.md),
              _BenefitCard(
                emoji: '🚚',
                title: 'Free delivery on every order',
                sub: 'No more delivery fees on any maker in Sirsi. '
                    'Pay only for the food.',
              ),
              _BenefitCard(
                emoji: '🪔',
                title: 'Early festival access',
                sub: 'Pre-book Ganesh, Diwali and Ugadi hampers '
                    'before they open to everyone else.',
              ),
              _BenefitCard(
                emoji: '⚡',
                title: 'Priority refunds',
                sub: 'Refunds in 6 hours instead of 24 if anything '
                    'is wrong with your order.',
              ),
              _BenefitCard(
                emoji: '🎁',
                title: 'Plus-only hampers',
                sub: 'Curated boxes from your favourite makers, '
                    'reserved for members only.',
              ),
              _BenefitCard(
                emoji: '👋',
                title: 'Priority maker chat',
                sub: 'Makers see your messages first during '
                    'festival rush.',
              ),
              SizedBox(height: GsSpacing.lg),
              _SocialProof(),
              SizedBox(height: GsSpacing.lg),
              _FaqBlock(),
              SizedBox(height: 110),
            ],
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          decoration: const BoxDecoration(
            color: GsColors.canvas,
            border:
                Border(top: BorderSide(color: GsColors.line, width: 1.5)),
          ),
          padding: const EdgeInsets.all(GsSpacing.md),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    formatRupees(BusinessTerms.plusYearlyInr),
                    style: const TextStyle(
                      color: GsColors.ink,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      height: 1.1,
                    ),
                  ),
                  const Text(
                    'per year · auto-renew off',
                    style: TextStyle(
                      color: GsColors.ink2,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: GsSpacing.md),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: GsColors.brassDark,
                    minimumSize:
                        const Size.fromHeight(GsSpacing.primaryTap),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(GsRadius.md),
                    ),
                    textStyle: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w900),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Plus checkout coming in Phase 6 — '
                          'will reuse the payment-method picker.',
                        ),
                      ),
                    );
                  },
                  child: const Text('Join Plus'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BenefitCard extends StatelessWidget {
  const _BenefitCard({
    required this.emoji,
    required this.title,
    required this.sub,
  });
  final String emoji;
  final String title;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: GsSpacing.lg, vertical: 6),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.lg),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: GsColors.brassLight,
              borderRadius: BorderRadius.circular(GsRadius.md),
            ),
            alignment: Alignment.center,
            child: Text(emoji, style: const TextStyle(fontSize: 26)),
          ),
          const SizedBox(width: GsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: GsColors.ink,
                    fontSize: GsType.md,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  sub,
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: GsType.sm,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialProof extends StatelessWidget {
  const _SocialProof();
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      padding: const EdgeInsets.all(GsSpacing.lg),
      decoration: BoxDecoration(
        color: GsColors.ink,
        borderRadius: BorderRadius.circular(GsRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.format_quote, color: GsColors.brass, size: 28),
            ],
          ),
          const SizedBox(height: GsSpacing.sm),
          Text(
            'Ordered three Diwali hampers and a karanji box this year. '
            'Plus paid for itself on the second order.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.92),
              fontSize: GsType.md,
              fontWeight: FontWeight.w700,
              height: 1.5,
            ),
          ),
          const SizedBox(height: GsSpacing.md),
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: GsColors.brass,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Text(
                  'GS',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: GsSpacing.sm),
              const Expanded(
                child: Text(
                  'Geetha S. · Hosakeri, Plus member since Aug 2025',
                  style: TextStyle(
                    color: GsColors.brassLight,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FaqBlock extends StatelessWidget {
  const _FaqBlock();
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Common questions',
            style: TextStyle(
              color: GsColors.ink,
              fontSize: GsType.lg,
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: GsSpacing.sm),
          _Faq(
            q: 'Will it auto-renew?',
            a: 'No. Plus is a one-time yearly purchase. You will get a '
                'reminder before it expires.',
          ),
          _Faq(
            q: 'Can I cancel and get a refund?',
            a: 'You can cancel within 7 days of joining for a full refund, '
                'as long as you have not redeemed Plus-only perks yet.',
          ),
          _Faq(
            q: 'Does Plus apply across Sirsi only?',
            a: 'Yes. Plus covers our launch market today. Kumta, Honnavar '
                'and others will be added as we expand.',
          ),
        ],
      ),
    );
  }
}

class _Faq extends StatelessWidget {
  const _Faq({required this.q, required this.a});
  final String q;
  final String a;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(GsSpacing.md),
      decoration: BoxDecoration(
        color: GsColors.canvas,
        borderRadius: BorderRadius.circular(GsRadius.md),
        border: Border.all(color: GsColors.line, width: 1.5),
      ),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(top: 4),
        shape: const Border(),
        title: Text(
          q,
          style: const TextStyle(
            color: GsColors.ink,
            fontSize: GsType.sm,
            fontWeight: FontWeight.w900,
          ),
        ),
        iconColor: GsColors.ink2,
        collapsedIconColor: GsColors.ink2,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              a,
              style: const TextStyle(
                color: GsColors.ink2,
                fontSize: GsType.sm,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
