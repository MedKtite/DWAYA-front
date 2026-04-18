import 'package:freezed_annotation/freezed_annotation.dart';

part 'doctors_list_model.freezed.dart';
part 'doctors_list_model.g.dart';

@freezed
class DoctorsListModel with _$DoctorsListModel {
  const factory DoctorsListModel({
    required int id,
    String? name,
    String? email,
    String? specialty,
    String? bio,
    String? qualification,
    String? phoneNumber,
    String? streetAddress,
    String? cityRegion,
    String? region,
    String? rating,
    double? latitude,
    double? longitude,
    String? imageUrl,
    String? imageLocal,
    List<String>? images,
    int? experienceYears,
    String? consultationFee,
    String? sourceUrl,
    String? medmaUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _DoctorsListModel;

  factory DoctorsListModel.fromJson(Map<String, dynamic> json) =>
      _$DoctorsListModelFromJson(json);
}