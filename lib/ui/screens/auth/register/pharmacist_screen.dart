import 'dart:io';

import 'package:dwaya/providers/auth_provider.dart';
import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/utils/snackbar_utils.dart';
import 'package:dwaya/ui/widgets/common/custom_app_bar.dart';
import 'package:dwaya/ui/widgets/common/custom_text_field.dart';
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

class PharmacistScreen extends ConsumerStatefulWidget {
  const PharmacistScreen({super.key});

  @override
  ConsumerState<PharmacistScreen> createState() => _PharmacistScreenState();
}

class _PharmacistScreenState extends ConsumerState<PharmacistScreen> {
  final _formKey = GlobalKey<FormState>();
  final _businessNameController = TextEditingController();
  final _licenseController = TextEditingController();
  final _operatingHoursController = TextEditingController();
  final _streetController = TextEditingController();
  final _cityController = TextEditingController();
  bool _is247 = false;
  bool _isOnGuard = false;

  // Map
  final _mapController = MapController();
  LatLng _cameraPosition = const LatLng(33.5731, -7.5898); // Casablanca default
  bool _isGeocodingAddress = false;
  bool _isLoadingLocation = false;

  // Photo
  File? _profileImage;
  final _picker = ImagePicker();

  @override
  void dispose() {
    _businessNameController.dispose();
    _licenseController.dispose();
    _operatingHoursController.dispose();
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
      setState(() => _profileImage = File(picked.path));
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
      ref.read(authProvider.notifier).setPharmacyProfile(
        storeName: _businessNameController.text.trim(),
        licenseNumber: _licenseController.text.trim(),
        operatingHours: _operatingHoursController.text.trim(),
        is247: _is247,
        isOnGuard: _isOnGuard,
        addressStreet: _streetController.text.trim(),
        cityState: _cityController.text.trim(),
      );
      await ref.read(authProvider.notifier).registerPharmacyProfile();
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
                                Text('Pharmacien', style: tt.headlineMedium),
                                const SizedBox(height: 8),
                                Text(
                                  'Rejoignez notre communauté pour vous connecter avec les patients',
                                  style: tt.bodyMedium?.copyWith(color: themeMode.secondaryTextColor),
                                ),
                                const SizedBox(height: 24),

                                _buildLabel("Nom de l'établissement", tt, themeMode),
                                CustomTextField(
                                  hintText: 'Pharmacie Centrale',
                                  controller: _businessNameController,
                                  keyboardType: TextInputType.name,
                                  validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
                                ),
                                const SizedBox(height: 16),

                                _buildLabel('Numéro de licence', tt, themeMode),
                                CustomTextField(
                                  hintText: '123456-PH',
                                  controller: _licenseController,
                                  keyboardType: TextInputType.text,
                                  validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
                                ),
                                const SizedBox(height: 16),

                                _buildLabel('Horaires d\'ouverture', tt, themeMode),
                                CustomTextField(
                                  hintText: 'Lun–Ven 08h–20h',
                                  controller: _operatingHoursController,
                                  keyboardType: TextInputType.text,
                                  validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
                                ),
                                const SizedBox(height: 12),

                                SwitchListTile(
                                  contentPadding: EdgeInsets.zero,
                                  title: Text('Ouvert 24h/24 7j/7', style: tt.bodyMedium?.copyWith(color: themeMode.headerTitleColor)),
                                  value: _is247,
                                  onChanged: (v) => setState(() => _is247 = v),
                                ),
                                SwitchListTile(
                                  contentPadding: EdgeInsets.zero,
                                  title: Text('Pharmacie de garde', style: tt.bodyMedium?.copyWith(color: themeMode.headerTitleColor)),
                                  value: _isOnGuard,
                                  onChanged: (v) => setState(() => _isOnGuard = v),
                                ),
                                const SizedBox(height: 16),

                                // ── Map ───────────────────────────────────
                                _buildLabel('Adresse de la pharmacie', tt, themeMode),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: SizedBox(
                                    height: 200,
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
                                  'Faites glisser la carte pour positionner votre pharmacie',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: themeMode.secondaryTextColor,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                CustomTextField(
                                  hintText: 'Rue / Quartier',
                                  controller: _streetController,
                                  keyboardType: TextInputType.streetAddress,
                                ),
                                const SizedBox(height: 8),
                                CustomTextField(
                                  hintText: 'Ville, Pays',
                                  controller: _cityController,
                                  keyboardType: TextInputType.streetAddress,
                                ),
                                const SizedBox(height: 16),

                                // ── Photo ─────────────────────────────────
                                RichText(
                                  text: TextSpan(
                                    text: 'Photo de profil ',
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
                                GestureDetector(
                                  onTap: _showImageSourceSheet,
                                  child: _profileImage != null
                                      ? _buildSelectedPhoto(themeMode)
                                      : _buildPhotoPlaceholder(themeMode),
                                ),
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

  Widget _buildSelectedPhoto(AppThemeMode themeMode) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.file(
            _profileImage!,
            width: double.infinity,
            height: 140,
            fit: BoxFit.cover,
          ),
        ),
        Container(
          margin: const EdgeInsets.all(8),
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: themeMode.cardColor,
            shape: BoxShape.circle,
            border: Border.all(color: themeMode.borderColor),
          ),
          child: Icon(Icons.edit_outlined, size: 16, color: themeMode.primaryTextColor),
        ),
      ],
    );
  }

  Widget _buildPhotoPlaceholder(AppThemeMode themeMode) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: themeMode.backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: themeMode.borderColor, width: 1.5),
      ),
      child: Column(
        children: [
          Icon(Icons.upload_outlined, size: 32, color: themeMode.secondaryTextColor),
          const SizedBox(height: 8),
          Text(
            'Télécharger la photo',
            style: TextStyle(
                color: themeMode.primaryTextColor, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 4),
          Text(
            'JPG ou PNG max 5MB',
            style: TextStyle(color: themeMode.secondaryTextColor, fontSize: 12),
          ),
        ],
      ),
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
