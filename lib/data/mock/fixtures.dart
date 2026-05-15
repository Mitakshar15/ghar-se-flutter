import 'package:gharse_mobile/domain/address.dart';
import 'package:gharse_mobile/domain/capacity.dart';
import 'package:gharse_mobile/domain/cart_line.dart';
import 'package:gharse_mobile/domain/category.dart';
import 'package:gharse_mobile/domain/earnings.dart';
import 'package:gharse_mobile/domain/festival.dart';
import 'package:gharse_mobile/domain/hamper.dart';
import 'package:gharse_mobile/domain/home_pill_address.dart';
import 'package:gharse_mobile/domain/item.dart';
import 'package:gharse_mobile/domain/maker.dart';
import 'package:gharse_mobile/domain/maker_card.dart';
import 'package:gharse_mobile/domain/maker_order.dart';
import 'package:gharse_mobile/domain/maker_profile.dart';
import 'package:gharse_mobile/domain/notification.dart';
import 'package:gharse_mobile/domain/order.dart';
import 'package:gharse_mobile/domain/payment_method.dart';
import 'package:gharse_mobile/domain/review.dart';

/// Mock fixtures — mirror of `gharse-web/src/mocks/fixtures.ts`.
/// Edit the canonical maker data here when the web fixtures change.

// ---------------------------------------------------------------------------
// Auth subject — the user once they sign in.
// ---------------------------------------------------------------------------

const mockMaker = Maker(
  id: 'm1',
  name: "Sushma's Kitchen",
  owner: 'Sushma Bhat',
  initials: 'SB',
  phone: '+91 98765 43210',
  email: 'sushma.bhat@gharse.in',
  location: 'Hosakeri, Sirsi',
  rating: 4.9,
  reviews: 127,
  yearsActive: 8,
  verified: true,
);

// ---------------------------------------------------------------------------
// Location-picker saved addresses.
// ---------------------------------------------------------------------------

const mockSavedAddresses = <MockSavedAddress>[
  MockSavedAddress(
    id: 'home',
    iconName: 'home',
    label: 'Home',
    sub: 'No. 24, Hosakeri 4th cross, Sirsi',
  ),
  MockSavedAddress(
    id: 'moms',
    iconName: 'heart',
    label: "Mom's place",
    sub: 'Marikamba Nagar, Sirsi 581401',
  ),
];

class MockSavedAddress {
  const MockSavedAddress({
    required this.id,
    required this.iconName,
    required this.label,
    required this.sub,
  });
  final String id;
  final String iconName;
  final String label;
  final String sub;
}

// ---------------------------------------------------------------------------
// Home-feed: categories, festivals, makers, hampers, items.
// ---------------------------------------------------------------------------

const mockCategories = <Category>[
  Category(slug: 'sweets', label: 'Festival Sweets', emoji: '🍯', swatchHex: 'FFF6E5'),
  Category(slug: 'snacks', label: 'Snacks', emoji: '🥨', swatchHex: 'FFE8D6'),
  Category(slug: 'pickles', label: 'Pickles', emoji: '🥒', swatchHex: 'FFE0E0'),
  Category(slug: 'ghee', label: 'Ghee & dairy', emoji: '🟡', swatchHex: 'FFF8E1'),
  Category(slug: 'hampers', label: 'Hampers', emoji: '🎁', swatchHex: 'E8F3F0'),
  Category(slug: 'spices', label: 'Masalas', emoji: '🌶️', swatchHex: 'FCE8E5'),
  Category(slug: 'crafts', label: 'Crafts', emoji: '🧺', swatchHex: 'E0EFFF'),
];

/// Festival fixtures. Dates are intentionally absolute (ISO) so the
/// countdown logic is testable. When the year rolls, refresh these.
final mockFestivals = <Festival>[
  Festival(
    id: 'ganesh-chaturthi',
    name: 'Ganesh Chaturthi',
    date: DateTime(2026, 9, 6),
    emoji: '🪔',
    itemCount: 18,
    kickerHex: 'F25F0C',
  ),
  Festival(
    id: 'naga-panchami',
    name: 'Naga Panchami',
    date: DateTime(2026, 7, 28),
    emoji: '🐍',
    itemCount: 4,
    kickerHex: 'C8A04D',
  ),
  Festival(
    id: 'deepavali',
    name: 'Deepavali',
    date: DateTime(2026, 11, 8),
    emoji: '🎆',
    itemCount: 12,
    kickerHex: 'D14906',
  ),
  Festival(
    id: 'ugadi',
    name: 'Ugadi',
    date: DateTime(2027, 3, 28),
    emoji: '🌿',
    itemCount: 6,
    kickerHex: '147A66',
  ),
];

