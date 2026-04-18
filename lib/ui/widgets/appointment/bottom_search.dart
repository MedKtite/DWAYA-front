import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/ui/widgets/common/custom_text_field.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
// Data
// ---------------------------------------------------------------------------

const _specialties = [
  'Toutes les spécialités',
  'Généraliste',
  'Cardiologue',
  'Dermatologue',
  'Pédiatre',
  'Gynécologue',
  'Ophtalmologue',
  'Orthopédiste',
  'Neurologue',
  'Psychiatre',
  'Endocrinologue',
];

const _cities = [
  'Toutes les villes',
  'Casablanca',
  'Rabat',
  'Marrakech',
  'Fès',
  'Tanger',
  'Agadir',
  'Meknès',
  'Oujda',
  'Kenitra',
];

const _districts = [
  'Tous les quartiers',
  'Ain Sebaa',
  'Hay Hassani',
  'Maarif',
  'Anfa',
  'Sidi Maarouf',
  'Derb Sultan',
  'Bourgogne',
  'Centre-Ville',
];

enum DoctorAvailability { aujourdhui, demain, disponibleMaintenant }

extension DoctorAvailabilityLabel on DoctorAvailability {
  String get label {
    switch (this) {
      case DoctorAvailability.aujourdhui:
        return "Aujourd'hui";
      case DoctorAvailability.demain:
        return 'Demain';
      case DoctorAvailability.disponibleMaintenant:
        return 'Disponible maintenant';
    }
  }
}

// ---------------------------------------------------------------------------
// Filter model returned to caller
// ---------------------------------------------------------------------------

class DoctorFilters {
  final String? specialty;
  final String? nameQuery;
  final String? cityRegion;
  final String? region;

  const DoctorFilters({
    this.specialty,
    this.nameQuery,
    this.cityRegion,
    this.region,
  });

  bool get isEmpty =>
      specialty == null &&
      (nameQuery == null || nameQuery!.isEmpty) &&
      cityRegion == null &&
      region == null;
}

// ---------------------------------------------------------------------------
// Entry point
// ---------------------------------------------------------------------------

Future<DoctorFilters?> showDoctorFilterSheet(
  BuildContext context, {
  required AppThemeMode themeMode,
  DoctorFilters? initialFilters,
}) {
  return showModalBottomSheet<DoctorFilters>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _DoctorFilterSheet(
      themeMode: themeMode,
      initialFilters: initialFilters ?? const DoctorFilters(),
    ),
  );
}

// ---------------------------------------------------------------------------
// Sheet widget
// ---------------------------------------------------------------------------

class _DoctorFilterSheet extends StatefulWidget {
  final AppThemeMode themeMode;
  final DoctorFilters initialFilters;

  const _DoctorFilterSheet({
    required this.themeMode,
    required this.initialFilters,
  });

  @override
  State<_DoctorFilterSheet> createState() => _DoctorFilterSheetState();
}

class _DoctorFilterSheetState extends State<_DoctorFilterSheet> {
  // ValueNotifiers drive DropdownButton2's valueListenable
  late final ValueNotifier<String> _specialtyNotifier;
  late final ValueNotifier<String> _cityNotifier;
  late final ValueNotifier<String> _districtNotifier;

  DoctorAvailability? _availability;
  late final TextEditingController _nameController;

  AppThemeMode get _t => widget.themeMode;

  @override
  void initState() {
    super.initState();
    _specialtyNotifier = ValueNotifier(
      widget.initialFilters.specialty ?? _specialties.first,
    );
    _cityNotifier = ValueNotifier(
      widget.initialFilters.cityRegion ?? _cities.first,
    );
    _districtNotifier = ValueNotifier(
      widget.initialFilters.region ?? _districts.first,
    );
    _availability = DoctorAvailability.aujourdhui;
    _nameController =
        TextEditingController(text: widget.initialFilters.nameQuery ?? '');
  }

