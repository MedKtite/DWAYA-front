// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pharmacy_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PharmacyModel _$PharmacyModelFromJson(Map<String, dynamic> json) {
  return _PharmacyModel.fromJson(json);
}

/// @nodoc
mixin _$PharmacyModel {
  int get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get streetAddress => throw _privateConstructorUsedError;
  String? get cityRegion => throw _privateConstructorUsedError;
  String? get region => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get rating => throw _privateConstructorUsedError;
  String? get website => throw _privateConstructorUsedError;
  List<String>? get openingHours => throw _privateConstructorUsedError;
  double? get latitude => throw _privateConstructorUsedError;
  double? get longitude => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  List<String>? get images => throw _privateConstructorUsedError;
  String? get sourceUrl => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this PharmacyModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PharmacyModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PharmacyModelCopyWith<PharmacyModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PharmacyModelCopyWith<$Res> {
  factory $PharmacyModelCopyWith(
    PharmacyModel value,
    $Res Function(PharmacyModel) then,
  ) = _$PharmacyModelCopyWithImpl<$Res, PharmacyModel>;
  @useResult
  $Res call({
    int id,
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
  });
}

/// @nodoc
class _$PharmacyModelCopyWithImpl<$Res, $Val extends PharmacyModel>
    implements $PharmacyModelCopyWith<$Res> {
  _$PharmacyModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PharmacyModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? streetAddress = freezed,
    Object? cityRegion = freezed,
    Object? region = freezed,
    Object? phoneNumber = freezed,
    Object? rating = freezed,
    Object? website = freezed,
    Object? openingHours = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? imageUrl = freezed,
    Object? images = freezed,
    Object? sourceUrl = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            streetAddress: freezed == streetAddress
                ? _value.streetAddress
                : streetAddress // ignore: cast_nullable_to_non_nullable
                      as String?,
            cityRegion: freezed == cityRegion
                ? _value.cityRegion
                : cityRegion // ignore: cast_nullable_to_non_nullable
                      as String?,
            region: freezed == region
                ? _value.region
                : region // ignore: cast_nullable_to_non_nullable
                      as String?,
            phoneNumber: freezed == phoneNumber
                ? _value.phoneNumber
                : phoneNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            rating: freezed == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                      as String?,
            website: freezed == website
                ? _value.website
                : website // ignore: cast_nullable_to_non_nullable
                      as String?,
            openingHours: freezed == openingHours
                ? _value.openingHours
                : openingHours // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            latitude: freezed == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            longitude: freezed == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            imageUrl: freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            images: freezed == images
                ? _value.images
                : images // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            sourceUrl: freezed == sourceUrl
                ? _value.sourceUrl
                : sourceUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PharmacyModelImplCopyWith<$Res>
    implements $PharmacyModelCopyWith<$Res> {
  factory _$$PharmacyModelImplCopyWith(
    _$PharmacyModelImpl value,
    $Res Function(_$PharmacyModelImpl) then,
  ) = __$$PharmacyModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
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
  });
}

