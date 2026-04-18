import 'package:dwaya/models/user/user_model.dart';
import 'package:dwaya/providers/state/auth_state.dart';
import 'package:dwaya/services/backend/auth_service.dart';
import 'package:dwaya/utils/configs/dio_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(ref.watch(dioProvider));
});

class AuthNotifier extends Notifier<UserModel?> {
  AuthData authData = const AuthData();
  double _latitude = 0.0;
  double _longitude = 0.0;

  @override
  UserModel? build() => null;

  void setRole(String role) => authData = authData.copyWith(role: role);

  void setDoctorProfile({
    required String specialty,
    required int experienceYears,
    required double consultationFee,
    required String bio,
    required String streetAddress,
    required String cityRegion,
    required double latitude,
    required double longitude,
  }) {
    _latitude = latitude;
    _longitude = longitude;
    authData = authData.copyWith(
      specialty: specialty,
      experienceYears: experienceYears,
      consultationFee: consultationFee,
      bio: bio,
      addressStreet: streetAddress,
      cityState: cityRegion,
    );
  }

  void setPharmacyProfile({
    required String storeName,
    required String licenseNumber,
    required String operatingHours,
    required bool is247,
    required bool isOnGuard,
    required String addressStreet,
    required String cityState,
  }) => authData = authData.copyWith(
        storeName: storeName,
        licenseNumber: licenseNumber,
        operatingHours: operatingHours,
        is247: is247,
        isOnGuard: isOnGuard,
        addressStreet: addressStreet,
        cityState: cityState,
      );

  void resetAuthData() => authData = const AuthData();

  Future<void> login(String email, String password) async {
    state = await ref.read(authServiceProvider).login(email, password);
  }

  // Refresh Token
  Future<void> refreshToken() async {
    await ref.read(authServiceProvider).refreshToken();
  }

  Future<void> register(
    String firstName, String lastName, String email,
    String phone, String password, String role,
  ) async {
    await ref.read(authServiceProvider).register(
          firstName, lastName, email, phone, password, role,
        );
    state = null;
  }

  Future<void> googleSignIn(String idToken) async {
    state = await ref.read(authServiceProvider).googleSignIn(idToken);
  }

  Future<void> logout() async {
    await ref.read(authServiceProvider).logout().catchError((_) {});
    state = null;
  }

  Future<void> registerDoctorProfile() async {
    await ref.read(authServiceProvider).registerDoctorProfile(
          specialty: authData.specialty,
          experienceYears: authData.experienceYears,
          consultationFee: authData.consultationFee,
          bio: authData.bio,
          streetAddress: authData.addressStreet,
          cityRegion: authData.cityState,
          latitude: _latitude,
          longitude: _longitude,
        );
    state = state?.copyWith(isProfileCompleted: true);
  }

  Future<void> registerPharmacyProfile() async {
    await ref.read(authServiceProvider).registerPharmacyProfile(
          storeName: authData.storeName,
          licenseNumber: authData.licenseNumber,
          operatingHours: authData.operatingHours,
          is247: authData.is247,
          isOnGuard: authData.isOnGuard,
          addressStreet: authData.addressStreet,
          cityState: authData.cityState,
        );
    state = state?.copyWith(isProfileCompleted: true);
  }
}

final authProvider = NotifierProvider<AuthNotifier, UserModel?>(AuthNotifier.new);