const mockFeaturedMakers = <MakerCard>[
  MakerCard(
    id: 'm1',
    name: "Sushma's Kitchen",
    owner: 'Sushma Bhat',
    locality: 'Hosakeri',
    distanceKm: 1.2,
    rating: 4.9,
    reviews: 127,
    speciality: 'Festival sweets · Holige, kayi modaka',
    leadTimeDays: 3,
    bannerEmoji: '🪔',
    bannerHex: 'FFF0E5',
    verified: true,
    offerPct: 20,
    offerLabel: 'on Ganesh Chaturthi pre-orders',
    promoted: true,
    tags: ['Festival ready', 'Bestseller', 'A+ Hygiene'],
  ),
  MakerCard(
    id: 'm2',
    name: 'Lakshmi Hegde Pickles',
    owner: 'Lakshmi Hegde',
    locality: 'Marikamba Nagar',
    distanceKm: 1.8,
    rating: 4.8,
    reviews: 84,
    speciality: 'Mango, lemon, mixed veg pickles · 1kg jars',
    leadTimeDays: 2,
    bannerEmoji: '🥒',
    bannerHex: 'FFE0E0',
    verified: true,
    tags: ['Within 2 km', 'A+ Hygiene'],
  ),
  MakerCard(
    id: 'm3',
    name: 'Vidya Joshi Ghee',
    owner: 'Vidya Joshi',
    locality: 'Bisalakoppa',
    distanceKm: 3.4,
    rating: 4.9,
    reviews: 62,
    speciality: 'Hand-churned cow ghee · ₹650/500ml',
    leadTimeDays: 4,
    bannerEmoji: '🟡',
    bannerHex: 'FFF8E1',
    verified: true,
    offerPct: 10,
    offerLabel: 'first order',
    tags: ['Bestseller'],
  ),
  MakerCard(
    id: 'm4',
    name: 'Anita Naik Crisps',
    owner: 'Anita Naik',
    locality: 'Banavasi Road',
    distanceKm: 2.6,
    rating: 4.7,
    reviews: 41,
    speciality: 'Chakli, kodbale, ribbon pakoda',
    leadTimeDays: 2,
    bannerEmoji: '🥨',
    bannerHex: 'FFE8D6',
    verified: true,
    tags: ['Within 2 km', 'A+ Hygiene'],
  ),
];

const mockHampers = <Hamper>[
  Hamper(
    id: 'h1',
    name: 'Festive Welcome Box',
    priceInr: 460,
    itemCount: 2,
    makerCount: 2,
    emoji: '🎁',
    swatchHex: 'E8F3F0',
  ),
  Hamper(
    id: 'h2',
    name: 'Ganesh Pooja Hamper',
    priceInr: 1250,
    oldPriceInr: 1450,
    itemCount: 4,
    makerCount: 3,
    emoji: '🪔',
    swatchHex: 'FFF0E5',
    tag: 'Festival Special',
  ),
  Hamper(
    id: 'h3',
    name: 'Sweet & Snack Sampler',
    priceInr: 1850,
    oldPriceInr: 2200,
    itemCount: 5,
    makerCount: 3,
    emoji: '🍯',
    swatchHex: 'FFF6E5',
    tag: 'Bestseller',
  ),
  Hamper(
    id: 'h4',
    name: 'Deepavali Premium Box',
    priceInr: 2400,
    oldPriceInr: 2700,
    itemCount: 6,
    makerCount: 4,
    emoji: '🎆',
    swatchHex: 'FAF3E0',
    tag: 'Limited',
  ),
];

const mockTrendingItems = <Item>[
  Item(
    id: 'i1',
    makerId: 'm1',
    name: 'Karanji',
    priceInr: 35,
    unitLabel: 'per piece',
    leadTimeDays: 4,
    emoji: '🥟',
    swatchHex: 'FFF0E5',
    veg: true,
    soldThisMonth: 142,
  ),
  Item(
    id: 'i2',
    makerId: 'm1',
    name: 'Holige',
    priceInr: 40,
    unitLabel: 'per piece',
    leadTimeDays: 3,
    emoji: '🫓',
    swatchHex: 'FFF6E5',
    veg: true,
    soldThisMonth: 98,
  ),
  Item(
    id: 'i3',
    makerId: 'm4',
    name: 'Chakli',
    priceInr: 450,
    unitLabel: '/ kg',
    leadTimeDays: 3,
    emoji: '🥨',
    swatchHex: 'FFE8D6',
    veg: true,
    soldThisMonth: 56,
  ),
  Item(
    id: 'i4',
    makerId: 'm1',
    name: 'Kayi Modaka',
    priceInr: 45,
    unitLabel: 'per piece',
    leadTimeDays: 5,
    emoji: '🥥',
    swatchHex: 'E8F3F0',
    veg: true,
    soldThisMonth: 64,
  ),
];

// ---------------------------------------------------------------------------
// Cart badge — temporary fixture for the home tab icon until a real cart
// repository lands. Replace once Phase 3 (cart + checkout) ships.
// ---------------------------------------------------------------------------

const mockCartItemCount = 2;

// ---------------------------------------------------------------------------
// Full maker profiles (for the Maker detail screen).
// ---------------------------------------------------------------------------

