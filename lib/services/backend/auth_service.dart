

import 'package:dio/dio.dart';
import 'package:dwaya/models/user/user_model.dart';

class AuthService {
  final Dio _dio;

  AuthService(this._dio);


  Future<UserModel> login(String email, String password) async {
    final response = await _dio.post(
      '/auth/login',
      data: {'email': email, 'password': password},
    );
    return UserModel.fromJson(response.data);
  }

    Future<void> refreshToken() async {
    await _dio.post('/auth/refresh');
  }



  Future<void> register(
    String firstName, String lastName, String email,
    String phone, String password, String role,
  ) async {
    await _dio.post(
      '/auth/register',
      data: {
        'firstName': firstName, 'lastName': lastName, 'email': email,
        'phone': phone, 'password': password, 'role': role,
      },
    );
  }

  Future<UserModel> googleSignIn(String idToken) async {
    final response = await _dio.post(
      '/auth/google',
      data: {'idToken': idToken},
    );
    return UserModel.fromJson(response.data);
  }

  Future<void> logout() async => _dio.post('/api/auth/logout');


  //! Doctor Profile Registration

  Future<void> registerDoctorProfile({
    required String specialty,
    required int experienceYears,
    required double consultationFee,
    required String bio,
    required String streetAddress,
    required String cityRegion,
    required double latitude,
    required double longitude,
  }) async {
    await _dio.post(
      '/auth/doctor-profile',
      data: {
        'specialty': specialty,
        'experienceYears': experienceYears,
        'consultationFee': consultationFee,
        'bio': bio,
        'streetAddress': streetAddress,
        'cityRegion': cityRegion,
        'latitude': latitude,
        'longitude': longitude,
      },
    );
  }

  //! Pharmacy Profile Registration

  Future<void> registerPharmacyProfile({
    required String storeName,
    required String licenseNumber,
    required String operatingHours,
    required bool is247,
    required bool isOnGuard,
    required String addressStreet,
    required String cityState,
  }) async {
    await _dio.post(
      '/auth/pharmacy-profile',
      data: {
        'storeName': storeName,
        'licenseNumber': licenseNumber,
        'operatingHours': operatingHours,
        'is247': is247,
        'isOnGuard': isOnGuard,
        'addressStreet': addressStreet,
        'cityState': cityState,
      },
    );
  }
}