  @override
  void dispose() {
    _specialtyNotifier.dispose();
    _cityNotifier.dispose();
    _districtNotifier.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _reset() {
    _specialtyNotifier.value = _specialties.first;
    _cityNotifier.value = _cities.first;
    _districtNotifier.value = _districts.first;
    _nameController.clear();
    setState(() => _availability = DoctorAvailability.aujourdhui);
  }

  void _apply() {
    Navigator.pop(
      context,
      DoctorFilters(
        specialty: _specialtyNotifier.value == _specialties.first
            ? null
            : _specialtyNotifier.value,
        nameQuery: _nameController.text.trim().isEmpty
            ? null
            : _nameController.text.trim(),
        cityRegion: _cityNotifier.value == _cities.first
            ? null
            : _cityNotifier.value,
        region: _districtNotifier.value == _districts.first
            ? null
            : _districtNotifier.value,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final bg = _t.popUpBackgroundColor;
    final textPrimary = _t.headerTitleColor;
    final textSecondary = _t.secondaryTextColor;
    final borderCol = _t.borderColor;

    final maxHeight = MediaQuery.of(context).size.height * 0.60;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 4),
              child: Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: borderCol,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
            // Header
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                  'Filtres',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                  ),
                  GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                    color: _t.backgroundColor,
                    borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                    Icons.close,
                    size: 18,
                    color: textSecondary,
                    ),
                  ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            Expanded(
              child: ListView(

                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                children: [
                  // ── Specialty ───────────────────────────────────────────
                  _SectionLabel(label: 'Spécialité', color: textSecondary),
                  const SizedBox(height: 8),
                  _StyledDropdown(
                    items: _specialties,
                    valueNotifier: _specialtyNotifier,
                    themeMode: _t,
                  ),

                  const SizedBox(height: 20),

                  // ── Name search ─────────────────────────────────────────
                  _SectionLabel(
                      label: 'Nom du médecin', color: textSecondary),
                  const SizedBox(height: 8),
                  CustomTextField(
                    hintText: 'Dr. Nom Prénom',
                    showBorder: false,
                    color: const Color(0xFFF9FAFB),
                    controller: _nameController,
                    keyboardType: TextInputType.name,
                  ),

                  const SizedBox(height: 20),

                  // ── City + district ─────────────────────────────────────
                  _SectionLabel(label: 'Localisation', color: textSecondary),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _StyledDropdown(
                          items: _cities,
                          valueNotifier: _cityNotifier,
                          themeMode: _t,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StyledDropdown(
                          items: _districts,
                          valueNotifier: _districtNotifier,
                          themeMode: _t,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ── Availability ────────────────────────────────────────
                  _SectionLabel(
                      label: 'Disponibilité', color: textSecondary),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: DoctorAvailability.values.map((av) {
                      final selected = _availability == av;
                      return GestureDetector(
                        onTap: () => setState(
                          () => _availability = selected ? null : av,
                        ),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.primary
                                : const Color(0xFFF9FAFB),
                            borderRadius: BorderRadius.circular(100),
                            
                          ),
                          child: Text(
                            av.label,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: selected
                                  ? Colors.white
                                  : _t.secondaryTextColor,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),

            // ── Action buttons ────────────────────────────────────────────
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        
                        onPressed: _reset,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: textPrimary,
                          side: BorderSide(color: borderCol, width: 1),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          'Réinitialiser',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: _apply,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          'Appliquer',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// DropdownButton2 field (v3 API: valueListenable + DropdownItem)
// ---------------------------------------------------------------------------

class _StyledDropdown extends StatelessWidget {
  final List<String> items;
  final ValueNotifier<String> valueNotifier;
  final AppThemeMode themeMode;

  const _StyledDropdown({
    required this.items,
    required this.valueNotifier,
    required this.themeMode,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButton2<String>(
      isExpanded: true,
      valueListenable: valueNotifier,
      onChanged: (v) {
        if (v != null) valueNotifier.value = v;
      },
      items: items
          .map(
            (e) => DropdownItem<String>(
              value: e,
              height: 44,
              child: Text(
                e,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: themeMode.headerTitleColor,
                ),
              ),
            ),
          )
          .toList(),
      buttonStyleData: ButtonStyleData(
        height: 45,
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(12),
          // border: Border.all(color: themeMode.borderColor),
        ),
      ),
      iconStyleData: IconStyleData(
        icon: Icon(
          Icons.keyboard_arrow_down_rounded,
          color: themeMode.secondaryTextColor,
          size: 20,
        ),
        iconSize: 20,
      ),
      dropdownStyleData: DropdownStyleData(
        maxHeight: 240,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: themeMode.popUpBackgroundColor,
        ),
        scrollbarTheme: ScrollbarThemeData(
          radius: const Radius.circular(40),
          thickness: WidgetStateProperty.all(6),
          thumbVisibility: WidgetStateProperty.all(true),
        ),
      ),
      menuItemStyleData: const MenuItemStyleData(
        padding: EdgeInsets.symmetric(horizontal: 14),
      ),
      underline: const SizedBox.shrink(),
    );
  }
}

// ---------------------------------------------------------------------------
// Section label
// ---------------------------------------------------------------------------

class _SectionLabel extends StatelessWidget {
  final String label;
  final Color color;

  const _SectionLabel({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
       fontWeight: FontWeight.w600,
        color: color,
      ),
    );
  }
}
