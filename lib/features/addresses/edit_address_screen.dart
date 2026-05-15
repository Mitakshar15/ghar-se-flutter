import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/address_repository.dart';
import 'package:gharse_mobile/domain/address.dart';
import 'package:gharse_mobile/services/location_service.dart';
import 'package:go_router/go_router.dart';

/// EditAddressScreen — create-or-update an Address.
///
/// `addressId` null → create flow; non-null → edit flow.
class EditAddressScreen extends ConsumerStatefulWidget {
  const EditAddressScreen({this.addressId, super.key});
  final String? addressId;

  @override
  ConsumerState<EditAddressScreen> createState() =>
      _EditAddressScreenState();
}

class _EditAddressScreenState extends ConsumerState<EditAddressScreen> {
  final _formKey = GlobalKey<FormState>();
  final _label = TextEditingController();
  final _line1 = TextEditingController();
  final _line2 = TextEditingController();
  final _city = TextEditingController(text: 'Sirsi');
  final _pin = TextEditingController(text: '581401');
  final _landmark = TextEditingController();
  String _iconName = 'home';
  bool _loading = false;
  bool _saving = false;
  double? _lat;
  double? _lng;

  bool get _isEdit => widget.addressId != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) unawaited(_hydrate());
  }

  Future<void> _hydrate() async {
    setState(() => _loading = true);
    final all = await ref.read(addressRepositoryProvider).fetchAll();
    final addr = all.firstWhere(
      (a) => a.id == widget.addressId,
      orElse: () => const Address(
        id: '',
        label: '',
        line1: '',
        city: '',
        pin: '',
      ),
    );
    if (!mounted) return;
    setState(() {
      _label.text = addr.label;
      _line1.text = addr.line1;
      _line2.text = addr.line2;
      _city.text = addr.city.isEmpty ? 'Sirsi' : addr.city;
      _pin.text = addr.pin.isEmpty ? '581401' : addr.pin;
      _landmark.text = addr.landmark;
      _iconName = addr.iconName.isEmpty ? 'home' : addr.iconName;
      _lat = addr.lat;
      _lng = addr.lng;
      _loading = false;
    });
  }

  @override
  void dispose() {
    _label.dispose();
    _line1.dispose();
    _line2.dispose();
    _city.dispose();
    _pin.dispose();
    _landmark.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: GsColors.ink),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go(GsRoutes.addresses),
        ),
        title: Text(
          _isEdit ? 'Edit address' : 'New address',
          style: const TextStyle(
            color: GsColors.ink,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: GsColors.line, height: 1, thickness: 1),
        ),
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: GsColors.green),
            )
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                    GsSpacing.lg, GsSpacing.md, GsSpacing.lg, 24),
                children: [
                  const _SectionLabel('Save as'),
                  const SizedBox(height: GsSpacing.sm),
                  _IconPicker(
                    selected: _iconName,
                    onChange: (v) => setState(() => _iconName = v),
                  ),
                  const SizedBox(height: GsSpacing.md),
                  _Field(
                    label: 'Label',
                    hint: "Home / Mom's place / Office",
                    controller: _label,
                    autofocus: !_isEdit,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  _Field(
                    label: 'Address line 1',
                    hint: 'House / flat / shop number, street',
                    controller: _line1,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  _Field(
                    label: 'Area / sub-locality',
                    hint: 'Hosakeri, Marikamba Nagar…',
                    controller: _line2,
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: _Field(
                          label: 'City',
                          hint: 'Sirsi',
                          controller: _city,
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Required'
                              : null,
                        ),
                      ),
                      const SizedBox(width: GsSpacing.sm),
                      Expanded(
                        flex: 2,
                        child: _Field(
                          label: 'PIN',
                          hint: '581401',
                          controller: _pin,
                          keyboardType: TextInputType.number,
                          maxLength: 6,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
                              return 'Required';
                            }
                            if (v.length != 6) return '6 digits';
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  _Field(
                    label: 'Landmark (optional)',
                    hint: 'Near Marikamba temple lane',
                    controller: _landmark,
                  ),
                ],
              ),
            ),
      bottomNavigationBar: _loading
          ? null
          : SafeArea(
              top: false,
              child: Container(
                decoration: const BoxDecoration(
                  color: GsColors.canvas,
                  border: Border(
                    top: BorderSide(color: GsColors.line, width: 1.5),
                  ),
                ),
                padding: const EdgeInsets.all(GsSpacing.md),
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: GsColors.green,
                    minimumSize:
                        const Size.fromHeight(GsSpacing.primaryTap),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(GsRadius.md),
                    ),
                    textStyle: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w900),
                  ),
                  onPressed: _saving ? null : _save,
                  child: _saving
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : Text(_isEdit ? 'Update address' : 'Save address'),
                ),
              ),
            ),
    );
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);

    var lat = _lat;
    var lng = _lng;

    // If we don't have a pin yet (user typed the address rather than
    // pinning it on the map), try to look one up. Hard 6-second cap on
    // the lookup — a hung geocode service must never block the save
    // itself. Address still saves without coordinates if the lookup
    // times out or fails.
    if (lat == null || lng == null) {
      final query = [
        _line1.text.trim(),
        _line2.text.trim(),
        _city.text.trim(),
        _pin.text.trim(),
      ].where((s) => s.isNotEmpty).join(', ');
      try {
        final hits = await ref
            .read(locationServiceProvider)
            .forwardGeocode(query)
            .timeout(const Duration(seconds: 6));
        if (hits.isNotEmpty) {
          lat = hits.first.latLng.latitude;
          lng = hits.first.latLng.longitude;
        }
      } on Object {
        // Swallow — address still saves without coordinates.
      }
    }

    final addr = Address(
      id: widget.addressId ?? '',
      label: _label.text.trim(),
      line1: _line1.text.trim(),
      line2: _line2.text.trim(),
      city: _city.text.trim(),
      pin: _pin.text.trim(),
      landmark: _landmark.text.trim(),
      lat: lat,
      lng: lng,
      iconName: _iconName,
    );
    await ref.read(addressRepositoryProvider).upsert(addr);
    ref.invalidate(addressesProvider);
    if (!mounted) return;
    // Reset spinner before navigating so the button can't be stuck in
    // "Saving…" if go_router can't pop (e.g. when this screen was
    // reached via `go` from the map picker).
    setState(() => _saving = false);
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(GsRoutes.addresses);
    }
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);
  final String label;
  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: const TextStyle(
        color: GsColors.ink2,
        fontSize: 10,
        fontWeight: FontWeight.w900,
        letterSpacing: 1.2,
      ),
    );
  }
}

