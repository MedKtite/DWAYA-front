import 'package:dio/dio.dart';
import 'package:dwaya/models/doctors/doctor_model.dart';
import 'package:dwaya/models/doctors_list/doctors_list_model.dart';

class AppointmentService {
  final Dio _dio;

  AppointmentService(this._dio);

  Future<DoctorModel> getDoctorById(int id) async {
    final response = await _dio.get('/doctors/$id');
    return DoctorModel.fromJson(response.data);
  }

  Future<DoctorsPage> searchDoctors({
    int page = 0,
    int size = 10,
    double? userLat,
    double? userLng,
    String? name,
    String? specialty,
    String? cityRegion,
    String? region,
    String? streetAddress,
    String? qualification,
  }) async {
    final body = <String, dynamic>{
      'page': page,
      'size': size,
      if (userLat != null) 'userLat': userLat,
      if (userLng != null) 'userLng': userLng,
      if (name != null && name.isNotEmpty) 'name': name,
      if (specialty != null && specialty.isNotEmpty) 'specialty': specialty,
      if (cityRegion != null && cityRegion.isNotEmpty) 'cityRegion': cityRegion,
      if (region != null && region.isNotEmpty) 'region': region,
      if (streetAddress != null && streetAddress.isNotEmpty)
        'streetAddress': streetAddress,
      if (qualification != null && qualification.isNotEmpty)
        'qualification': qualification,
    };

    final response = await _dio.post('/doctors', data: body);
    final data = response.data as Map<String, dynamic>;
    final total = data['total'] as int;

    return DoctorsPage(
      doctors: (data['data'] as List)
          .map((e) => DoctorsListModel.fromJson(e))
          .toList(),
      totalElements: total,
      totalPages: size > 0 ? (total / size).ceil() : 1,
      currentPage: page,
    );
  }
}

class DoctorsPage {
  final List<DoctorsListModel> doctors;
  final int totalPages;
  final int totalElements;
  final int currentPage;

  const DoctorsPage({
    required this.doctors,
    required this.totalPages,
    required this.totalElements,
    required this.currentPage,
  });
}