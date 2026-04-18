// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctors_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DoctorsListModelImpl _$$DoctorsListModelImplFromJson(
  Map<String, dynamic> json,
) => _$DoctorsListModelImpl(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String?,
  email: json['email'] as String?,
  specialty: json['specialty'] as String?,
  bio: json['bio'] as String?,
  qualification: json['qualification'] as String?,
  phoneNumber: json['phoneNumber'] as String?,
  streetAddress: json['streetAddress'] as String?,
  cityRegion: json['cityRegion'] as String?,
  region: json['region'] as String?,
  rating: json['rating'] as String?,
  latitude: (json['latitude'] as num?)?.toDouble(),
  longitude: (json['longitude'] as num?)?.toDouble(),
  imageUrl: json['imageUrl'] as String?,
  imageLocal: json['imageLocal'] as String?,
  images: (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
  experienceYears: (json['experienceYears'] as num?)?.toInt(),
  consultationFee: json['consultationFee'] as String?,
  sourceUrl: json['sourceUrl'] as String?,
  medmaUrl: json['medmaUrl'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$DoctorsListModelImplToJson(
  _$DoctorsListModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'specialty': instance.specialty,
  'bio': instance.bio,
  'qualification': instance.qualification,
  'phoneNumber': instance.phoneNumber,
  'streetAddress': instance.streetAddress,
  'cityRegion': instance.cityRegion,
  'region': instance.region,
  'rating': instance.rating,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'imageUrl': instance.imageUrl,
  'imageLocal': instance.imageLocal,
  'images': instance.images,
  'experienceYears': instance.experienceYears,
  'consultationFee': instance.consultationFee,
  'sourceUrl': instance.sourceUrl,
  'medmaUrl': instance.medmaUrl,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};
