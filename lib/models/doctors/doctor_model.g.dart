// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DoctorModelImpl _$$DoctorModelImplFromJson(Map<String, dynamic> json) =>
    _$DoctorModelImpl(
      id: (json['id'] as num).toInt(),
      user: json['user'] == null
          ? null
          : UserModel.fromJson(json['user'] as Map<String, dynamic>),
      name: json['name'] as String?,
      email: json['email'] as String?,
      specialty: json['specialty'] as String,
      experienceYears: (json['experienceYears'] as num?)?.toInt(),
      consultationFee: (json['consultationFee'] as num?)?.toDouble(),
      bio: json['bio'] as String?,
      streetAddress: json['streetAddress'] as String?,
      cityRegion: json['cityRegion'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      imageUrls: (json['imageUrls'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$DoctorModelImplToJson(_$DoctorModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'name': instance.name,
      'email': instance.email,
      'specialty': instance.specialty,
      'experienceYears': instance.experienceYears,
      'consultationFee': instance.consultationFee,
      'bio': instance.bio,
      'streetAddress': instance.streetAddress,
      'cityRegion': instance.cityRegion,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'imageUrls': instance.imageUrls,
    };
