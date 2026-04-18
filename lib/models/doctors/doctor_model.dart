import 'package:dwaya/models/user/user_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'doctor_model.freezed.dart';
part 'doctor_model.g.dart';

@freezed
class DoctorModel with _$DoctorModel {
  const factory DoctorModel({
    required int id,
    UserModel? user,
    String? name,
    String? email,
    required String specialty,
    int? experienceYears,
    double? consultationFee,
    String? bio,
    String? streetAddress,
    String? cityRegion,
    double? latitude,
    double? longitude,
    List<String>? imageUrls,
  }) = _DoctorModel;

  factory DoctorModel.fromJson(Map<String, dynamic> json) =>
      _$DoctorModelFromJson(json);
}
