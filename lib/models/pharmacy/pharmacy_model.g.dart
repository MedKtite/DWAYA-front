// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pharmacy_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PharmacyModelImpl _$$PharmacyModelImplFromJson(Map<String, dynamic> json) =>
    _$PharmacyModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String?,
      streetAddress: json['streetAddress'] as String?,
      cityRegion: json['cityRegion'] as String?,
      region: json['region'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      rating: json['rating'] as String?,
      website: json['website'] as String?,
      openingHours: (json['openingHours'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      imageUrl: json['imageUrl'] as String?,
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      sourceUrl: json['sourceUrl'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$PharmacyModelImplToJson(_$PharmacyModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'streetAddress': instance.streetAddress,
      'cityRegion': instance.cityRegion,
      'region': instance.region,
      'phoneNumber': instance.phoneNumber,
      'rating': instance.rating,
      'website': instance.website,
      'openingHours': instance.openingHours,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'imageUrl': instance.imageUrl,
      'images': instance.images,
      'sourceUrl': instance.sourceUrl,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
