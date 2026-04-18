import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthData with _$AuthData {
  const factory AuthData({
    // ── Basic registration ──────────────────────────
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String email,
    @Default('') String phone,
    @Default('') String password,
    @Default('') String role,
    // ── Doctor profile ──────────────────────────────
    @Default('') String specialty,
    @Default(0) int experienceYears,
    @Default(0.0) double consultationFee,
    @Default('') String bio,
    // ── Pharmacy profile ────────────────────────────
    @Default('') String storeName,
    @Default('') String licenseNumber,
    @Default('') String operatingHours,
    @Default(false) bool is247,
    @Default(false) bool isOnGuard,
    @Default('') String addressStreet,
    @Default('') String cityState,
  }) = _AuthData;
}