const mockMakerProfiles = <String, MakerProfile>{
  'm1': MakerProfile(
    id: 'm1',
    name: "Sushma's Kitchen",
    owner: 'Sushma Bhat',
    bio: 'Eight years of festival sweets from my Hosakeri home. '
        'My amma taught me holige; I add a Havyaka spice mix nobody else does. '
        'Only real ghee, only fresh coconut, only my hands.',
    locality: 'Hosakeri, Sirsi',
    distanceKm: 1.2,
    rating: 4.9,
    reviews: 127,
    yearsActive: 8,
    fssaiNumber: '12345600002345',
    hygieneGrade: 'A+',
    bannerEmoji: '🪔',
    bannerHex: 'FFF0E5',
    verified: true,
    monthlyCapacity: 220,
    leadTimeDays: 3,
    acceptsCustomOrders: true,
    specialities: ['Holige', 'Kayi modaka', 'Karanji', 'Rava laddu'],
    galleryEmojis: ['🪔', '🥟', '🫓', '🥥', '🍯'],
  ),
  'm2': MakerProfile(
    id: 'm2',
    name: 'Lakshmi Hegde Pickles',
    owner: 'Lakshmi Hegde',
    bio: 'Mango, lemon, mixed-veg pickles — sun-dried on my terrace in '
        'Marikamba Nagar. Family recipe, no preservatives, no shortcuts.',
    locality: 'Marikamba Nagar, Sirsi',
    distanceKm: 1.8,
    rating: 4.8,
    reviews: 84,
    yearsActive: 12,
    fssaiNumber: '12345600003344',
    hygieneGrade: 'A+',
    bannerEmoji: '🥒',
    bannerHex: 'FFE0E0',
    verified: true,
    monthlyCapacity: 60,
    leadTimeDays: 2,
    specialities: ['Mango pickle', 'Lemon pickle', 'Mixed-veg pickle'],
    galleryEmojis: ['🥒', '🍋', '🌶️'],
  ),
  'm3': MakerProfile(
    id: 'm3',
    name: 'Vidya Joshi Ghee',
    owner: 'Vidya Joshi',
    bio: 'Hand-churned cow ghee from Bisalakoppa, made from my own herd. '
        'Bilona method, copper vessel, slow flame. No shortcuts, no blending.',
    locality: 'Bisalakoppa, Sirsi',
    distanceKm: 3.4,
    rating: 4.9,
    reviews: 62,
    yearsActive: 6,
    fssaiNumber: '12345600004421',
    hygieneGrade: 'A+',
    bannerEmoji: '🟡',
    bannerHex: 'FFF8E1',
    verified: true,
    monthlyCapacity: 80,
    leadTimeDays: 4,
    specialities: ['A2 cow ghee', 'Cultured ghee', 'Bilona ghee'],
    galleryEmojis: ['🟡', '🐄'],
  ),
  'm4': MakerProfile(
    id: 'm4',
    name: 'Anita Naik Crisps',
    owner: 'Anita Naik',
    bio: 'Chakli, kodbale, ribbon pakoda — three generations of crispy '
        'know-how from Banavasi Road. We fry in small batches every morning.',
    locality: 'Banavasi Road, Sirsi',
    distanceKm: 2.6,
    rating: 4.7,
    reviews: 41,
    yearsActive: 5,
    fssaiNumber: '12345600005512',
    hygieneGrade: 'A+',
    bannerEmoji: '🥨',
    bannerHex: 'FFE8D6',
    verified: true,
    monthlyCapacity: 150,
    leadTimeDays: 2,
    specialities: ['Chakli', 'Kodbale', 'Ribbon pakoda'],
    galleryEmojis: ['🥨', '🌀', '🥯'],
  ),
};

// ---------------------------------------------------------------------------
// Items per maker.
// ---------------------------------------------------------------------------

