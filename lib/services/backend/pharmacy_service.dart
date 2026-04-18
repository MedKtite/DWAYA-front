import 'package:dio/dio.dart';
import 'package:dwaya/models/pharmacy/pharmacy_model.dart';

class PharmacyService {
  final Dio _dio;

  PharmacyService(this._dio);

  Future<PharmaciesPage> listPharmacies({
    int page = 0,
    int size = 10,
    String? name,
    String? city,
    String? region,
    String? streetAddress,
  }) async {
    final body = <String, dynamic>{
      'page': page,
      'size': size,
      if (name != null && name.isNotEmpty) 'name': name,
      if (city != null) 'city': city,
      if (region != null) 'region': region,
      if (streetAddress != null && streetAddress.isNotEmpty)
        'streetAddress': streetAddress,
    };
    final response = await _dio.post('/pharmacies', data: body);
    final data = response.data as Map<String, dynamic>;
    final total = data['total'] as int;
    return PharmaciesPage(
      pharmacies: (data['data'] as List)
          .map((e) => PharmacyModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalElements: total,
      totalPages: size > 0 ? (total / size).ceil() : 1,
      currentPage: page,
    );
  }
}

class PharmaciesPage {
  final List<PharmacyModel> pharmacies;
  final int totalPages;
  final int totalElements;
  final int currentPage;

  const PharmaciesPage({
    required this.pharmacies,
    required this.totalPages,
    required this.totalElements,
    required this.currentPage,
  });
}
