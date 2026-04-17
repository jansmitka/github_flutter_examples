// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'missions_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MissionsEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user) init,
    required TResult Function(List<FaMission> missions) missionsChanged,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user)? init,
    TResult? Function(List<FaMission> missions)? missionsChanged,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user)? init,
    TResult Function(List<FaMission> missions)? missionsChanged,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_MissionsChanged value) missionsChanged,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_MissionsChanged value)? missionsChanged,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_MissionsChanged value)? missionsChanged,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MissionsEventCopyWith<$Res> {
  factory $MissionsEventCopyWith(
          MissionsEvent value, $Res Function(MissionsEvent) then) =
      _$MissionsEventCopyWithImpl<$Res, MissionsEvent>;
}

/// @nodoc
class _$MissionsEventCopyWithImpl<$Res, $Val extends MissionsEvent>
    implements $MissionsEventCopyWith<$Res> {
  _$MissionsEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MissionsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitImplCopyWith<$Res> {
  factory _$$InitImplCopyWith(
          _$InitImpl value, $Res Function(_$InitImpl) then) =
      __$$InitImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FAUser user});

  $FAUserCopyWith<$Res> get user;
}

/// @nodoc
class __$$InitImplCopyWithImpl<$Res>
    extends _$MissionsEventCopyWithImpl<$Res, _$InitImpl>
    implements _$$InitImplCopyWith<$Res> {
  __$$InitImplCopyWithImpl(_$InitImpl _value, $Res Function(_$InitImpl) _then)
      : super(_value, _then);

  /// Create a copy of MissionsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
  }) {
    return _then(_$InitImpl(
      null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as FAUser,
    ));
  }

  /// Create a copy of MissionsEvent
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

class _$InitImpl implements _Init {
  const _$InitImpl(this.user);

  @override
  final FAUser user;

  @override
  String toString() {
    return 'MissionsEvent.init(user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitImpl &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  /// Create a copy of MissionsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
      __$$InitImplCopyWithImpl<_$InitImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user) init,
    required TResult Function(List<FaMission> missions) missionsChanged,
  }) {
    return init(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user)? init,
    TResult? Function(List<FaMission> missions)? missionsChanged,
  }) {
    return init?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user)? init,
    TResult Function(List<FaMission> missions)? missionsChanged,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_MissionsChanged value) missionsChanged,
  }) {
    return init(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_MissionsChanged value)? missionsChanged,
  }) {
    return init?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_MissionsChanged value)? missionsChanged,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(this);
    }
    return orElse();
  }
}

abstract class _Init implements MissionsEvent {
  const factory _Init(final FAUser user) = _$InitImpl;

  FAUser get user;

  /// Create a copy of MissionsEvent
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
  $Res call({List<FaMission> missions});
}

/// @nodoc
class __$$MissionsChangedImplCopyWithImpl<$Res>
    extends _$MissionsEventCopyWithImpl<$Res, _$MissionsChangedImpl>
    implements _$$MissionsChangedImplCopyWith<$Res> {
  __$$MissionsChangedImplCopyWithImpl(
      _$MissionsChangedImpl _value, $Res Function(_$MissionsChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of MissionsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? missions = null,
  }) {
    return _then(_$MissionsChangedImpl(
      null == missions
          ? _value._missions
          : missions // ignore: cast_nullable_to_non_nullable
              as List<FaMission>,
    ));
  }
}

/// @nodoc

class _$MissionsChangedImpl implements _MissionsChanged {
  const _$MissionsChangedImpl(final List<FaMission> missions)
      : _missions = missions;

  final List<FaMission> _missions;
  @override
  List<FaMission> get missions {
    if (_missions is EqualUnmodifiableListView) return _missions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_missions);
  }

  @override
  String toString() {
    return 'MissionsEvent.missionsChanged(missions: $missions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MissionsChangedImpl &&
            const DeepCollectionEquality().equals(other._missions, _missions));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_missions));

  /// Create a copy of MissionsEvent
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
    required TResult Function(FAUser user) init,
    required TResult Function(List<FaMission> missions) missionsChanged,
  }) {
    return missionsChanged(missions);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user)? init,
    TResult? Function(List<FaMission> missions)? missionsChanged,
  }) {
    return missionsChanged?.call(missions);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user)? init,
    TResult Function(List<FaMission> missions)? missionsChanged,
    required TResult orElse(),
  }) {
    if (missionsChanged != null) {
      return missionsChanged(missions);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_MissionsChanged value) missionsChanged,
  }) {
    return missionsChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_MissionsChanged value)? missionsChanged,
  }) {
    return missionsChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_MissionsChanged value)? missionsChanged,
    required TResult orElse(),
  }) {
    if (missionsChanged != null) {
      return missionsChanged(this);
    }
    return orElse();
  }
}

abstract class _MissionsChanged implements MissionsEvent {
  const factory _MissionsChanged(final List<FaMission> missions) =
      _$MissionsChangedImpl;

  List<FaMission> get missions;

