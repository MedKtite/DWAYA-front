import 'package:dwaya/models/doctors/doctor_model.dart';
import 'package:dwaya/providers/appointment_provider.dart';
import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/ui/screens/appointment/doctor_details_screen.dart';
import 'package:dwaya/ui/widgets/appointment/bottom_search.dart';
import 'package:dwaya/ui/widgets/appointment/doctor_card.dart';
import 'package:dwaya/ui/widgets/common/custom_app_bar.dart';
import 'package:dwaya/ui/widgets/common/custom_navbar.dart';
import 'package:dwaya/ui/widgets/common/pagination_widget.dart';
import 'package:flutter/material.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

const _backendBase = 'http://10.0.2.2:8080';

String? _imgUrl(String? path) {
  final trimmed = path?.trim();
  if (trimmed == null || trimmed.isEmpty) return null;
  if (trimmed.startsWith('http')) return trimmed;
  if (trimmed.startsWith('/')) return '$_backendBase$trimmed';
  return '$_backendBase/$trimmed';
}

class DoctorsScreen extends ConsumerStatefulWidget {
  const DoctorsScreen({super.key});

  @override
  ConsumerState<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends ConsumerState<DoctorsScreen> {
  int _currentNavIndex = 0;
  DoctorFilters _filters = const DoctorFilters();
  Position? _userPosition;
  bool _locationLoading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _initLocation());
  }

  Future<void> _initLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        // No location — fetch without geo sort
        _fetchDoctors(0);
        setState(() => _locationLoading = false);
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
        ),
      );
      setState(() {
        _userPosition = position;
        _locationLoading = false;
      });
      _fetchDoctors(0);
    } catch (_) {
      _fetchDoctors(0);
      setState(() => _locationLoading = false);
    }
  }

  void _fetchDoctors(int page, {DoctorFilters? filters}) {
    ref.read(appointmentProvider.notifier).fetchDoctors(
          page,
          userLat: _userPosition?.latitude,
          userLng: _userPosition?.longitude,
          filters: filters ?? _filters,
        );
  }

  Future<void> _openFilterSheet(AppThemeMode themeMode) async {
    final result = await showDoctorFilterSheet(
      context,
      themeMode: themeMode,
      initialFilters: _filters,
    );
    if (result != null) {
      setState(() => _filters = result);
      _fetchDoctors(0, filters: result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final state = ref.watch(appointmentProvider);
    final doctors = state.doctors;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        titleText: 'Médecins',
        centerTitle: true,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        onLeadingPressed: () => Navigator.pop(context),
      ),
      body: Stack(
        children: [
          SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 16.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 48,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade50,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.search,
                                        color: Colors.grey.shade400, size: 22),
                                    const SizedBox(width: 12),
                                    Text(
                                      'Rechercher ici',
                                      style: TextStyle(
                                        color: Colors.grey.shade400,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            GestureDetector(
                              onTap: () => _openFilterSheet(themeMode),
                              child: Container(
                                height: 48,
                                width: 48,
                                decoration: BoxDecoration(
                                  color: _filters.isEmpty
                                      ? Colors.grey.shade50
                                      : AppColors.primary.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  Icons.tune,
                                  color: _filters.isEmpty
                                      ? Colors.black87
                                      : AppColors.primary,
                                  size: 22,
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (_userPosition != null) ...[
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Icon(Icons.my_location,
                                  size: 13,
                                  color: AppColors.primary.withOpacity(0.8)),
                              const SizedBox(width: 4),
                              Text(
                                'Triés par distance',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.primary.withOpacity(0.8),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                if (_locationLoading || (state.isLoading && doctors.isEmpty))
                  const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  )
                else ...[
                  SliverPadding(
                    padding: const EdgeInsets.only(
                        left: 20, right: 20, bottom: 8),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final doctor = doctors[index];
                          final imageLocal = _imgUrl(doctor.imageLocal);
                          final imageUrl = _imgUrl(doctor.imageUrl);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: DoctorCard(
                              name: doctor.name ?? '–',
                              specialty: doctor.specialty ?? '–',
                              address: [
                                doctor.streetAddress,
                                doctor.cityRegion
                              ]
                                  .where((e) => e != null && e.isNotEmpty)
                                  .join(', '),
                              timeStatus: doctor.consultationFee != null
                                  ? '${doctor.consultationFee!} MAD'
                                  : '',
                              imageLocal: imageLocal,
                              imageUrl: imageUrl,
                              themeMode: themeMode,
                              onBook: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DoctorDetailsScreen(
                                    doctor: DoctorModel(
                                      id: doctor.id,
                                      specialty: doctor.specialty ?? '',
                                      name: doctor.name,
                                      email: doctor.email,
                                      experienceYears: doctor.experienceYears,
                                      consultationFee: double.tryParse(
                                          doctor.consultationFee ?? ''),
                                      bio: doctor.bio,
                                      streetAddress: doctor.streetAddress,
                                      cityRegion: doctor.cityRegion,
                                      latitude: doctor.latitude,
                                      longitude: doctor.longitude,
                                      imageUrls: imageLocal != null
                                          ? [imageLocal]
                                          : (imageUrl != null
                                              ? [imageUrl]
                                              : null),
                                    ),
                                  ),
                                ),
                              ),
                              onChat: () {},
                            ),
                          );
                        },
                        childCount: doctors.length,
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: 20, right: 20, bottom: 100),
                      child: PaginationWidget(),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: CustomBottomNavBar(
              currentIndex: _currentNavIndex,
              onTap: (index) => setState(() => _currentNavIndex = index),
              themeMode: themeMode,
            ),
          ),
        ],
      ),
    );
  }
}