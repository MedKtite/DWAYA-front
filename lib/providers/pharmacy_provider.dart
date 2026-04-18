import 'package:dwaya/providers/state/pharmacy_state.dart';
import 'package:dwaya/services/backend/pharmacy_service.dart';
import 'package:dwaya/utils/configs/dio_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final pharmacyServiceProvider = Provider<PharmacyService>((ref) {
  return PharmacyService(ref.watch(dioProvider));
});

class PharmacyNotifier extends Notifier<PharmacyState> {
  @override
  PharmacyState build() => const PharmacyState();

  Future<void> fetchPharmacies(
    int page, {
    String? name,
    String? city,
    String? region,
    String? streetAddress,
  }) async {
    state = state.copyWith(isLoading: true);
    try {
      final result = await ref.read(pharmacyServiceProvider).listPharmacies(
            page: page,
            name: name,
            city: city,
            region: region,
            streetAddress: streetAddress,
          );
      state = state.copyWith(
        pharmacies: page == 0
            ? result.pharmacies
            : [...state.pharmacies, ...result.pharmacies],
        currentPage: result.currentPage,
        totalPages: result.totalPages,
        totalElements: result.totalElements,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false);
      rethrow;
    }
  }
}

final pharmacyProvider =
    NotifierProvider<PharmacyNotifier, PharmacyState>(PharmacyNotifier.new);