  /// Create a copy of MissionsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MissionsChangedImplCopyWith<_$MissionsChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$MissionsState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isError => throw _privateConstructorUsedError;
  FAUser? get user => throw _privateConstructorUsedError;
  FaGameConfig? get gameConfig => throw _privateConstructorUsedError;
  List<FaMission> get playersMissions => throw _privateConstructorUsedError;

  /// Create a copy of MissionsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MissionsStateCopyWith<MissionsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MissionsStateCopyWith<$Res> {
  factory $MissionsStateCopyWith(
          MissionsState value, $Res Function(MissionsState) then) =
      _$MissionsStateCopyWithImpl<$Res, MissionsState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isError,
      FAUser? user,
      FaGameConfig? gameConfig,
      List<FaMission> playersMissions});

  $FAUserCopyWith<$Res>? get user;
  $FaGameConfigCopyWith<$Res>? get gameConfig;
}

/// @nodoc
class _$MissionsStateCopyWithImpl<$Res, $Val extends MissionsState>
    implements $MissionsStateCopyWith<$Res> {
  _$MissionsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MissionsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? user = freezed,
    Object? gameConfig = freezed,
    Object? playersMissions = null,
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
      gameConfig: freezed == gameConfig
          ? _value.gameConfig
          : gameConfig // ignore: cast_nullable_to_non_nullable
              as FaGameConfig?,
      playersMissions: null == playersMissions
          ? _value.playersMissions
          : playersMissions // ignore: cast_nullable_to_non_nullable
              as List<FaMission>,
    ) as $Val);
  }

  /// Create a copy of MissionsState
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

  /// Create a copy of MissionsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaGameConfigCopyWith<$Res>? get gameConfig {
    if (_value.gameConfig == null) {
      return null;
    }

    return $FaGameConfigCopyWith<$Res>(_value.gameConfig!, (value) {
      return _then(_value.copyWith(gameConfig: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MissionsStateImplCopyWith<$Res>
    implements $MissionsStateCopyWith<$Res> {
  factory _$$MissionsStateImplCopyWith(
          _$MissionsStateImpl value, $Res Function(_$MissionsStateImpl) then) =
      __$$MissionsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isError,
      FAUser? user,
      FaGameConfig? gameConfig,
      List<FaMission> playersMissions});

  @override
  $FAUserCopyWith<$Res>? get user;
  @override
  $FaGameConfigCopyWith<$Res>? get gameConfig;
}

/// @nodoc
class __$$MissionsStateImplCopyWithImpl<$Res>
    extends _$MissionsStateCopyWithImpl<$Res, _$MissionsStateImpl>
    implements _$$MissionsStateImplCopyWith<$Res> {
  __$$MissionsStateImplCopyWithImpl(
      _$MissionsStateImpl _value, $Res Function(_$MissionsStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of MissionsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? user = freezed,
    Object? gameConfig = freezed,
    Object? playersMissions = null,
  }) {
    return _then(_$MissionsStateImpl(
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
      gameConfig: freezed == gameConfig
          ? _value.gameConfig
          : gameConfig // ignore: cast_nullable_to_non_nullable
              as FaGameConfig?,
      playersMissions: null == playersMissions
          ? _value._playersMissions
          : playersMissions // ignore: cast_nullable_to_non_nullable
              as List<FaMission>,
    ));
  }
}

/// @nodoc

class _$MissionsStateImpl implements _MissionsState {
  const _$MissionsStateImpl(
      {this.isLoading = false,
      this.isError = false,
      this.user = null,
      this.gameConfig = null,
      final List<FaMission> playersMissions = const <FaMission>[]})
      : _playersMissions = playersMissions;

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
  @JsonKey()
  final FaGameConfig? gameConfig;
  final List<FaMission> _playersMissions;
  @override
  @JsonKey()
  List<FaMission> get playersMissions {
    if (_playersMissions is EqualUnmodifiableListView) return _playersMissions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_playersMissions);
  }

  @override
  String toString() {
    return 'MissionsState(isLoading: $isLoading, isError: $isError, user: $user, gameConfig: $gameConfig, playersMissions: $playersMissions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MissionsStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.gameConfig, gameConfig) ||
                other.gameConfig == gameConfig) &&
            const DeepCollectionEquality()
                .equals(other._playersMissions, _playersMissions));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, user,
      gameConfig, const DeepCollectionEquality().hash(_playersMissions));

  /// Create a copy of MissionsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MissionsStateImplCopyWith<_$MissionsStateImpl> get copyWith =>
      __$$MissionsStateImplCopyWithImpl<_$MissionsStateImpl>(this, _$identity);
}

abstract class _MissionsState implements MissionsState {
  const factory _MissionsState(
      {final bool isLoading,
      final bool isError,
      final FAUser? user,
      final FaGameConfig? gameConfig,
      final List<FaMission> playersMissions}) = _$MissionsStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isError;
  @override
  FAUser? get user;
  @override
  FaGameConfig? get gameConfig;
  @override
  List<FaMission> get playersMissions;

  /// Create a copy of MissionsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MissionsStateImplCopyWith<_$MissionsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