const mockItemsByMaker = <String, List<Item>>{
  'm1': <Item>[
    Item(
      id: 'i1',
      makerId: 'm1',
      name: 'Karanji',
      priceInr: 35,
      unitLabel: 'per piece',
      leadTimeDays: 4,
      emoji: '🥟',
      swatchHex: 'FFF0E5',
      veg: true,
      soldThisMonth: 142,
      tags: ['Bestseller'],
    ),
    Item(
      id: 'i2',
      makerId: 'm1',
      name: 'Holige',
      priceInr: 40,
      unitLabel: 'per piece',
      leadTimeDays: 3,
      emoji: '🫓',
      swatchHex: 'FFF6E5',
      veg: true,
      soldThisMonth: 98,
    ),
    Item(
      id: 'i4',
      makerId: 'm1',
      name: 'Kayi Modaka',
      priceInr: 45,
      unitLabel: 'per piece',
      leadTimeDays: 5,
      emoji: '🥥',
      swatchHex: 'E8F3F0',
      veg: true,
      soldThisMonth: 64,
      tags: ['Festival ready'],
    ),
    Item(
      id: 'i5',
      makerId: 'm1',
      name: 'Rava Laddu',
      priceInr: 32,
      unitLabel: 'per piece',
      leadTimeDays: 2,
      emoji: '🟡',
      swatchHex: 'FFF8E1',
      veg: true,
      soldThisMonth: 76,
    ),
    Item(
      id: 'i6',
      makerId: 'm1',
      name: 'Mysore Pak',
      priceInr: 380,
      unitLabel: '/ 250g',
      leadTimeDays: 4,
      emoji: '🟫',
      swatchHex: 'FFE8D6',
      veg: true,
      paused: true,
    ),
  ],
  'm2': <Item>[
    Item(
      id: 'i7',
      makerId: 'm2',
      name: 'Mango Pickle',
      priceInr: 320,
      unitLabel: '/ 500g jar',
      leadTimeDays: 2,
      emoji: '🥭',
      swatchHex: 'FFE0E0',
      veg: true,
      soldThisMonth: 38,
      tags: ['Bestseller'],
    ),
    Item(
      id: 'i8',
      makerId: 'm2',
      name: 'Lemon Pickle',
      priceInr: 280,
      unitLabel: '/ 500g jar',
      leadTimeDays: 2,
      emoji: '🍋',
      swatchHex: 'FFF8E1',
      veg: true,
      soldThisMonth: 22,
    ),
    Item(
      id: 'i9',
      makerId: 'm2',
      name: 'Mixed Veg Pickle',
      priceInr: 350,
      unitLabel: '/ 500g jar',
      leadTimeDays: 3,
      emoji: '🥒',
      swatchHex: 'E8F3F0',
      veg: true,
      soldThisMonth: 14,
    ),
  ],
  'm3': <Item>[
    Item(
      id: 'i10',
      makerId: 'm3',
      name: 'A2 Cow Ghee',
      priceInr: 650,
      unitLabel: '/ 500ml',
      leadTimeDays: 4,
      emoji: '🟡',
      swatchHex: 'FFF8E1',
      veg: true,
      soldThisMonth: 28,
      tags: ['Bestseller', 'A+ Hygiene'],
    ),
    Item(
      id: 'i11',
      makerId: 'm3',
      name: 'Cultured Ghee',
      priceInr: 750,
      unitLabel: '/ 500ml',
      leadTimeDays: 5,
      emoji: '🟡',
      swatchHex: 'FAF3E0',
      veg: true,
      soldThisMonth: 12,
    ),
  ],
  'm4': <Item>[
    Item(
      id: 'i3',
      makerId: 'm4',
      name: 'Chakli',
      priceInr: 450,
      unitLabel: '/ kg',
      leadTimeDays: 3,
      emoji: '🥨',
      swatchHex: 'FFE8D6',
      veg: true,
      soldThisMonth: 56,
      tags: ['Bestseller'],
    ),
    Item(
      id: 'i12',
      makerId: 'm4',
      name: 'Kodbale',
      priceInr: 400,
      unitLabel: '/ kg',
      leadTimeDays: 3,
      emoji: '🌀',
      swatchHex: 'FFE8D6',
      veg: true,
      soldThisMonth: 21,
    ),
    Item(
      id: 'i13',
      makerId: 'm4',
      name: 'Ribbon Pakoda',
      priceInr: 380,
      unitLabel: '/ kg',
      leadTimeDays: 2,
      emoji: '🥯',
      swatchHex: 'FFF0E5',
      veg: true,
      soldThisMonth: 18,
    ),
  ],
};

// ---------------------------------------------------------------------------
// Reviews per maker.
// ---------------------------------------------------------------------------

const mockReviewsByMaker = <String, List<Review>>{
  'm1': <Review>[
    Review(
      id: 'r1',
      makerId: 'm1',
      author: 'Pradeep K.',
      rating: 5,
      body: 'Holige was exactly like my ajji used to make. Six pieces gone '
          'in one evening. Packaging was hot, sealed, tamper-evident — '
          'Sushma aunty does it right.',
      daysAgo: 3,
      helpfulCount: 12,
      itemReference: 'Holige',
    ),
    Review(
      id: 'r2',
      makerId: 'm1',
      author: 'Anjali R.',
      rating: 5,
      body: 'Ordered modaka for Ganesh Chaturthi. Delivered on the morning '
          'of the pooja, fresh, beautifully arranged. Will order again.',
      daysAgo: 11,
      helpfulCount: 8,
      itemReference: 'Kayi Modaka',
    ),
    Review(
      id: 'r3',
      makerId: 'm1',
      author: 'Mitakshar',
      rating: 4,
      body: 'Karanji was very good — sweetness was perfect, not over-soaked '
          'in ghee. Half a star off because two pieces were slightly cracked.',
      daysAgo: 20,
      helpfulCount: 3,
      itemReference: 'Karanji',
    ),
  ],
  'm2': <Review>[
    Review(
      id: 'r4',
      makerId: 'm2',
      author: 'Geetha S.',
      rating: 5,
      body: 'Lakshmi akka knows pickles. Lasted three months in our house, '
          'flavours kept getting deeper. Top of my list for next Sankranti.',
      daysAgo: 7,
      helpfulCount: 14,
      itemReference: 'Mango Pickle',
    ),
    Review(
      id: 'r5',
      makerId: 'm2',
      author: 'Suresh M.',
      rating: 5,
      body: 'Mixed veg was a hit at home. Spice level was just right — not '
          'overpowering. Jar was very well sealed.',
      daysAgo: 18,
      helpfulCount: 6,
      itemReference: 'Mixed Veg Pickle',
    ),
  ],
  'm3': <Review>[
    Review(
      id: 'r6',
      makerId: 'm3',
      author: 'Lakshmi B.',
      rating: 5,
      body: 'Pure A2 ghee, you can smell the difference. Amma used to make '
          "ghee like this when I was small. We've ordered four bottles since.",
      daysAgo: 12,
      helpfulCount: 19,
      itemReference: 'A2 Cow Ghee',
    ),
  ],
  'm4': <Review>[
    Review(
      id: 'r7',
      makerId: 'm4',
      author: 'Vinay G.',
      rating: 5,
      body: "Anita aunty's chakli is the crunchiest I have had since I "
          'left Sirsi for Bangalore. So glad someone is making this properly.',
      daysAgo: 4,
      helpfulCount: 9,
      itemReference: 'Chakli',
    ),
  ],
};