class _IconPicker extends StatelessWidget {
  const _IconPicker({required this.selected, required this.onChange});
  final String selected;
  final ValueChanged<String> onChange;

  static const _options = <(String, IconData, String)>[
    ('home', Icons.home_outlined, 'Home'),
    ('work', Icons.work_outline, 'Work'),
    ('heart', Icons.favorite_border, 'Loved'),
    ('place', Icons.place_outlined, 'Other'),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final (key, icon, label) in _options) ...[
          Expanded(
            child: GestureDetector(
              onTap: () => onChange(key),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: GsSpacing.sm),
                decoration: BoxDecoration(
                  color: selected == key
                      ? GsColors.green
                      : GsColors.canvas,
                  borderRadius: BorderRadius.circular(GsRadius.md),
                  border: Border.all(
                    color: selected == key
                        ? GsColors.green
                        : GsColors.line,
                    width: 1.5,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      icon,
                      color: selected == key
                          ? Colors.white
                          : GsColors.ink2,
                      size: 20,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      label,
                      style: TextStyle(
                        color: selected == key
                            ? Colors.white
                            : GsColors.ink2,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (key != _options.last.$1) const SizedBox(width: GsSpacing.sm),
        ],
      ],
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType,
    this.inputFormatters,
    this.validator,
    this.maxLength,
    this.autofocus = false,
  });
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final int? maxLength;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: GsSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionLabel(label),
          const SizedBox(height: 4),
          TextFormField(
            controller: controller,
            autofocus: autofocus,
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            maxLength: maxLength,
            validator: validator,
            style: const TextStyle(
              color: GsColors.ink,
              fontSize: GsType.md,
              fontWeight: FontWeight.w700,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                color: GsColors.ink3,
                fontSize: GsType.sm,
              ),
              counterText: '',
              filled: true,
              fillColor: GsColors.canvas,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: GsSpacing.md, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(GsRadius.md),
                borderSide:
                    const BorderSide(color: GsColors.line, width: 1.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(GsRadius.md),
                borderSide:
                    const BorderSide(color: GsColors.line, width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(GsRadius.md),
                borderSide:
                    const BorderSide(color: GsColors.green, width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(GsRadius.md),
                borderSide: const BorderSide(color: GsColors.danger),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
