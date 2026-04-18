// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AuthData {
  // ── Basic registration ──────────────────────────
  String get firstName => throw _privateConstructorUsedError;
  String get lastName => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  String get role =>
      throw _privateConstructorUsedError; // ── Doctor profile ──────────────────────────────
  String get specialty => throw _privateConstructorUsedError;
  int get experienceYears => throw _privateConstructorUsedError;
  double get consultationFee => throw _privateConstructorUsedError;
  String get bio =>
      throw _privateConstructorUsedError; // ── Pharmacy profile ────────────────────────────
  String get storeName => throw _privateConstructorUsedError;
  String get licenseNumber => throw _privateConstructorUsedError;
  String get operatingHours => throw _privateConstructorUsedError;
  bool get is247 => throw _privateConstructorUsedError;
  bool get isOnGuard => throw _privateConstructorUsedError;
  String get addressStreet => throw _privateConstructorUsedError;
  String get cityState => throw _privateConstructorUsedError;

  /// Create a copy of AuthData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthDataCopyWith<AuthData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthDataCopyWith<$Res> {
  factory $AuthDataCopyWith(AuthData value, $Res Function(AuthData) then) =
      _$AuthDataCopyWithImpl<$Res, AuthData>;
  @useResult
  $Res call({
    String firstName,
    String lastName,
    String email,
    String phone,
    String password,
    String role,
    String specialty,
    int experienceYears,
    double consultationFee,
    String bio,
    String storeName,
    String licenseNumber,
    String operatingHours,
    bool is247,
    bool isOnGuard,
    String addressStreet,
    String cityState,
  });
}