// ---------------------------------------------------------------------------
// Home location pill — what we show as the user's current delivery address.
// In Phase 2.5 this becomes whatever the location screen selected.
// ---------------------------------------------------------------------------

const mockHomeAddress = HomePillAddress(
  shortLine: 'Hosakeri 4th cross',
  longLine: 'Hosakeri 4th cross, Sirsi 581401',
);

// ---------------------------------------------------------------------------
// Buyer saved addresses (full Address objects) — used by /checkout and the
// Account → Addresses screen.
// ---------------------------------------------------------------------------

const mockAddresses = <Address>[
  Address(
    id: 'addr-home',
    label: 'Home',
    line1: 'No. 24, 4th cross',
    line2: 'Hosakeri',
    city: 'Sirsi',
    pin: '581401',
    landmark: 'Near Marikamba temple lane',
    iconName: 'home',
  ),
  Address(
    id: 'addr-moms',
    label: "Mom's place",
    line1: 'Plot 18, Marikamba Nagar',
    city: 'Sirsi',
    pin: '581401',
    landmark: 'Opposite the old post office',
    iconName: 'heart',
  ),
];

// ---------------------------------------------------------------------------
// Saved payment methods.
// ---------------------------------------------------------------------------

const mockPaymentMethods = <PaymentMethod>[
  PaymentMethod(
    id: 'pm-upi-gpay',
    kind: PaymentMethodKind.upi,
    displayName: 'Google Pay',
    subtitle: 'mitakshar@oksbi',
    isDefault: true,
  ),
  PaymentMethod(
    id: 'pm-card-hdfc',
    kind: PaymentMethodKind.card,
    displayName: 'HDFC Debit',
    subtitle: 'Mitakshar B',
    lastFour: '4521',
  ),
  PaymentMethod(
    id: 'pm-cod',
    kind: PaymentMethodKind.cod,
    displayName: 'Cash on delivery',
    subtitle: 'Pay when your order arrives',
  ),
];

// ---------------------------------------------------------------------------
// Orders — a mix of active + delivered so the Orders tab has content from
// first render. IDs use the canonical GS#### prefix.
// ---------------------------------------------------------------------------

final mockOrders = <Order>[
  Order(
    id: 'GS1042',
    status: OrderStatus.preparing,
    escrow: EscrowState.held,
    makerId: 'm1',
    makerName: "Sushma's Kitchen",
    lines: const [
      CartLine(
        itemId: 'i1',
        makerId: 'm1',
        makerName: "Sushma's Kitchen",
        name: 'Karanji',
        priceInr: 35,
        unitLabel: 'per piece',
        emoji: '🥟',
        swatchHex: 'FFF0E5',
        leadTimeDays: 4,
        quantity: 12,
      ),
      CartLine(
        itemId: 'i4',
        makerId: 'm1',
        makerName: "Sushma's Kitchen",
        name: 'Kayi Modaka',
        priceInr: 45,
        unitLabel: 'per piece',
        emoji: '🥥',
        swatchHex: 'E8F3F0',
        leadTimeDays: 5,
        quantity: 8,
      ),
    ],
    address: mockAddresses.first,
    subtotalInr: 780,
    platformFeeInr: 10,
    totalInr: 790,
    placedAt: DateTime(2026, 5, 12, 18, 42),
    etaDate: DateTime(2026, 5, 16, 11),
  ),
  Order(
    id: 'GS1037',
    status: OrderStatus.outForDelivery,
    escrow: EscrowState.held,
    makerId: 'm2',
    makerName: 'Lakshmi Hegde Pickles',
    lines: const [
      CartLine(
        itemId: 'i7',
        makerId: 'm2',
        makerName: 'Lakshmi Hegde Pickles',
        name: 'Mango Pickle',
        priceInr: 320,
        unitLabel: '/ 500g jar',
        emoji: '🥭',
        swatchHex: 'FFE0E0',
        leadTimeDays: 2,
        quantity: 2,
      ),
    ],
    address: mockAddresses.first,
    subtotalInr: 640,
    platformFeeInr: 10,
    totalInr: 650,
    placedAt: DateTime(2026, 5, 13, 10, 15),
    etaDate: DateTime(2026, 5, 14, 17),
  ),
  Order(
    id: 'GS0998',
    status: OrderStatus.delivered,
    escrow: EscrowState.releasedToMaker,
    makerId: 'm3',
    makerName: 'Vidya Joshi Ghee',
    lines: const [
      CartLine(
        itemId: 'i10',
        makerId: 'm3',
        makerName: 'Vidya Joshi Ghee',
        name: 'A2 Cow Ghee',
        priceInr: 650,
        unitLabel: '/ 500ml',
        emoji: '🟡',
        swatchHex: 'FFF8E1',
        leadTimeDays: 4,
        quantity: 1,
      ),
    ],
    address: mockAddresses.first,
    subtotalInr: 650,
    platformFeeInr: 10,
    totalInr: 660,
    placedAt: DateTime(2026, 4, 28, 9, 10),
    etaDate: DateTime(2026, 5, 2, 11),
    deliveredAt: DateTime(2026, 5, 2, 10, 35),
  ),
  Order(
    id: 'GS0974',
    status: OrderStatus.delivered,
    escrow: EscrowState.releasedToMaker,
    makerId: 'm4',
    makerName: 'Anita Naik Crisps',
    lines: const [
      CartLine(
        itemId: 'i3',
        makerId: 'm4',
        makerName: 'Anita Naik Crisps',
        name: 'Chakli',
        priceInr: 450,
        unitLabel: '/ kg',
        emoji: '🥨',
        swatchHex: 'FFE8D6',
        leadTimeDays: 3,
        quantity: 1,
      ),
    ],
    address: mockAddresses[1],
    subtotalInr: 450,
    platformFeeInr: 10,
    totalInr: 460,
    placedAt: DateTime(2026, 4, 18, 14),
    etaDate: DateTime(2026, 4, 21, 12),
    deliveredAt: DateTime(2026, 4, 21, 11, 50),
    rated: true,
  ),
];

