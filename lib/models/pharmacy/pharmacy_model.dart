import 'package:freezed_annotation/freezed_annotation.dart';

part 'pharmacy_model.freezed.dart';
part 'pharmacy_model.g.dart';

@freezed
class PharmacyModel with _$PharmacyModel {
  const factory PharmacyModel({
    required int id,
    String? name,
    String? streetAddress,
    String? cityRegion,
    String? region,
    String? phoneNumber,
    String? rating,
    String? website,
    List<String>? openingHours,
    double? latitude,
    double? longitude,
    String? imageUrl,
    List<String>? images,
    String? sourceUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _PharmacyModel;

  factory PharmacyModel.fromJson(Map<String, dynamic> json) =>
      _$PharmacyModelFromJson(json);
}