/// @nodoc
class _$AuthDataCopyWithImpl<$Res, $Val extends AuthData>
    implements $AuthDataCopyWith<$Res> {
  _$AuthDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = null,
    Object? lastName = null,
    Object? email = null,
    Object? phone = null,
    Object? password = null,
    Object? role = null,
    Object? specialty = null,
    Object? experienceYears = null,
    Object? consultationFee = null,
    Object? bio = null,
    Object? storeName = null,
    Object? licenseNumber = null,
    Object? operatingHours = null,
    Object? is247 = null,
    Object? isOnGuard = null,
    Object? addressStreet = null,
    Object? cityState = null,
  }) {
    return _then(
      _value.copyWith(
            firstName: null == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String,
            lastName: null == lastName
                ? _value.lastName
                : lastName // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            phone: null == phone
                ? _value.phone
                : phone // ignore: cast_nullable_to_non_nullable
                      as String,
            password: null == password
                ? _value.password
                : password // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            specialty: null == specialty
                ? _value.specialty
                : specialty // ignore: cast_nullable_to_non_nullable
                      as String,
            experienceYears: null == experienceYears
                ? _value.experienceYears
                : experienceYears // ignore: cast_nullable_to_non_nullable
                      as int,
            consultationFee: null == consultationFee
                ? _value.consultationFee
                : consultationFee // ignore: cast_nullable_to_non_nullable
                      as double,
            bio: null == bio
                ? _value.bio
                : bio // ignore: cast_nullable_to_non_nullable
                      as String,
            storeName: null == storeName
                ? _value.storeName
                : storeName // ignore: cast_nullable_to_non_nullable
                      as String,
            licenseNumber: null == licenseNumber
                ? _value.licenseNumber
                : licenseNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            operatingHours: null == operatingHours
                ? _value.operatingHours
                : operatingHours // ignore: cast_nullable_to_non_nullable
                      as String,
            is247: null == is247
                ? _value.is247
                : is247 // ignore: cast_nullable_to_non_nullable
                      as bool,
            isOnGuard: null == isOnGuard
                ? _value.isOnGuard
                : isOnGuard // ignore: cast_nullable_to_non_nullable
                      as bool,
            addressStreet: null == addressStreet
                ? _value.addressStreet
                : addressStreet // ignore: cast_nullable_to_non_nullable
                      as String,
            cityState: null == cityState
                ? _value.cityState
                : cityState // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AuthDataImplCopyWith<$Res>
    implements $AuthDataCopyWith<$Res> {
  factory _$$AuthDataImplCopyWith(
    _$AuthDataImpl value,
    $Res Function(_$AuthDataImpl) then,
  ) = __$$AuthDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String firstName,
    String lastName,
    String email,
    String phone,
    String password,
    String role,
    String specialty,
    int experienceYears,
    double consultationFee,
    String bio,
    String storeName,
    String licenseNumber,
    String operatingHours,
    bool is247,
    bool isOnGuard,
    String addressStreet,
    String cityState,
  });
}

/// @nodoc
class __$$AuthDataImplCopyWithImpl<$Res>
    extends _$AuthDataCopyWithImpl<$Res, _$AuthDataImpl>
    implements _$$AuthDataImplCopyWith<$Res> {
  __$$AuthDataImplCopyWithImpl(
    _$AuthDataImpl _value,
    $Res Function(_$AuthDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = null,
    Object? lastName = null,
    Object? email = null,
    Object? phone = null,
    Object? password = null,
    Object? role = null,
    Object? specialty = null,
    Object? experienceYears = null,
    Object? consultationFee = null,
    Object? bio = null,
    Object? storeName = null,
    Object? licenseNumber = null,
    Object? operatingHours = null,
    Object? is247 = null,
    Object? isOnGuard = null,
    Object? addressStreet = null,
    Object? cityState = null,
  }) {
    return _then(
      _$AuthDataImpl(
        firstName: null == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String,
        lastName: null == lastName
            ? _value.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        phone: null == phone
            ? _value.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String,
        password: null == password
            ? _value.password
            : password // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        specialty: null == specialty
            ? _value.specialty
            : specialty // ignore: cast_nullable_to_non_nullable
                  as String,
        experienceYears: null == experienceYears
            ? _value.experienceYears
            : experienceYears // ignore: cast_nullable_to_non_nullable
                  as int,
        consultationFee: null == consultationFee
            ? _value.consultationFee
            : consultationFee // ignore: cast_nullable_to_non_nullable
                  as double,
        bio: null == bio
            ? _value.bio
            : bio // ignore: cast_nullable_to_non_nullable
                  as String,
        storeName: null == storeName
            ? _value.storeName
            : storeName // ignore: cast_nullable_to_non_nullable
                  as String,
        licenseNumber: null == licenseNumber
            ? _value.licenseNumber
            : licenseNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        operatingHours: null == operatingHours
            ? _value.operatingHours
            : operatingHours // ignore: cast_nullable_to_non_nullable
                  as String,
        is247: null == is247
            ? _value.is247
            : is247 // ignore: cast_nullable_to_non_nullable
                  as bool,
        isOnGuard: null == isOnGuard
            ? _value.isOnGuard
            : isOnGuard // ignore: cast_nullable_to_non_nullable
                  as bool,
        addressStreet: null == addressStreet
            ? _value.addressStreet
            : addressStreet // ignore: cast_nullable_to_non_nullable
                  as String,
        cityState: null == cityState
            ? _value.cityState
            : cityState // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$AuthDataImpl implements _AuthData {
  const _$AuthDataImpl({
    this.firstName = '',
    this.lastName = '',
    this.email = '',
    this.phone = '',
    this.password = '',
    this.role = '',
    this.specialty = '',
    this.experienceYears = 0,
    this.consultationFee = 0.0,
    this.bio = '',
    this.storeName = '',
    this.licenseNumber = '',
    this.operatingHours = '',
    this.is247 = false,
    this.isOnGuard = false,
    this.addressStreet = '',
    this.cityState = '',
  });

  // ── Basic registration ──────────────────────────
  @override
  @JsonKey()
  final String firstName;
  @override
  @JsonKey()
  final String lastName;
  @override
  @JsonKey()
  final String email;
  @override
  @JsonKey()
  final String phone;
  @override
  @JsonKey()
  final String password;
  @override
  @JsonKey()
  final String role;
  // ── Doctor profile ──────────────────────────────
  @override
  @JsonKey()
  final String specialty;
  @override
  @JsonKey()
  final int experienceYears;
  @override
  @JsonKey()
  final double consultationFee;
  @override
  @JsonKey()
  final String bio;
  // ── Pharmacy profile ────────────────────────────
  @override
  @JsonKey()
  final String storeName;
  @override
  @JsonKey()
  final String licenseNumber;
  @override
  @JsonKey()
  final String operatingHours;
  @override
  @JsonKey()
  final bool is247;
  @override
  @JsonKey()
  final bool isOnGuard;
  @override
  @JsonKey()
  final String addressStreet;
  @override
  @JsonKey()
  final String cityState;

  @override
  String toString() {
    return 'AuthData(firstName: $firstName, lastName: $lastName, email: $email, phone: $phone, password: $password, role: $role, specialty: $specialty, experienceYears: $experienceYears, consultationFee: $consultationFee, bio: $bio, storeName: $storeName, licenseNumber: $licenseNumber, operatingHours: $operatingHours, is247: $is247, isOnGuard: $isOnGuard, addressStreet: $addressStreet, cityState: $cityState)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthDataImpl &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.specialty, specialty) ||
                other.specialty == specialty) &&
            (identical(other.experienceYears, experienceYears) ||
                other.experienceYears == experienceYears) &&
            (identical(other.consultationFee, consultationFee) ||
                other.consultationFee == consultationFee) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.storeName, storeName) ||
                other.storeName == storeName) &&
            (identical(other.licenseNumber, licenseNumber) ||
                other.licenseNumber == licenseNumber) &&
            (identical(other.operatingHours, operatingHours) ||
                other.operatingHours == operatingHours) &&
            (identical(other.is247, is247) || other.is247 == is247) &&
            (identical(other.isOnGuard, isOnGuard) ||
                other.isOnGuard == isOnGuard) &&
            (identical(other.addressStreet, addressStreet) ||
                other.addressStreet == addressStreet) &&
            (identical(other.cityState, cityState) ||
                other.cityState == cityState));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    firstName,
    lastName,
    email,
    phone,
    password,
    role,
    specialty,
    experienceYears,
    consultationFee,
    bio,
    storeName,
    licenseNumber,
    operatingHours,
    is247,
    isOnGuard,
    addressStreet,
    cityState,
  );

  /// Create a copy of AuthData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthDataImplCopyWith<_$AuthDataImpl> get copyWith =>
      __$$AuthDataImplCopyWithImpl<_$AuthDataImpl>(this, _$identity);
}

abstract class _AuthData implements AuthData {
  const factory _AuthData({
    final String firstName,
    final String lastName,
    final String email,
    final String phone,
    final String password,
    final String role,
    final String specialty,
    final int experienceYears,
    final double consultationFee,
    final String bio,
    final String storeName,
    final String licenseNumber,
    final String operatingHours,
    final bool is247,
    final bool isOnGuard,
    final String addressStreet,
    final String cityState,
  }) = _$AuthDataImpl;

  // ── Basic registration ──────────────────────────
  @override
  String get firstName;
  @override
  String get lastName;
  @override
  String get email;
  @override
  String get phone;
  @override
  String get password;
  @override
  String get role; // ── Doctor profile ──────────────────────────────
  @override
  String get specialty;
  @override
  int get experienceYears;
  @override
  double get consultationFee;
  @override
  String get bio; // ── Pharmacy profile ────────────────────────────
  @override
  String get storeName;
  @override
  String get licenseNumber;
  @override
  String get operatingHours;
  @override
  bool get is247;
  @override
  bool get isOnGuard;
  @override
  String get addressStreet;
  @override
  String get cityState;

  /// Create a copy of AuthData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthDataImplCopyWith<_$AuthDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
