/// LocalizedString — every user-visible string in `lib/content/` uses this
/// shape. Mirrors the web's `{ en, kn?, hi? }` object.
///
/// English is required, Kannada/Hindi optional. `pick()` falls back to en
/// for any missing translation, so partial localisation never blanks the UI.
///
/// We keep this hand-rolled (rather than going straight to ARB files) so
/// content modules read like data files. Strings shipped through Flutter's
/// real localisation pipeline (date formats, currency, plurals) still go
/// through ARB — this is for content authoring.
class LocalizedString {
  const LocalizedString({required this.en, this.kn, this.hi});

  final String en;
  final String? kn;
  final String? hi;

  String pick([AppLocale locale = AppLocale.en]) {
    switch (locale) {
      case AppLocale.en:
        return en;
      case AppLocale.kn:
        return kn ?? en;
      case AppLocale.hi:
        return hi ?? en;
    }
  }
}

enum AppLocale { en, kn, hi }