// ---------------------------------------------------------------------------
// Maker-side fixtures (Sushma's kitchen POV).
//
// `mockMakerOrders` is the inbox Sushma sees. Each row mirrors a buyer
// order but stripped of buyer phone — only display name + initials.
// ---------------------------------------------------------------------------

final mockMakerOrders = <MakerOrder>[
  MakerOrder(
    id: 'GS1042',
    status: MakerOrderStatus.preparing,
    buyerDisplayName: 'Mitakshar',
    buyerInitials: 'MB',
    lines: const [
      CartLine(
        itemId: 'i1',
        makerId: 'm1',
        makerName: "Sushma's Kitchen",
        name: 'Karanji',
        priceInr: 35,
        unitLabel: 'per piece',
        emoji: '🥟',
        swatchHex: 'FFF0E5',
        leadTimeDays: 4,
        quantity: 12,
      ),
      CartLine(
        itemId: 'i4',
        makerId: 'm1',
        makerName: "Sushma's Kitchen",
        name: 'Kayi Modaka',
        priceInr: 45,
        unitLabel: 'per piece',
        emoji: '🥥',
        swatchHex: 'E8F3F0',
        leadTimeDays: 5,
        quantity: 8,
      ),
    ],
    address: mockAddresses[0],
    subtotalInr: 780,
    makerPayoutInr: 718, // 780 minus 8% commission
    placedAt: DateTime(2026, 5, 12, 18, 42),
    dueBy: DateTime(2026, 5, 16, 11),
    note: 'Need it by 11 am for the pooja please.',
  ),
  MakerOrder(
    id: 'GS1108',
    status: MakerOrderStatus.newOrder,
    buyerDisplayName: 'Pradeep K.',
    buyerInitials: 'PK',
    lines: const [
      CartLine(
        itemId: 'i2',
        makerId: 'm1',
        makerName: "Sushma's Kitchen",
        name: 'Holige',
        priceInr: 40,
        unitLabel: 'per piece',
        emoji: '🫓',
        swatchHex: 'FFF6E5',
        leadTimeDays: 3,
        quantity: 10,
      ),
    ],
    address: const Address(
      id: 'addr-buyer-pradeep',
      label: 'Home',
      line1: 'No. 12, 2nd cross',
      line2: 'Hosakeri',
      city: 'Sirsi',
      pin: '581401',
    ),
    subtotalInr: 400,
    makerPayoutInr: 368,
    placedAt: DateTime(2026, 5, 14, 9, 15),
    dueBy: DateTime(2026, 5, 17, 18),
  ),
  MakerOrder(
    id: 'GS1109',
    status: MakerOrderStatus.newOrder,
    buyerDisplayName: 'Anjali R.',
    buyerInitials: 'AR',
    lines: const [
      CartLine(
        itemId: 'i5',
        makerId: 'm1',
        makerName: "Sushma's Kitchen",
        name: 'Rava Laddu',
        priceInr: 32,
        unitLabel: 'per piece',
        emoji: '🟡',
        swatchHex: 'FFF8E1',
        leadTimeDays: 2,
        quantity: 15,
      ),
    ],
    address: const Address(
      id: 'addr-buyer-anjali',
      label: 'Office',
      line1: 'Bisalakoppa Road',
      city: 'Sirsi',
      pin: '581401',
    ),
    subtotalInr: 480,
    makerPayoutInr: 442,
    placedAt: DateTime(2026, 5, 14, 10, 5),
    dueBy: DateTime(2026, 5, 16, 16),
  ),
  MakerOrder(
    id: 'GS1101',
    status: MakerOrderStatus.ready,
    buyerDisplayName: 'Geetha S.',
    buyerInitials: 'GS',
    lines: const [
      CartLine(
        itemId: 'i4',
        makerId: 'm1',
        makerName: "Sushma's Kitchen",
        name: 'Kayi Modaka',
        priceInr: 45,
        unitLabel: 'per piece',
        emoji: '🥥',
        swatchHex: 'E8F3F0',
        leadTimeDays: 5,
        quantity: 12,
      ),
    ],
    address: const Address(
      id: 'addr-buyer-geetha',
      label: 'Home',
      line1: 'Marikamba Nagar',
      city: 'Sirsi',
      pin: '581401',
    ),
    subtotalInr: 540,
    makerPayoutInr: 497,
    placedAt: DateTime(2026, 5, 13, 16),
    dueBy: DateTime(2026, 5, 15, 12),
  ),
  MakerOrder(
    id: 'GS1099',
    status: MakerOrderStatus.completed,
    buyerDisplayName: 'Suresh M.',
    buyerInitials: 'SM',
    lines: const [
      CartLine(
        itemId: 'i1',
        makerId: 'm1',
        makerName: "Sushma's Kitchen",
        name: 'Karanji',
        priceInr: 35,
        unitLabel: 'per piece',
        emoji: '🥟',
        swatchHex: 'FFF0E5',
        leadTimeDays: 4,
        quantity: 20,
      ),
    ],
    address: const Address(
      id: 'addr-buyer-suresh',
      label: 'Home',
      line1: 'Banavasi Road',
      city: 'Sirsi',
      pin: '581401',
    ),
    subtotalInr: 700,
    makerPayoutInr: 644,
    placedAt: DateTime(2026, 5, 8, 19),
    dueBy: DateTime(2026, 5, 12, 11),
  ),
];

