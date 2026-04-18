import 'dart:io';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:dwaya/models/specialty/specialty_model.dart';
import 'package:dwaya/providers/auth_provider.dart';
import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/ui/widgets/common/custom_app_bar.dart';
import 'package:dwaya/ui/widgets/common/custom_text_field.dart';
import 'package:dwaya/utils/snackbar_utils.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';

class DoctorScreen extends ConsumerStatefulWidget {
  const DoctorScreen({super.key});

  @override
  ConsumerState<DoctorScreen> createState() => _DoctorScreenState();
}

class _DoctorScreenState extends ConsumerState<DoctorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _businessNameController = TextEditingController();
  final _licenseController = TextEditingController();
  final _experienceController = TextEditingController();
  final _consultationFeeController = TextEditingController();
  final _bioController = TextEditingController();
  final _streetController = TextEditingController();
  final _cityController = TextEditingController();

  // Spécialité
  SpecialtyModel? _selectedSpecialty;

  // Map
  final _mapController = MapController();
  LatLng _cameraPosition = const LatLng(33.5731, -7.5898); // Casablanca default
  bool _isGeocodingAddress = false;
  bool _isLoadingLocation = false;

  // Photos
  final List<File> _imageFiles = [];
  final _picker = ImagePicker();

  @override
  void dispose() {
    _businessNameController.dispose();
    _licenseController.dispose();
    _experienceController.dispose();
    _consultationFeeController.dispose();
    _bioController.dispose();
    _streetController.dispose();
    _cityController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  // ── Location ──────────────────────────────────────────────────────────────

  Future<void> _getCurrentLocation() async {
    setState(() => _isLoadingLocation = true);
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        return;
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );
      final latLng = LatLng(position.latitude, position.longitude);
      _mapController.move(latLng, 15);
      setState(() => _cameraPosition = latLng);
      await _geocodePosition(latLng);
    } finally {
      setState(() => _isLoadingLocation = false);
    }
  }

  Future<void> _geocodePosition(LatLng latLng) async {
    setState(() => _isGeocodingAddress = true);
    try {
      final placemarks = await placemarkFromCoordinates(
        latLng.latitude,
        latLng.longitude,
      );
      if (placemarks.isNotEmpty) {
        final p = placemarks.first;
        setState(() {
          _streetController.text =
              [p.street, p.subLocality].where((e) => e != null && e.isNotEmpty).join(', ');
          _cityController.text =
              [p.locality, p.country].where((e) => e != null && e.isNotEmpty).join(', ');
        });
      }
    } catch (_) {
      // geocoding unavailable — user can type manually
    } finally {
      setState(() => _isGeocodingAddress = false);
    }
  }

  // ── Photo ─────────────────────────────────────────────────────────────────

  Future<void> _pickImage(ImageSource source) async {
    final picked = await _picker.pickImage(source: source, imageQuality: 80);
    if (picked != null) {
      setState(() => _imageFiles.add(File(picked.path)));
    }
  }

  void _showImageSourceSheet() {
    final themeMode = ref.read(themeModeProvider);
    showModalBottomSheet(
      context: context,
      backgroundColor: themeMode.cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: themeMode.borderColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: Icon(Icons.photo_library_outlined, color: themeMode.primaryTextColor),
              title: Text('Galerie', style: TextStyle(color: themeMode.primaryTextColor)),
              onTap: () { Navigator.pop(context); _pickImage(ImageSource.gallery); },
            ),
            ListTile(
              leading: Icon(Icons.camera_alt_outlined, color: themeMode.primaryTextColor),
              title: Text('Caméra', style: TextStyle(color: themeMode.primaryTextColor)),
              onTap: () { Navigator.pop(context); _pickImage(ImageSource.camera); },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  // ── Submit ────────────────────────────────────────────────────────────────

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();

    try {
      ref.read(authProvider.notifier).setDoctorProfile(
        specialty: _selectedSpecialty!.name,
        experienceYears: int.parse(_experienceController.text.trim()),
        consultationFee: double.parse(_consultationFeeController.text.trim()),
        bio: _bioController.text.trim(),
        streetAddress: _streetController.text.trim(),
        cityRegion: _cityController.text.trim(),
        latitude: _cameraPosition.latitude,
        longitude: _cameraPosition.longitude,
      );
      await ref.read(authProvider.notifier).registerDoctorProfile();
      if (mounted) context.go('/home');
    } catch (e) {
      if (mounted) showGlobalErrorMessage(e.toString().replaceAll('Exception: ', ''));
    }
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final textScale = ref.watch(textSizeProvider).scaleFactor;
    final tt = CustomTextTheme.build(themeMode.isDark, textScale);

    return Scaffold(
      appBar: CustomAppBar(
        titleText: 'Création de compte',
        centerTitle: true,
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        onLeadingPressed: () => context.go('/role'),
      ),
      extendBodyBehindAppBar: true,
      body: DecoratedBox(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight - 40),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: themeMode.cardColor,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: themeMode.borderColor.withValues(alpha: 0.15),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: themeMode.shadowColor,
                                blurRadius: 32,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Step bar
                                Row(
                                  children: [
                                    _buildStepDot(isActive: true),
                                    const SizedBox(width: 4),
                                    _buildStepDot(isActive: true),
                                    const SizedBox(width: 4),
                                    _buildStepDot(isActive: true),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                Text('Médecin', style: tt.headlineMedium),
                                const SizedBox(height: 8),
                                Text(
                                  'Rejoignez notre communauté pour vous connecter avec les patients',
                                  style: tt.bodyMedium?.copyWith(color: themeMode.secondaryTextColor),
                                ),
                                const SizedBox(height: 24),

                                _buildLabel("Nom du médecin ou du cabinet", tt, themeMode),
                                CustomTextField(
                                  hintText: 'Dr. Jean Dupont',
                                  controller: _businessNameController,
                                  keyboardType: TextInputType.name,
                                  validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
                                ),
                                const SizedBox(height: 16),

                                _buildLabel('Spécialité médicale', tt, themeMode),
                                DropdownSearch<SpecialtyModel>(
                                  items: (filter, _) => SpecialtyModel.all,
                                  selectedItem: _selectedSpecialty,
                                  itemAsString: (s) => s.name,
                                  compareFn: (a, b) => a.id == b.id,
                                  onChanged: (v) => setState(() => _selectedSpecialty = v),
                                  validator: (_) => _selectedSpecialty == null ? 'Veuillez choisir une spécialité' : null,
                                  popupProps: PopupProps.menu(
                                    showSearchBox: true,
                                    searchDelay: const Duration(milliseconds: 100),
                                    fit: FlexFit.loose,
                                    constraints: const BoxConstraints(maxHeight: 300),
                                    menuProps: MenuProps(
                                      backgroundColor: themeMode.cardColor,
                                      elevation: 8,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    searchFieldProps: TextFieldProps(
                                      decoration: InputDecoration(
                                        hintText: 'Rechercher une spécialité...',
                                        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          color: themeMode.secondaryTextColor.withOpacity(0.5),
                                        ),
                                        border: InputBorder.none,
                                        enabledBorder: InputBorder.none,
                                        focusedBorder: InputBorder.none,
                                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      ),
                                    ),
                                    itemBuilder: (context, specialty, isDisabled, isSelected) {
                                      return Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? themeMode.primaryTextColor.withOpacity(0.1)
                                              : Colors.transparent,
                                        ),
                                        child: Text(
                                          specialty.name,
                                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                            color: themeMode.secondaryTextColor,
                                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  dropdownBuilder: (context, selectedItem) {
                                    return Text(
                                      selectedItem?.name ?? 'Sélectionner une spécialité',
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: selectedItem != null
                                            ? themeMode.secondaryTextColor
                                            : themeMode.secondaryTextColor.withOpacity(0.5),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    );
                                  },
                                  suffixProps: const DropdownSuffixProps(
                                    dropdownButtonProps: DropdownButtonProps(),
                                  ),
                                  decoratorProps: DropDownDecoratorProps(
                                    decoration: InputDecoration(
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide: BorderSide(color: themeMode.borderColor),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide: BorderSide(color: themeMode.borderColor),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide: BorderSide(color: themeMode.primaryTextColor, width: 1.5),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide: BorderSide(color: themeMode.errorColor),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide: BorderSide(color: themeMode.errorColor, width: 1.5),
                                      ),
                                      filled: true,
                                      fillColor: themeMode.cardColor,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),

                                _buildLabel('Numéro de licence', tt, themeMode),
                                CustomTextField(
                                  hintText: '123456-MD',
                                  controller: _licenseController,
                                  keyboardType: TextInputType.text,
                                  validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
                                ),
                                const SizedBox(height: 16),

                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _buildLabel("Années d'expérience", tt, themeMode),
                                          CustomTextField(
                                            hintText: '10',
                                            controller: _experienceController,
                                            keyboardType: TextInputType.number,
                                            validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _buildLabel('Tarif consultation', tt, themeMode),
                                          CustomTextField(
                                            hintText: '150',
                                            controller: _consultationFeeController,
                                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                            validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                _buildLabel('Biographie', tt, themeMode),
                                CustomTextField(
                                  hintText: 'Décrivez votre parcours et votre expertise...',
                                  controller: _bioController,
                                  keyboardType: TextInputType.multiline,
                                  maxLines: 3,
                                  validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
                                ),
                                const SizedBox(height: 16),

                                // ── Map ───────────────────────────────────
                                _buildLabel('Adresse du cabinet', tt, themeMode),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: SizedBox(
                                    height: 120,
                                    child: Stack(
                                      children: [
                                        FlutterMap(
                                          mapController: _mapController,
                                          options: MapOptions(
                                            initialCenter: _cameraPosition,
                                            initialZoom: 15,
                                            onPositionChanged: (camera, hasGesture) {
                                              if (hasGesture) {
                                                _cameraPosition = camera.center;
                                                _geocodePosition(_cameraPosition);
                                              }
                                            },
                                          ),
                                          children: [
                                            TileLayer(
                                              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                              userAgentPackageName: 'com.dwaya.app',
                                            ),
                                          ],
                                        ),
                                        // Fixed center pin
                                        const Align(
                                          alignment: Alignment.center,
                                          child: Padding(
                                            padding: EdgeInsets.only(bottom: 20),
                                            child: Icon(
                                              Icons.location_on,
                                              color: AppColors.error,
                                              size: 40,
                                            ),
                                          ),
                                        ),
                                        // My location button
                                        Positioned(
                                          top: 8, right: 8,
                                          child: GestureDetector(
                                            onTap: _getCurrentLocation,
                                            child: Container(
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                color: themeMode.cardColor,
                                                shape: BoxShape.circle,
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: themeMode.shadowColor,
                                                    blurRadius: 8,
                                                  ),
                                                ],
                                              ),
                                              child: _isLoadingLocation
                                                  ? SizedBox(
                                                      width: 18, height: 18,
                                                      child: CircularProgressIndicator(
                                                        strokeWidth: 2,
                                                        color: AppColors.primary,
                                                      ),
                                                    )
                                                  : Icon(
                                                      Icons.my_location,
                                                      size: 18,
                                                      color: AppColors.primary,
                                                    ),
                                            ),
                                          ),
                                        ),
                                        // Geocoding indicator
                                        if (_isGeocodingAddress)
                                          Positioned(
                                            bottom: 8, left: 0, right: 0,
                                            child: Center(
                                              child: Container(
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 12, vertical: 6),
                                                decoration: BoxDecoration(
                                                  color: themeMode.cardColor.withValues(alpha: 0.9),
                                                  borderRadius: BorderRadius.circular(20),
                                                ),
                                                child: Text(
                                                  'Recherche de l\'adresse...',
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    color: themeMode.secondaryTextColor,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Faites glisser la carte pour positionner votre cabinet',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: themeMode.secondaryTextColor,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                CustomTextField(
                                  hintText: '123 Boulevard Mohammed V',
                                  controller: _streetController,
                                  keyboardType: TextInputType.streetAddress,
                                ),
                                const SizedBox(height: 8),
                                CustomTextField(
                                  hintText: 'Casablanca, Maroc 2450',
                                  controller: _cityController,
                                  keyboardType: TextInputType.streetAddress,
                                ),
                                const SizedBox(height: 16),

                                // ── Photos ────────────────────────────────
                                RichText(
                                  text: TextSpan(
                                    text: 'Photos du cabinet ',
                                    style: tt.bodyMedium?.copyWith(
                                      color: themeMode.headerTitleColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: '(optionnel)',
                                        style: TextStyle(
                                          color: themeMode.secondaryTextColor,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 8),
                                _buildImageGrid(themeMode),
                                const SizedBox(height: 32),

                                SizedBox(
                                  width: double.infinity,
                                  height: 48,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20)),
                                      backgroundColor: themeMode.buttonColorBackground,
                                      foregroundColor: themeMode.buttonColorForeground,
                                    ),
                                    onPressed: _submitForm,
                                    child: const Text(
                                      'Continuer',
                                      style: TextStyle(
                                          fontSize: 16, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),

                                Center(
                                  child: RichText(
                                    textAlign: TextAlign.center,
                                    text: TextSpan(
                                      text: "En créant un compte, vous acceptez nos ",
                                      style: tt.labelSmall?.copyWith(
                                          color: themeMode.secondaryTextColor,
                                          fontSize: 10),
                                      children: [
                                        TextSpan(
                                          text: "Conditions d'utilisation",
                                          style: TextStyle(color: AppColors.primary),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {},
                                        ),
                                        const TextSpan(text: " et notre "),
                                        TextSpan(
                                          text: "Politique de confidentialité",
                                          style: TextStyle(color: AppColors.primary),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {},
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageGrid(AppThemeMode themeMode) {
    const double size = 90;
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        ..._imageFiles.asMap().entries.map((entry) {
          final index = entry.key;
          final file = entry.value;
          return Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.file(
                  file,
                  width: size,
                  height: size,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 4,
                right: 4,
                child: GestureDetector(
                  onTap: () => setState(() => _imageFiles.removeAt(index)),
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.close, size: 14, color: Colors.white),
                  ),
                ),
              ),
            ],
          );
        }),
        GestureDetector(
          onTap: _showImageSourceSheet,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: themeMode.backgroundColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: themeMode.borderColor, width: 1.5),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add, size: 28, color: themeMode.secondaryTextColor),
                const SizedBox(height: 4),
                Text(
                  'Ajouter',
                  style: TextStyle(fontSize: 11, color: themeMode.secondaryTextColor),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStepDot({required bool isActive}) {
    return Container(
      width: 24,
      height: 4,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : AppColors.primary.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildLabel(String text, TextTheme tt, AppThemeMode themeMode) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: tt.bodyMedium?.copyWith(
            color: themeMode.headerTitleColor, fontWeight: FontWeight.w600),
      ),
    );
  }
}