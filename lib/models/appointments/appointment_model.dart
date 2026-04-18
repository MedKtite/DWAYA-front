import 'package:dwaya/models/doctors/doctor_model.dart';
import 'package:dwaya/models/user/user_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'appointment_model.freezed.dart';
part 'appointment_model.g.dart';

enum AppointmentStatus { pending, confirmed, cancelled, completed }

@freezed
class AppointmentModel with _$AppointmentModel {
  const factory AppointmentModel({
    required int id,
    required UserModel patient,
    required DoctorModel doctor,
    required String appointmentDate,
    required String timeSlot,
    @Default(AppointmentStatus.pending) AppointmentStatus status,
    DateTime? createdAt,
  }) = _AppointmentModel;

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      _$AppointmentModelFromJson(json);
}
