// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointment_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AppointmentState {
  DoctorModel? get selectedDoctor => throw _privateConstructorUsedError;
  String get selectedDate => throw _privateConstructorUsedError;
  String get selectedTimeSlot => throw _privateConstructorUsedError;
  List<DoctorsListModel> get doctors => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  int get totalPages => throw _privateConstructorUsedError;
  int get totalElements => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;

  /// Create a copy of AppointmentState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppointmentStateCopyWith<AppointmentState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppointmentStateCopyWith<$Res> {
  factory $AppointmentStateCopyWith(
    AppointmentState value,
    $Res Function(AppointmentState) then,
  ) = _$AppointmentStateCopyWithImpl<$Res, AppointmentState>;
  @useResult
  $Res call({
    DoctorModel? selectedDoctor,
    String selectedDate,
    String selectedTimeSlot,
    List<DoctorsListModel> doctors,
    int currentPage,
    int totalPages,
    int totalElements,
    bool isLoading,
  });

  $DoctorModelCopyWith<$Res>? get selectedDoctor;
}

/// @nodoc
class _$AppointmentStateCopyWithImpl<$Res, $Val extends AppointmentState>
    implements $AppointmentStateCopyWith<$Res> {
  _$AppointmentStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppointmentState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedDoctor = freezed,
    Object? selectedDate = null,
    Object? selectedTimeSlot = null,
    Object? doctors = null,
    Object? currentPage = null,
    Object? totalPages = null,
    Object? totalElements = null,
    Object? isLoading = null,
  }) {
    return _then(
      _value.copyWith(
            selectedDoctor: freezed == selectedDoctor
                ? _value.selectedDoctor
                : selectedDoctor // ignore: cast_nullable_to_non_nullable
                      as DoctorModel?,
            selectedDate: null == selectedDate
                ? _value.selectedDate
                : selectedDate // ignore: cast_nullable_to_non_nullable
                      as String,
            selectedTimeSlot: null == selectedTimeSlot
                ? _value.selectedTimeSlot
                : selectedTimeSlot // ignore: cast_nullable_to_non_nullable
                      as String,
            doctors: null == doctors
                ? _value.doctors
                : doctors // ignore: cast_nullable_to_non_nullable
                      as List<DoctorsListModel>,
            currentPage: null == currentPage
                ? _value.currentPage
                : currentPage // ignore: cast_nullable_to_non_nullable
                      as int,
            totalPages: null == totalPages
                ? _value.totalPages
                : totalPages // ignore: cast_nullable_to_non_nullable
                      as int,
            totalElements: null == totalElements
                ? _value.totalElements
                : totalElements // ignore: cast_nullable_to_non_nullable
                      as int,
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }

  /// Create a copy of AppointmentState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DoctorModelCopyWith<$Res>? get selectedDoctor {
    if (_value.selectedDoctor == null) {
      return null;
    }

    return $DoctorModelCopyWith<$Res>(_value.selectedDoctor!, (value) {
      return _then(_value.copyWith(selectedDoctor: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AppointmentStateImplCopyWith<$Res>
    implements $AppointmentStateCopyWith<$Res> {
  factory _$$AppointmentStateImplCopyWith(
    _$AppointmentStateImpl value,
    $Res Function(_$AppointmentStateImpl) then,
  ) = __$$AppointmentStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    DoctorModel? selectedDoctor,
    String selectedDate,
    String selectedTimeSlot,
    List<DoctorsListModel> doctors,
    int currentPage,
    int totalPages,
    int totalElements,
    bool isLoading,
  });

  @override
  $DoctorModelCopyWith<$Res>? get selectedDoctor;
}

/// @nodoc
class __$$AppointmentStateImplCopyWithImpl<$Res>
    extends _$AppointmentStateCopyWithImpl<$Res, _$AppointmentStateImpl>
    implements _$$AppointmentStateImplCopyWith<$Res> {
  __$$AppointmentStateImplCopyWithImpl(
    _$AppointmentStateImpl _value,
    $Res Function(_$AppointmentStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AppointmentState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedDoctor = freezed,
    Object? selectedDate = null,
    Object? selectedTimeSlot = null,
    Object? doctors = null,
    Object? currentPage = null,
    Object? totalPages = null,
    Object? totalElements = null,
    Object? isLoading = null,
  }) {
    return _then(
      _$AppointmentStateImpl(
        selectedDoctor: freezed == selectedDoctor
            ? _value.selectedDoctor
            : selectedDoctor // ignore: cast_nullable_to_non_nullable
                  as DoctorModel?,
        selectedDate: null == selectedDate
            ? _value.selectedDate
            : selectedDate // ignore: cast_nullable_to_non_nullable
                  as String,
        selectedTimeSlot: null == selectedTimeSlot
            ? _value.selectedTimeSlot
            : selectedTimeSlot // ignore: cast_nullable_to_non_nullable
                  as String,
        doctors: null == doctors
            ? _value._doctors
            : doctors // ignore: cast_nullable_to_non_nullable
                  as List<DoctorsListModel>,
        currentPage: null == currentPage
            ? _value.currentPage
            : currentPage // ignore: cast_nullable_to_non_nullable
                  as int,
        totalPages: null == totalPages
            ? _value.totalPages
            : totalPages // ignore: cast_nullable_to_non_nullable
                  as int,
        totalElements: null == totalElements
            ? _value.totalElements
            : totalElements // ignore: cast_nullable_to_non_nullable
                  as int,
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$AppointmentStateImpl implements _AppointmentState {
  const _$AppointmentStateImpl({
    this.selectedDoctor,
    this.selectedDate = '',
    this.selectedTimeSlot = '',
    final List<DoctorsListModel> doctors = const [],
    this.currentPage = 0,
    this.totalPages = 0,
    this.totalElements = 0,
    this.isLoading = false,
  }) : _doctors = doctors;

  @override
  final DoctorModel? selectedDoctor;
  @override
  @JsonKey()
  final String selectedDate;
  @override
  @JsonKey()
  final String selectedTimeSlot;
  final List<DoctorsListModel> _doctors;
  @override
  @JsonKey()
  List<DoctorsListModel> get doctors {
    if (_doctors is EqualUnmodifiableListView) return _doctors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_doctors);
  }

  @override
  @JsonKey()
  final int currentPage;
  @override
  @JsonKey()
  final int totalPages;
  @override
  @JsonKey()
  final int totalElements;
  @override
  @JsonKey()
  final bool isLoading;

  @override
  String toString() {
    return 'AppointmentState(selectedDoctor: $selectedDoctor, selectedDate: $selectedDate, selectedTimeSlot: $selectedTimeSlot, doctors: $doctors, currentPage: $currentPage, totalPages: $totalPages, totalElements: $totalElements, isLoading: $isLoading)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppointmentStateImpl &&
            (identical(other.selectedDoctor, selectedDoctor) ||
                other.selectedDoctor == selectedDoctor) &&
            (identical(other.selectedDate, selectedDate) ||
                other.selectedDate == selectedDate) &&
            (identical(other.selectedTimeSlot, selectedTimeSlot) ||
                other.selectedTimeSlot == selectedTimeSlot) &&
            const DeepCollectionEquality().equals(other._doctors, _doctors) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages) &&
            (identical(other.totalElements, totalElements) ||
                other.totalElements == totalElements) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    selectedDoctor,
    selectedDate,
    selectedTimeSlot,
    const DeepCollectionEquality().hash(_doctors),
    currentPage,
    totalPages,
    totalElements,
    isLoading,
  );

  /// Create a copy of AppointmentState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppointmentStateImplCopyWith<_$AppointmentStateImpl> get copyWith =>
      __$$AppointmentStateImplCopyWithImpl<_$AppointmentStateImpl>(
        this,
        _$identity,
      );
}

abstract class _AppointmentState implements AppointmentState {
  const factory _AppointmentState({
    final DoctorModel? selectedDoctor,
    final String selectedDate,
    final String selectedTimeSlot,
    final List<DoctorsListModel> doctors,
    final int currentPage,
    final int totalPages,
    final int totalElements,
    final bool isLoading,
  }) = _$AppointmentStateImpl;

  @override
  DoctorModel? get selectedDoctor;
  @override
  String get selectedDate;
  @override
  String get selectedTimeSlot;
  @override
  List<DoctorsListModel> get doctors;
  @override
  int get currentPage;
  @override
  int get totalPages;
  @override
  int get totalElements;
  @override
  bool get isLoading;

  /// Create a copy of AppointmentState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppointmentStateImplCopyWith<_$AppointmentStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
