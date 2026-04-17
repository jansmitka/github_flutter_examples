// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mission_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MissionDetailEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user, FaMission mission) init,
    required TResult Function(FaMission mission) missionsChanged,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaMission mission, FaLoadout loadout)
        startMission,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaMission mission)? init,
    TResult? Function(FaMission mission)? missionsChanged,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaMission mission, FaLoadout loadout)? startMission,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaMission mission)? init,
    TResult Function(FaMission mission)? missionsChanged,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaMission mission, FaLoadout loadout)? startMission,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_MissionsChanged value) missionsChanged,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_StartMission value) startMission,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_MissionsChanged value)? missionsChanged,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_StartMission value)? startMission,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_MissionsChanged value)? missionsChanged,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_StartMission value)? startMission,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MissionDetailEventCopyWith<$Res> {
  factory $MissionDetailEventCopyWith(
          MissionDetailEvent value, $Res Function(MissionDetailEvent) then) =
      _$MissionDetailEventCopyWithImpl<$Res, MissionDetailEvent>;
}

/// @nodoc
class _$MissionDetailEventCopyWithImpl<$Res, $Val extends MissionDetailEvent>
    implements $MissionDetailEventCopyWith<$Res> {
  _$MissionDetailEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitImplCopyWith<$Res> {
  factory _$$InitImplCopyWith(
          _$InitImpl value, $Res Function(_$InitImpl) then) =
      __$$InitImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FAUser user, FaMission mission});

  $FAUserCopyWith<$Res> get user;
  $FaMissionCopyWith<$Res> get mission;
}

/// @nodoc
class __$$InitImplCopyWithImpl<$Res>
    extends _$MissionDetailEventCopyWithImpl<$Res, _$InitImpl>
    implements _$$InitImplCopyWith<$Res> {
  __$$InitImplCopyWithImpl(_$InitImpl _value, $Res Function(_$InitImpl) _then)
      : super(_value, _then);

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? mission = null,
  }) {
    return _then(_$InitImpl(
      null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as FAUser,
      null == mission
          ? _value.mission
          : mission // ignore: cast_nullable_to_non_nullable
              as FaMission,
    ));
  }

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FAUserCopyWith<$Res> get user {
    return $FAUserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value));
    });
  }

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaMissionCopyWith<$Res> get mission {
    return $FaMissionCopyWith<$Res>(_value.mission, (value) {
      return _then(_value.copyWith(mission: value));
    });
  }
}

/// @nodoc

class _$InitImpl implements _Init {
  const _$InitImpl(this.user, this.mission);

  @override
  final FAUser user;
  @override
  final FaMission mission;

  @override
  String toString() {
    return 'MissionDetailEvent.init(user: $user, mission: $mission)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.mission, mission) || other.mission == mission));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user, mission);

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
      __$$InitImplCopyWithImpl<_$InitImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user, FaMission mission) init,
    required TResult Function(FaMission mission) missionsChanged,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaMission mission, FaLoadout loadout)
        startMission,
  }) {
    return init(user, mission);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaMission mission)? init,
    TResult? Function(FaMission mission)? missionsChanged,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaMission mission, FaLoadout loadout)? startMission,
  }) {
    return init?.call(user, mission);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaMission mission)? init,
    TResult Function(FaMission mission)? missionsChanged,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaMission mission, FaLoadout loadout)? startMission,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(user, mission);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_MissionsChanged value) missionsChanged,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_StartMission value) startMission,
  }) {
    return init(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_MissionsChanged value)? missionsChanged,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_StartMission value)? startMission,
  }) {
    return init?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_MissionsChanged value)? missionsChanged,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_StartMission value)? startMission,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(this);
    }
    return orElse();
  }
}

abstract class _Init implements MissionDetailEvent {
  const factory _Init(final FAUser user, final FaMission mission) = _$InitImpl;

  FAUser get user;
  FaMission get mission;

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$MissionsChangedImplCopyWith<$Res> {
  factory _$$MissionsChangedImplCopyWith(_$MissionsChangedImpl value,
          $Res Function(_$MissionsChangedImpl) then) =
      __$$MissionsChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaMission mission});

  $FaMissionCopyWith<$Res> get mission;
}