// ---------------------------------------------------------------------------
// Earnings overview for Sushma. Numbers chosen to land in the ₹15K–50K
// monthly band the business plan calls out.
// ---------------------------------------------------------------------------

final mockEarnings = EarningsOverview(
  today: const EarningsPeriod(
    label: 'Today',
    grossInr: 880,
    commissionInr: 70,
    payoutInr: 810,
    orderCount: 3,
  ),
  week: const EarningsPeriod(
    label: 'This week',
    grossInr: 6420,
    commissionInr: 514,
    payoutInr: 5906,
    orderCount: 21,
  ),
  month: const EarningsPeriod(
    label: 'This month',
    grossInr: 24300,
    commissionInr: 1944,
    payoutInr: 22356,
    orderCount: 82,
  ),
  year: const EarningsPeriod(
    label: 'Year to date',
    grossInr: 95400,
    commissionInr: 7632,
    payoutInr: 87768,
    orderCount: 312,
  ),
  unsettledInr: 1430,
  recentPayouts: [
    PayoutEntry(
      id: 'po-7821',
      amountInr: 4280,
      status: PayoutStatus.settled,
      bankRef: 'IMPS · Canara ••• 4521',
      settledAt: DateTime(2026, 5, 13, 9, 45),
      orderCount: 14,
    ),
    PayoutEntry(
      id: 'po-7798',
      amountInr: 5120,
      status: PayoutStatus.settled,
      bankRef: 'IMPS · Canara ••• 4521',
      settledAt: DateTime(2026, 5, 10, 10, 12),
      orderCount: 17,
    ),
    PayoutEntry(
      id: 'po-7765',
      amountInr: 3940,
      status: PayoutStatus.settled,
      bankRef: 'IMPS · Canara ••• 4521',
      settledAt: DateTime(2026, 5, 7, 11, 5),
      orderCount: 12,
    ),
    PayoutEntry(
      id: 'po-7821-pending',
      amountInr: 1430,
      status: PayoutStatus.pending,
      bankRef: 'IMPS · Canara ••• 4521',
      settledAt: DateTime(2026, 5, 15, 9),
      orderCount: 5,
    ),
  ],
);

// ---------------------------------------------------------------------------
// Capacity calendar — sparse map keyed by date (YYYY-MM-DD).
// Anything not in the map defaults to maxOrders=12, bookedOrders=0.
// ---------------------------------------------------------------------------

final mockCapacity = <String, CapacityDay>{
  '2026-05-15': CapacityDay(
    date: DateTime(2026, 5, 15),
    maxOrders: 15,
    bookedOrders: 9,
  ),
  '2026-05-16': CapacityDay(
    date: DateTime(2026, 5, 16),
    maxOrders: 20,
    bookedOrders: 17,
    note: 'Saturday rush — kept higher capacity',
  ),
  '2026-05-17': CapacityDay(
    date: DateTime(2026, 5, 17),
    maxOrders: 0,
    bookedOrders: 0,
    closed: true,
    note: 'Off — family function',
  ),
  '2026-09-06': CapacityDay(
    date: DateTime(2026, 9, 6),
    maxOrders: 60,
    bookedOrders: 38,
    festivalId: 'ganesh-chaturthi',
    festivalEmoji: '🪔',
    note: 'Ganesh Chaturthi — extra capacity',
  ),
  '2026-09-05': CapacityDay(
    date: DateTime(2026, 9, 5),
    maxOrders: 40,
    bookedOrders: 22,
    festivalId: 'ganesh-chaturthi',
    festivalEmoji: '🪔',
    note: 'Pre-festival prep day',
  ),
  '2026-11-08': CapacityDay(
    date: DateTime(2026, 11, 8),
    maxOrders: 50,
    bookedOrders: 12,
    festivalId: 'deepavali',
    festivalEmoji: '🎆',
    note: 'Deepavali day',
  ),
};

CapacityDay capacityFor(DateTime date) {
  final key =
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  return mockCapacity[key] ??
      CapacityDay(
        date: DateTime(date.year, date.month, date.day),
        maxOrders: 12,
        bookedOrders: 0,
      );
}

