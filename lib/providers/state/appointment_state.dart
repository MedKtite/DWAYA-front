import 'package:dwaya/models/doctors/doctor_model.dart';
import 'package:dwaya/models/doctors_list/doctors_list_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'appointment_state.freezed.dart';

@freezed
class AppointmentState with _$AppointmentState {
  const factory AppointmentState({
    DoctorModel? selectedDoctor,
    @Default('') String selectedDate,
    @Default('') String selectedTimeSlot,
    @Default([]) List<DoctorsListModel> doctors,
    @Default(0) int currentPage,
    @Default(0) int totalPages,
    @Default(0) int totalElements,
    @Default(false) bool isLoading,
  }) = _AppointmentState;
}