/// @nodoc
class __$$MissionsChangedImplCopyWithImpl<$Res>
    extends _$MissionDetailEventCopyWithImpl<$Res, _$MissionsChangedImpl>
    implements _$$MissionsChangedImplCopyWith<$Res> {
  __$$MissionsChangedImplCopyWithImpl(
      _$MissionsChangedImpl _value, $Res Function(_$MissionsChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mission = null,
  }) {
    return _then(_$MissionsChangedImpl(
      null == mission
          ? _value.mission
          : mission // ignore: cast_nullable_to_non_nullable
              as FaMission,
    ));
  }

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaMissionCopyWith<$Res> get mission {
    return $FaMissionCopyWith<$Res>(_value.mission, (value) {
      return _then(_value.copyWith(mission: value));
    });
  }
}

/// @nodoc

class _$MissionsChangedImpl implements _MissionsChanged {
  const _$MissionsChangedImpl(this.mission);

  @override
  final FaMission mission;

  @override
  String toString() {
    return 'MissionDetailEvent.missionsChanged(mission: $mission)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MissionsChangedImpl &&
            (identical(other.mission, mission) || other.mission == mission));
  }

  @override
  int get hashCode => Object.hash(runtimeType, mission);

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MissionsChangedImplCopyWith<_$MissionsChangedImpl> get copyWith =>
      __$$MissionsChangedImplCopyWithImpl<_$MissionsChangedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user, FaMission mission) init,
    required TResult Function(FaMission mission) missionsChanged,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaMission mission, FaLoadout loadout)
        startMission,
  }) {
    return missionsChanged(mission);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaMission mission)? init,
    TResult? Function(FaMission mission)? missionsChanged,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaMission mission, FaLoadout loadout)? startMission,
  }) {
    return missionsChanged?.call(mission);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaMission mission)? init,
    TResult Function(FaMission mission)? missionsChanged,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaMission mission, FaLoadout loadout)? startMission,
    required TResult orElse(),
  }) {
    if (missionsChanged != null) {
      return missionsChanged(mission);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_MissionsChanged value) missionsChanged,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_StartMission value) startMission,
  }) {
    return missionsChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_MissionsChanged value)? missionsChanged,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_StartMission value)? startMission,
  }) {
    return missionsChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_MissionsChanged value)? missionsChanged,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_StartMission value)? startMission,
    required TResult orElse(),
  }) {
    if (missionsChanged != null) {
      return missionsChanged(this);
    }
    return orElse();
  }
}

abstract class _MissionsChanged implements MissionDetailEvent {
  const factory _MissionsChanged(final FaMission mission) =
      _$MissionsChangedImpl;

  FaMission get mission;

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MissionsChangedImplCopyWith<_$MissionsChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UserChangedImplCopyWith<$Res> {
  factory _$$UserChangedImplCopyWith(
          _$UserChangedImpl value, $Res Function(_$UserChangedImpl) then) =
      __$$UserChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FAUser user});

  $FAUserCopyWith<$Res> get user;
}

/// @nodoc
class __$$UserChangedImplCopyWithImpl<$Res>
    extends _$MissionDetailEventCopyWithImpl<$Res, _$UserChangedImpl>
    implements _$$UserChangedImplCopyWith<$Res> {
  __$$UserChangedImplCopyWithImpl(
      _$UserChangedImpl _value, $Res Function(_$UserChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
  }) {
    return _then(_$UserChangedImpl(
      null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as FAUser,
    ));
  }

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FAUserCopyWith<$Res> get user {
    return $FAUserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value));
    });
  }
}

/// @nodoc

class _$UserChangedImpl implements _UserChanged {
  const _$UserChangedImpl(this.user);

  @override
  final FAUser user;