// ---------------------------------------------------------------------------
// Notifications — buyer inbox. Spans today / yesterday / this-week /
// earlier so the grouping in NotificationsScreen has something to show.
// Dates are computed relative to "now" so the fixture stays current as
// you re-run the prototype.
// ---------------------------------------------------------------------------

final _now = DateTime.now();
DateTime _ago(Duration d) => _now.subtract(d);

final mockNotifications = <AppNotification>[
  // ── Today
  AppNotification(
    id: 'n-1',
    kind: NotificationKind.orderUpdate,
    title: 'Order #GS1042 is cooking now',
    body: "Sushma's Kitchen has started preparing your karanji + modaka. "
        'Ready by Sat 11 am.',
    sentAt: _ago(const Duration(hours: 2)),
    emoji: '🥟',
    deepLink: '/orders/GS1042/tracking',
    actionLabel: 'TRACK',
  ),
  AppNotification(
    id: 'n-2',
    kind: NotificationKind.makerNews,
    title: 'Vidya Joshi added cultured ghee',
    body: 'New item from a maker you ordered from. ₹750 / 500ml, '
        'ready in 5 days.',
    sentAt: _ago(const Duration(hours: 5)),
    emoji: '🟡',
    deepLink: '/makers/m3',
    actionLabel: 'OPEN',
  ),

  // ── Yesterday
  AppNotification(
    id: 'n-3',
    kind: NotificationKind.orderUpdate,
    title: 'Order #GS1037 on its way',
    body: 'Lakshmi Hegde Pickles handed your mango pickle to the rider. '
        'ETA ~4 pm.',
    sentAt: _ago(const Duration(days: 1, hours: 6)),
    read: true,
    emoji: '🥭',
    deepLink: '/orders/GS1037/tracking',
    actionLabel: 'TRACK',
  ),
  AppNotification(
    id: 'n-4',
    kind: NotificationKind.festivalReminder,
    title: 'Ganesh Chaturthi pre-orders are open',
    body: '18 items in Sirsi · book early for first-pick on Sept 6. '
        'Holige, kayi modaka, karanji ready.',
    sentAt: _ago(const Duration(days: 1, hours: 12)),
    emoji: '🪔',
    deepLink: '/festival/ganesh-chaturthi',
    actionLabel: 'BROWSE',
  ),
  AppNotification(
    id: 'n-5',
    kind: NotificationKind.payment,
    title: 'Refund processed · ₹125',
    body: 'Refund for the spoiled pickle jar landed in your Wallet.',
    sentAt: _ago(const Duration(days: 1, hours: 20)),
    emoji: '💸',
    deepLink: '/wallet',
    actionLabel: 'WALLET',
  ),

  // ── This week
  AppNotification(
    id: 'n-6',
    kind: NotificationKind.orderUpdate,
    title: 'Order #GS0998 delivered',
    body: "Vidya's A2 ghee reached you. Tap to rate her work — it helps "
        'other Sirsi families decide.',
    sentAt: _ago(const Duration(days: 3, hours: 4)),
    read: true,
    emoji: '✅',
    deepLink: '/orders/GS0998/rate',
    actionLabel: 'RATE',
  ),
  AppNotification(
    id: 'n-7',
    kind: NotificationKind.plusPromo,
    title: 'Ghar Se Plus · free delivery for ₹199/year',
    body: 'You would have saved ₹180 on the last 4 orders. Try Plus '
        '7 days free.',
    sentAt: _ago(const Duration(days: 4, hours: 9)),
    read: true,
    emoji: '✨',
    deepLink: '/plus',
    actionLabel: 'TRY',
  ),
  AppNotification(
    id: 'n-8',
    kind: NotificationKind.makerNews,
    title: 'Anita Naik · 20% off chakli today',
    body: 'Limited-time offer from a maker near Banavasi Road. '
        'Min order ₹400.',
    sentAt: _ago(const Duration(days: 5, hours: 11)),
    read: true,
    emoji: '🥨',
    deepLink: '/makers/m4',
    actionLabel: 'OPEN',
  ),

  // ── Earlier
  AppNotification(
    id: 'n-9',
    kind: NotificationKind.referral,
    title: 'Geetha S. used your invite — ₹100 credited',
    body: 'Your wallet credit landed. Invite more friends to earn ₹100 '
        'per signup.',
    sentAt: _ago(const Duration(days: 12, hours: 3)),
    read: true,
    emoji: '🤝',
    deepLink: '/refer',
    actionLabel: 'INVITE',
  ),
  AppNotification(
    id: 'n-10',
    kind: NotificationKind.orderUpdate,
    title: 'Order #GS0974 delivered',
    body: "Anita's chakli reached you on time. You rated it 5★ — thanks.",
    sentAt: _ago(const Duration(days: 14, hours: 5)),
    read: true,
    emoji: '⭐',
    deepLink: '/orders/GS0974/tracking',
  ),
  AppNotification(
    id: 'n-11',
    kind: NotificationKind.system,
    title: 'Welcome to Ghar Se',
    body: 'Pre-order home-made food from verified makers in Sirsi. '
        'Tap around — your first order earns you ₹50 off.',
    sentAt: _ago(const Duration(days: 21, hours: 2)),
    read: true,
    emoji: '🏠',
  ),
];
