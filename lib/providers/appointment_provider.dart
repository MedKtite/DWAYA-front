import 'package:dwaya/models/doctors/doctor_model.dart';
import 'package:dwaya/providers/state/appointment_state.dart';
import 'package:dwaya/services/backend/appointment_service.dart';
import 'package:dwaya/ui/widgets/appointment/bottom_search.dart';
import 'package:dwaya/utils/configs/dio_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final appointmentServiceProvider = Provider<AppointmentService>((ref) {
  return AppointmentService(ref.watch(dioProvider));
});

class AppointmentNotifier extends Notifier<AppointmentState> {
  @override
  AppointmentState build() => const AppointmentState();

  void setSelectedDoctor(DoctorModel doctor) =>
      state = state.copyWith(selectedDoctor: doctor);

  void setSelectedDate(String date) =>
      state = state.copyWith(selectedDate: date);

  void setSelectedTimeSlot(String timeSlot) =>
      state = state.copyWith(selectedTimeSlot: timeSlot);

  void resetAppointmentState() => state = const AppointmentState();

  Future<void> fetchDoctors(
    int page, {
    double? userLat,
    double? userLng,
    DoctorFilters? filters,
  }) async {
    state = state.copyWith(isLoading: true);
    try {
      final result = await ref.read(appointmentServiceProvider).searchDoctors(
            page: page,
            userLat: userLat,
            userLng: userLng,
            name: filters?.nameQuery,
            specialty: filters?.specialty,
            cityRegion: filters?.cityRegion,
            region: filters?.region,
          );
      state = state.copyWith(
        doctors: page == 0
            ? result.doctors
            : [...state.doctors, ...result.doctors],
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

  Future<DoctorModel> getDoctorById(int id) async {
    return ref.read(appointmentServiceProvider).getDoctorById(id);
  }
}

final appointmentProvider =
    NotifierProvider<AppointmentNotifier, AppointmentState>(
        AppointmentNotifier.new);