/// @nodoc
class __$$PharmacyModelImplCopyWithImpl<$Res>
    extends _$PharmacyModelCopyWithImpl<$Res, _$PharmacyModelImpl>
    implements _$$PharmacyModelImplCopyWith<$Res> {
  __$$PharmacyModelImplCopyWithImpl(
    _$PharmacyModelImpl _value,
    $Res Function(_$PharmacyModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PharmacyModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? streetAddress = freezed,
    Object? cityRegion = freezed,
    Object? region = freezed,
    Object? phoneNumber = freezed,
    Object? rating = freezed,
    Object? website = freezed,
    Object? openingHours = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? imageUrl = freezed,
    Object? images = freezed,
    Object? sourceUrl = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$PharmacyModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        streetAddress: freezed == streetAddress
            ? _value.streetAddress
            : streetAddress // ignore: cast_nullable_to_non_nullable
                  as String?,
        cityRegion: freezed == cityRegion
            ? _value.cityRegion
            : cityRegion // ignore: cast_nullable_to_non_nullable
                  as String?,
        region: freezed == region
            ? _value.region
            : region // ignore: cast_nullable_to_non_nullable
                  as String?,
        phoneNumber: freezed == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        rating: freezed == rating
            ? _value.rating
            : rating // ignore: cast_nullable_to_non_nullable
                  as String?,
        website: freezed == website
            ? _value.website
            : website // ignore: cast_nullable_to_non_nullable
                  as String?,
        openingHours: freezed == openingHours
            ? _value._openingHours
            : openingHours // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        latitude: freezed == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        longitude: freezed == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        imageUrl: freezed == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        images: freezed == images
            ? _value._images
            : images // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        sourceUrl: freezed == sourceUrl
            ? _value.sourceUrl
            : sourceUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PharmacyModelImpl implements _PharmacyModel {
  const _$PharmacyModelImpl({
    required this.id,
    this.name,
    this.streetAddress,
    this.cityRegion,
    this.region,
    this.phoneNumber,
    this.rating,
    this.website,
    final List<String>? openingHours,
    this.latitude,
    this.longitude,
    this.imageUrl,
    final List<String>? images,
    this.sourceUrl,
    this.createdAt,
    this.updatedAt,
  }) : _openingHours = openingHours,
       _images = images;

  factory _$PharmacyModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PharmacyModelImplFromJson(json);

  @override
  final int id;
  @override
  final String? name;
  @override
  final String? streetAddress;
  @override
  final String? cityRegion;
  @override
  final String? region;
  @override
  final String? phoneNumber;
  @override
  final String? rating;
  @override
  final String? website;
  final List<String>? _openingHours;
  @override
  List<String>? get openingHours {
    final value = _openingHours;
    if (value == null) return null;
    if (_openingHours is EqualUnmodifiableListView) return _openingHours;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final double? latitude;
  @override
  final double? longitude;
  @override
  final String? imageUrl;
  final List<String>? _images;
  @override
  List<String>? get images {
    final value = _images;
    if (value == null) return null;
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? sourceUrl;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'PharmacyModel(id: $id, name: $name, streetAddress: $streetAddress, cityRegion: $cityRegion, region: $region, phoneNumber: $phoneNumber, rating: $rating, website: $website, openingHours: $openingHours, latitude: $latitude, longitude: $longitude, imageUrl: $imageUrl, images: $images, sourceUrl: $sourceUrl, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PharmacyModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.streetAddress, streetAddress) ||
                other.streetAddress == streetAddress) &&
            (identical(other.cityRegion, cityRegion) ||
                other.cityRegion == cityRegion) &&
            (identical(other.region, region) || other.region == region) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.website, website) || other.website == website) &&
            const DeepCollectionEquality().equals(
              other._openingHours,
              _openingHours,
            ) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.sourceUrl, sourceUrl) ||
                other.sourceUrl == sourceUrl) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    streetAddress,
    cityRegion,
    region,
    phoneNumber,
    rating,
    website,
    const DeepCollectionEquality().hash(_openingHours),
    latitude,
    longitude,
    imageUrl,
    const DeepCollectionEquality().hash(_images),
    sourceUrl,
    createdAt,
    updatedAt,
  );

  /// Create a copy of PharmacyModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PharmacyModelImplCopyWith<_$PharmacyModelImpl> get copyWith =>
      __$$PharmacyModelImplCopyWithImpl<_$PharmacyModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PharmacyModelImplToJson(this);
  }
}

abstract class _PharmacyModel implements PharmacyModel {
  const factory _PharmacyModel({
    required final int id,
    final String? name,
    final String? streetAddress,
    final String? cityRegion,
    final String? region,
    final String? phoneNumber,
    final String? rating,
    final String? website,
    final List<String>? openingHours,
    final double? latitude,
    final double? longitude,
    final String? imageUrl,
    final List<String>? images,
    final String? sourceUrl,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$PharmacyModelImpl;

  factory _PharmacyModel.fromJson(Map<String, dynamic> json) =
      _$PharmacyModelImpl.fromJson;

  @override
  int get id;
  @override
  String? get name;
  @override
  String? get streetAddress;
  @override
  String? get cityRegion;
  @override
  String? get region;
  @override
  String? get phoneNumber;
  @override
  String? get rating;
  @override
  String? get website;
  @override
  List<String>? get openingHours;
  @override
  double? get latitude;
  @override
  double? get longitude;
  @override
  String? get imageUrl;
  @override
  List<String>? get images;
  @override
  String? get sourceUrl;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of PharmacyModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PharmacyModelImplCopyWith<_$PharmacyModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