  @override
  String toString() {
    return 'MissionDetailEvent.userChanged(user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserChangedImpl &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserChangedImplCopyWith<_$UserChangedImpl> get copyWith =>
      __$$UserChangedImplCopyWithImpl<_$UserChangedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user, FaMission mission) init,
    required TResult Function(FaMission mission) missionsChanged,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaMission mission, FaLoadout loadout)
        startMission,
  }) {
    return userChanged(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaMission mission)? init,
    TResult? Function(FaMission mission)? missionsChanged,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaMission mission, FaLoadout loadout)? startMission,
  }) {
    return userChanged?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaMission mission)? init,
    TResult Function(FaMission mission)? missionsChanged,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaMission mission, FaLoadout loadout)? startMission,
    required TResult orElse(),
  }) {
    if (userChanged != null) {
      return userChanged(user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_MissionsChanged value) missionsChanged,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_StartMission value) startMission,
  }) {
    return userChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_MissionsChanged value)? missionsChanged,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_StartMission value)? startMission,
  }) {
    return userChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_MissionsChanged value)? missionsChanged,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_StartMission value)? startMission,
    required TResult orElse(),
  }) {
    if (userChanged != null) {
      return userChanged(this);
    }
    return orElse();
  }
}

abstract class _UserChanged implements MissionDetailEvent {
  const factory _UserChanged(final FAUser user) = _$UserChangedImpl;

  FAUser get user;

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserChangedImplCopyWith<_$UserChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StartMissionImplCopyWith<$Res> {
  factory _$$StartMissionImplCopyWith(
          _$StartMissionImpl value, $Res Function(_$StartMissionImpl) then) =
      __$$StartMissionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaMission mission, FaLoadout loadout});

  $FaMissionCopyWith<$Res> get mission;
  $FaLoadoutCopyWith<$Res> get loadout;
}

/// @nodoc
class __$$StartMissionImplCopyWithImpl<$Res>
    extends _$MissionDetailEventCopyWithImpl<$Res, _$StartMissionImpl>
    implements _$$StartMissionImplCopyWith<$Res> {
  __$$StartMissionImplCopyWithImpl(
      _$StartMissionImpl _value, $Res Function(_$StartMissionImpl) _then)
      : super(_value, _then);

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mission = null,
    Object? loadout = null,
  }) {
    return _then(_$StartMissionImpl(
      null == mission
          ? _value.mission
          : mission // ignore: cast_nullable_to_non_nullable
              as FaMission,
      null == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout,
    ));
  }

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaMissionCopyWith<$Res> get mission {
    return $FaMissionCopyWith<$Res>(_value.mission, (value) {
      return _then(_value.copyWith(mission: value));
    });
  }

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaLoadoutCopyWith<$Res> get loadout {
    return $FaLoadoutCopyWith<$Res>(_value.loadout, (value) {
      return _then(_value.copyWith(loadout: value));
    });
  }
}

/// @nodoc

class _$StartMissionImpl implements _StartMission {
  const _$StartMissionImpl(this.mission, this.loadout);

  @override
  final FaMission mission;
  @override
  final FaLoadout loadout;

  @override
  String toString() {
    return 'MissionDetailEvent.startMission(mission: $mission, loadout: $loadout)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StartMissionImpl &&
            (identical(other.mission, mission) || other.mission == mission) &&
            (identical(other.loadout, loadout) || other.loadout == loadout));
  }

  @override
  int get hashCode => Object.hash(runtimeType, mission, loadout);

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StartMissionImplCopyWith<_$StartMissionImpl> get copyWith =>
      __$$StartMissionImplCopyWithImpl<_$StartMissionImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user, FaMission mission) init,
    required TResult Function(FaMission mission) missionsChanged,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaMission mission, FaLoadout loadout)
        startMission,
  }) {
    return startMission(mission, loadout);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaMission mission)? init,
    TResult? Function(FaMission mission)? missionsChanged,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaMission mission, FaLoadout loadout)? startMission,
  }) {
    return startMission?.call(mission, loadout);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaMission mission)? init,
    TResult Function(FaMission mission)? missionsChanged,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaMission mission, FaLoadout loadout)? startMission,
    required TResult orElse(),
  }) {
    if (startMission != null) {
      return startMission(mission, loadout);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_MissionsChanged value) missionsChanged,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_StartMission value) startMission,
  }) {
    return startMission(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_MissionsChanged value)? missionsChanged,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_StartMission value)? startMission,
  }) {
    return startMission?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_MissionsChanged value)? missionsChanged,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_StartMission value)? startMission,
    required TResult orElse(),
  }) {
    if (startMission != null) {
      return startMission(this);
    }
    return orElse();
  }
}

abstract class _StartMission implements MissionDetailEvent {
  const factory _StartMission(
      final FaMission mission, final FaLoadout loadout) = _$StartMissionImpl;

