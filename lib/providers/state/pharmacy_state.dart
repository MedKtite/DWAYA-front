import 'package:dwaya/models/pharmacy/pharmacy_model.dart';

class PharmacyState {
  final List<PharmacyModel> pharmacies;
  final bool isLoading;
  final int currentPage;
  final int totalPages;
  final int totalElements;

  const PharmacyState({
    this.pharmacies = const [],
    this.isLoading = false,
    this.currentPage = 0,
    this.totalPages = 0,
    this.totalElements = 0,
  });

  PharmacyState copyWith({
    List<PharmacyModel>? pharmacies,
    bool? isLoading,
    int? currentPage,
    int? totalPages,
    int? totalElements,
  }) {
    return PharmacyState(
      pharmacies: pharmacies ?? this.pharmacies,
      isLoading: isLoading ?? this.isLoading,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      totalElements: totalElements ?? this.totalElements,
    );
  }
}
