// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_config_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$GameConfigEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Load value) load,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Load value)? load,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Load value)? load,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameConfigEventCopyWith<$Res> {
  factory $GameConfigEventCopyWith(
          GameConfigEvent value, $Res Function(GameConfigEvent) then) =
      _$GameConfigEventCopyWithImpl<$Res, GameConfigEvent>;
}

/// @nodoc
class _$GameConfigEventCopyWithImpl<$Res, $Val extends GameConfigEvent>
    implements $GameConfigEventCopyWith<$Res> {
  _$GameConfigEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GameConfigEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadImplCopyWith<$Res> {
  factory _$$LoadImplCopyWith(
          _$LoadImpl value, $Res Function(_$LoadImpl) then) =
      __$$LoadImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadImplCopyWithImpl<$Res>
    extends _$GameConfigEventCopyWithImpl<$Res, _$LoadImpl>
    implements _$$LoadImplCopyWith<$Res> {
  __$$LoadImplCopyWithImpl(_$LoadImpl _value, $Res Function(_$LoadImpl) _then)
      : super(_value, _then);

  /// Create a copy of GameConfigEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadImpl implements _Load {
  const _$LoadImpl();

  @override
  String toString() {
    return 'GameConfigEvent.load()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
  }) {
    return load();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
  }) {
    return load?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    required TResult orElse(),
  }) {
    if (load != null) {
      return load();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Load value) load,
  }) {
    return load(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Load value)? load,
  }) {
    return load?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Load value)? load,
    required TResult orElse(),
  }) {
    if (load != null) {
      return load(this);
    }
    return orElse();
  }
}

abstract class _Load implements GameConfigEvent {
  const factory _Load() = _$LoadImpl;
}

/// @nodoc
mixin _$GameConfigState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isError => throw _privateConstructorUsedError;
  GameConfigScreenState get screenState => throw _privateConstructorUsedError;
  FaGameConfig? get config => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of GameConfigState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GameConfigStateCopyWith<GameConfigState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameConfigStateCopyWith<$Res> {
  factory $GameConfigStateCopyWith(
          GameConfigState value, $Res Function(GameConfigState) then) =
      _$GameConfigStateCopyWithImpl<$Res, GameConfigState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isError,
      GameConfigScreenState screenState,
      FaGameConfig? config,
      String? errorMessage});

  $FaGameConfigCopyWith<$Res>? get config;
}

/// @nodoc
class _$GameConfigStateCopyWithImpl<$Res, $Val extends GameConfigState>
    implements $GameConfigStateCopyWith<$Res> {
  _$GameConfigStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GameConfigState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? screenState = null,
    Object? config = freezed,
    Object? errorMessage = freezed,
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
      screenState: null == screenState
          ? _value.screenState
          : screenState // ignore: cast_nullable_to_non_nullable
              as GameConfigScreenState,
      config: freezed == config
          ? _value.config
          : config // ignore: cast_nullable_to_non_nullable
              as FaGameConfig?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of GameConfigState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaGameConfigCopyWith<$Res>? get config {
    if (_value.config == null) {
      return null;
    }

    return $FaGameConfigCopyWith<$Res>(_value.config!, (value) {
      return _then(_value.copyWith(config: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GameConfigStateImplCopyWith<$Res>
    implements $GameConfigStateCopyWith<$Res> {
  factory _$$GameConfigStateImplCopyWith(_$GameConfigStateImpl value,
          $Res Function(_$GameConfigStateImpl) then) =
      __$$GameConfigStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isError,
      GameConfigScreenState screenState,
      FaGameConfig? config,
      String? errorMessage});

  @override
  $FaGameConfigCopyWith<$Res>? get config;
}

/// @nodoc
class __$$GameConfigStateImplCopyWithImpl<$Res>
    extends _$GameConfigStateCopyWithImpl<$Res, _$GameConfigStateImpl>
    implements _$$GameConfigStateImplCopyWith<$Res> {
  __$$GameConfigStateImplCopyWithImpl(
      _$GameConfigStateImpl _value, $Res Function(_$GameConfigStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of GameConfigState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? screenState = null,
    Object? config = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_$GameConfigStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: null == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as bool,
      screenState: null == screenState
          ? _value.screenState
          : screenState // ignore: cast_nullable_to_non_nullable
              as GameConfigScreenState,
      config: freezed == config
          ? _value.config
          : config // ignore: cast_nullable_to_non_nullable
              as FaGameConfig?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$GameConfigStateImpl implements _GameConfigState {
  const _$GameConfigStateImpl(
      {this.isLoading = false,
      this.isError = false,
      this.screenState = GameConfigScreenState.loading,
      this.config,
      this.errorMessage});

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isError;
  @override
  @JsonKey()
  final GameConfigScreenState screenState;
  @override
  final FaGameConfig? config;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'GameConfigState(isLoading: $isLoading, isError: $isError, screenState: $screenState, config: $config, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameConfigStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.screenState, screenState) ||
                other.screenState == screenState) &&
            (identical(other.config, config) || other.config == config) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, isLoading, isError, screenState, config, errorMessage);

  /// Create a copy of GameConfigState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GameConfigStateImplCopyWith<_$GameConfigStateImpl> get copyWith =>
      __$$GameConfigStateImplCopyWithImpl<_$GameConfigStateImpl>(
          this, _$identity);
}

abstract class _GameConfigState implements GameConfigState {
  const factory _GameConfigState(
      {final bool isLoading,
      final bool isError,
      final GameConfigScreenState screenState,
      final FaGameConfig? config,
      final String? errorMessage}) = _$GameConfigStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isError;
  @override
  GameConfigScreenState get screenState;
  @override
  FaGameConfig? get config;
  @override
  String? get errorMessage;

  /// Create a copy of GameConfigState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GameConfigStateImplCopyWith<_$GameConfigStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