  FaMission get mission;
  FaLoadout get loadout;

  /// Create a copy of MissionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StartMissionImplCopyWith<_$StartMissionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$MissionDetailState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isError => throw _privateConstructorUsedError;
  FAUser? get user => throw _privateConstructorUsedError;
  FaMission? get mission => throw _privateConstructorUsedError;

  /// Create a copy of MissionDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MissionDetailStateCopyWith<MissionDetailState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MissionDetailStateCopyWith<$Res> {
  factory $MissionDetailStateCopyWith(
          MissionDetailState value, $Res Function(MissionDetailState) then) =
      _$MissionDetailStateCopyWithImpl<$Res, MissionDetailState>;
  @useResult
  $Res call({bool isLoading, bool isError, FAUser? user, FaMission? mission});

  $FAUserCopyWith<$Res>? get user;
  $FaMissionCopyWith<$Res>? get mission;
}

/// @nodoc
class _$MissionDetailStateCopyWithImpl<$Res, $Val extends MissionDetailState>
    implements $MissionDetailStateCopyWith<$Res> {
  _$MissionDetailStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MissionDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? user = freezed,
    Object? mission = freezed,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: null == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as bool,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as FAUser?,
      mission: freezed == mission
          ? _value.mission
          : mission // ignore: cast_nullable_to_non_nullable
              as FaMission?,
    ) as $Val);
  }

  /// Create a copy of MissionDetailState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FAUserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $FAUserCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  /// Create a copy of MissionDetailState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaMissionCopyWith<$Res>? get mission {
    if (_value.mission == null) {
      return null;
    }

    return $FaMissionCopyWith<$Res>(_value.mission!, (value) {
      return _then(_value.copyWith(mission: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MissionDetailStateImplCopyWith<$Res>
    implements $MissionDetailStateCopyWith<$Res> {
  factory _$$MissionDetailStateImplCopyWith(_$MissionDetailStateImpl value,
          $Res Function(_$MissionDetailStateImpl) then) =
      __$$MissionDetailStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isLoading, bool isError, FAUser? user, FaMission? mission});

  @override
  $FAUserCopyWith<$Res>? get user;
  @override
  $FaMissionCopyWith<$Res>? get mission;
}

/// @nodoc
class __$$MissionDetailStateImplCopyWithImpl<$Res>
    extends _$MissionDetailStateCopyWithImpl<$Res, _$MissionDetailStateImpl>
    implements _$$MissionDetailStateImplCopyWith<$Res> {
  __$$MissionDetailStateImplCopyWithImpl(_$MissionDetailStateImpl _value,
      $Res Function(_$MissionDetailStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of MissionDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? user = freezed,
    Object? mission = freezed,
  }) {
    return _then(_$MissionDetailStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: null == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as bool,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as FAUser?,
      mission: freezed == mission
          ? _value.mission
          : mission // ignore: cast_nullable_to_non_nullable
              as FaMission?,
    ));
  }
}

/// @nodoc

class _$MissionDetailStateImpl implements _MissionDetailState {
  const _$MissionDetailStateImpl(
      {this.isLoading = false,
      this.isError = false,
      this.user = null,
      this.mission});

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isError;
  @override
  @JsonKey()
  final FAUser? user;
  @override
  final FaMission? mission;

  @override
  String toString() {
    return 'MissionDetailState(isLoading: $isLoading, isError: $isError, user: $user, mission: $mission)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MissionDetailStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.mission, mission) || other.mission == mission));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, isLoading, isError, user, mission);

  /// Create a copy of MissionDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MissionDetailStateImplCopyWith<_$MissionDetailStateImpl> get copyWith =>
      __$$MissionDetailStateImplCopyWithImpl<_$MissionDetailStateImpl>(
          this, _$identity);
}

abstract class _MissionDetailState implements MissionDetailState {
  const factory _MissionDetailState(
      {final bool isLoading,
      final bool isError,
      final FAUser? user,
      final FaMission? mission}) = _$MissionDetailStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isError;
  @override
  FAUser? get user;
  @override
  FaMission? get mission;

  /// Create a copy of MissionDetailState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MissionDetailStateImplCopyWith<_$MissionDetailStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
