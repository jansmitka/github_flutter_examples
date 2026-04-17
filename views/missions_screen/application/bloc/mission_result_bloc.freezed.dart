// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mission_result_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MissionResultEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user, FaMission mission) init,
    required TResult Function(GlobalKey<State<StatefulWidget>> key)
        addKeyToCreature,
    required TResult Function(GlobalKey<State<StatefulWidget>> key)
        addKeyToObjective,
    required TResult Function() startMission,
    required TResult Function() progressToNextStep,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaMission mission)? init,
    TResult? Function(GlobalKey<State<StatefulWidget>> key)? addKeyToCreature,
    TResult? Function(GlobalKey<State<StatefulWidget>> key)? addKeyToObjective,
    TResult? Function()? startMission,
    TResult? Function()? progressToNextStep,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaMission mission)? init,
    TResult Function(GlobalKey<State<StatefulWidget>> key)? addKeyToCreature,
    TResult Function(GlobalKey<State<StatefulWidget>> key)? addKeyToObjective,
    TResult Function()? startMission,
    TResult Function()? progressToNextStep,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_AddKeyToCreature value) addKeyToCreature,
    required TResult Function(_AddKeyToObjective value) addKeyToObjective,
    required TResult Function(_StartMission value) startMission,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_AddKeyToCreature value)? addKeyToCreature,
    TResult? Function(_AddKeyToObjective value)? addKeyToObjective,
    TResult? Function(_StartMission value)? startMission,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_AddKeyToCreature value)? addKeyToCreature,
    TResult Function(_AddKeyToObjective value)? addKeyToObjective,
    TResult Function(_StartMission value)? startMission,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MissionResultEventCopyWith<$Res> {
  factory $MissionResultEventCopyWith(
          MissionResultEvent value, $Res Function(MissionResultEvent) then) =
      _$MissionResultEventCopyWithImpl<$Res, MissionResultEvent>;
}

/// @nodoc
class _$MissionResultEventCopyWithImpl<$Res, $Val extends MissionResultEvent>
    implements $MissionResultEventCopyWith<$Res> {
  _$MissionResultEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MissionResultEvent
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
    extends _$MissionResultEventCopyWithImpl<$Res, _$InitImpl>
    implements _$$InitImplCopyWith<$Res> {
  __$$InitImplCopyWithImpl(_$InitImpl _value, $Res Function(_$InitImpl) _then)
      : super(_value, _then);

  /// Create a copy of MissionResultEvent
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

  /// Create a copy of MissionResultEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FAUserCopyWith<$Res> get user {
    return $FAUserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value));
    });
  }

  /// Create a copy of MissionResultEvent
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
    return 'MissionResultEvent.init(user: $user, mission: $mission)';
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

  /// Create a copy of MissionResultEvent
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
    required TResult Function(GlobalKey<State<StatefulWidget>> key)
        addKeyToCreature,
    required TResult Function(GlobalKey<State<StatefulWidget>> key)
        addKeyToObjective,
    required TResult Function() startMission,
    required TResult Function() progressToNextStep,
  }) {
    return init(user, mission);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaMission mission)? init,
    TResult? Function(GlobalKey<State<StatefulWidget>> key)? addKeyToCreature,
    TResult? Function(GlobalKey<State<StatefulWidget>> key)? addKeyToObjective,
    TResult? Function()? startMission,
    TResult? Function()? progressToNextStep,
  }) {
    return init?.call(user, mission);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaMission mission)? init,
    TResult Function(GlobalKey<State<StatefulWidget>> key)? addKeyToCreature,
    TResult Function(GlobalKey<State<StatefulWidget>> key)? addKeyToObjective,
    TResult Function()? startMission,
    TResult Function()? progressToNextStep,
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
    required TResult Function(_AddKeyToCreature value) addKeyToCreature,
    required TResult Function(_AddKeyToObjective value) addKeyToObjective,
    required TResult Function(_StartMission value) startMission,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
  }) {
    return init(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_AddKeyToCreature value)? addKeyToCreature,
    TResult? Function(_AddKeyToObjective value)? addKeyToObjective,
    TResult? Function(_StartMission value)? startMission,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
  }) {
    return init?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_AddKeyToCreature value)? addKeyToCreature,
    TResult Function(_AddKeyToObjective value)? addKeyToObjective,
    TResult Function(_StartMission value)? startMission,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(this);
    }
    return orElse();
  }
}

abstract class _Init implements MissionResultEvent {
  const factory _Init(final FAUser user, final FaMission mission) = _$InitImpl;

  FAUser get user;
  FaMission get mission;

  /// Create a copy of MissionResultEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AddKeyToCreatureImplCopyWith<$Res> {
  factory _$$AddKeyToCreatureImplCopyWith(_$AddKeyToCreatureImpl value,
          $Res Function(_$AddKeyToCreatureImpl) then) =
      __$$AddKeyToCreatureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({GlobalKey<State<StatefulWidget>> key});
}

/// @nodoc
class __$$AddKeyToCreatureImplCopyWithImpl<$Res>
    extends _$MissionResultEventCopyWithImpl<$Res, _$AddKeyToCreatureImpl>
    implements _$$AddKeyToCreatureImplCopyWith<$Res> {
  __$$AddKeyToCreatureImplCopyWithImpl(_$AddKeyToCreatureImpl _value,
      $Res Function(_$AddKeyToCreatureImpl) _then)
      : super(_value, _then);

  /// Create a copy of MissionResultEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
  }) {
    return _then(_$AddKeyToCreatureImpl(
      null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as GlobalKey<State<StatefulWidget>>,
    ));
  }
}

/// @nodoc

class _$AddKeyToCreatureImpl implements _AddKeyToCreature {
  const _$AddKeyToCreatureImpl(this.key);

  @override
  final GlobalKey<State<StatefulWidget>> key;

  @override
  String toString() {
    return 'MissionResultEvent.addKeyToCreature(key: $key)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddKeyToCreatureImpl &&
            (identical(other.key, key) || other.key == key));
  }

  @override
  int get hashCode => Object.hash(runtimeType, key);

  /// Create a copy of MissionResultEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddKeyToCreatureImplCopyWith<_$AddKeyToCreatureImpl> get copyWith =>
      __$$AddKeyToCreatureImplCopyWithImpl<_$AddKeyToCreatureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user, FaMission mission) init,
    required TResult Function(GlobalKey<State<StatefulWidget>> key)
        addKeyToCreature,
    required TResult Function(GlobalKey<State<StatefulWidget>> key)
        addKeyToObjective,
    required TResult Function() startMission,
    required TResult Function() progressToNextStep,
  }) {
    return addKeyToCreature(key);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaMission mission)? init,
    TResult? Function(GlobalKey<State<StatefulWidget>> key)? addKeyToCreature,
    TResult? Function(GlobalKey<State<StatefulWidget>> key)? addKeyToObjective,
    TResult? Function()? startMission,
    TResult? Function()? progressToNextStep,
  }) {
    return addKeyToCreature?.call(key);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaMission mission)? init,
    TResult Function(GlobalKey<State<StatefulWidget>> key)? addKeyToCreature,
    TResult Function(GlobalKey<State<StatefulWidget>> key)? addKeyToObjective,
    TResult Function()? startMission,
    TResult Function()? progressToNextStep,
    required TResult orElse(),
  }) {
    if (addKeyToCreature != null) {
      return addKeyToCreature(key);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_AddKeyToCreature value) addKeyToCreature,
    required TResult Function(_AddKeyToObjective value) addKeyToObjective,
    required TResult Function(_StartMission value) startMission,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
  }) {
    return addKeyToCreature(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_AddKeyToCreature value)? addKeyToCreature,
    TResult? Function(_AddKeyToObjective value)? addKeyToObjective,
    TResult? Function(_StartMission value)? startMission,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
  }) {
    return addKeyToCreature?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_AddKeyToCreature value)? addKeyToCreature,
    TResult Function(_AddKeyToObjective value)? addKeyToObjective,
    TResult Function(_StartMission value)? startMission,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    required TResult orElse(),
  }) {
    if (addKeyToCreature != null) {
      return addKeyToCreature(this);
    }
    return orElse();
  }
}

abstract class _AddKeyToCreature implements MissionResultEvent {
  const factory _AddKeyToCreature(final GlobalKey<State<StatefulWidget>> key) =
      _$AddKeyToCreatureImpl;

  GlobalKey<State<StatefulWidget>> get key;

  /// Create a copy of MissionResultEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddKeyToCreatureImplCopyWith<_$AddKeyToCreatureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AddKeyToObjectiveImplCopyWith<$Res> {
  factory _$$AddKeyToObjectiveImplCopyWith(_$AddKeyToObjectiveImpl value,
          $Res Function(_$AddKeyToObjectiveImpl) then) =
      __$$AddKeyToObjectiveImplCopyWithImpl<$Res>;
  @useResult
  $Res call({GlobalKey<State<StatefulWidget>> key});
}

/// @nodoc
class __$$AddKeyToObjectiveImplCopyWithImpl<$Res>
    extends _$MissionResultEventCopyWithImpl<$Res, _$AddKeyToObjectiveImpl>
    implements _$$AddKeyToObjectiveImplCopyWith<$Res> {
  __$$AddKeyToObjectiveImplCopyWithImpl(_$AddKeyToObjectiveImpl _value,
      $Res Function(_$AddKeyToObjectiveImpl) _then)
      : super(_value, _then);

  /// Create a copy of MissionResultEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
  }) {
    return _then(_$AddKeyToObjectiveImpl(
      null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as GlobalKey<State<StatefulWidget>>,
    ));
  }
}

/// @nodoc

class _$AddKeyToObjectiveImpl implements _AddKeyToObjective {
  const _$AddKeyToObjectiveImpl(this.key);

  @override
  final GlobalKey<State<StatefulWidget>> key;

  @override
  String toString() {
    return 'MissionResultEvent.addKeyToObjective(key: $key)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddKeyToObjectiveImpl &&
            (identical(other.key, key) || other.key == key));
  }

  @override
  int get hashCode => Object.hash(runtimeType, key);

  /// Create a copy of MissionResultEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddKeyToObjectiveImplCopyWith<_$AddKeyToObjectiveImpl> get copyWith =>
      __$$AddKeyToObjectiveImplCopyWithImpl<_$AddKeyToObjectiveImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user, FaMission mission) init,
    required TResult Function(GlobalKey<State<StatefulWidget>> key)
        addKeyToCreature,
    required TResult Function(GlobalKey<State<StatefulWidget>> key)
        addKeyToObjective,
    required TResult Function() startMission,
    required TResult Function() progressToNextStep,
  }) {
    return addKeyToObjective(key);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaMission mission)? init,
    TResult? Function(GlobalKey<State<StatefulWidget>> key)? addKeyToCreature,
    TResult? Function(GlobalKey<State<StatefulWidget>> key)? addKeyToObjective,
    TResult? Function()? startMission,
    TResult? Function()? progressToNextStep,
  }) {
    return addKeyToObjective?.call(key);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaMission mission)? init,
    TResult Function(GlobalKey<State<StatefulWidget>> key)? addKeyToCreature,
    TResult Function(GlobalKey<State<StatefulWidget>> key)? addKeyToObjective,
    TResult Function()? startMission,
    TResult Function()? progressToNextStep,
    required TResult orElse(),
  }) {
    if (addKeyToObjective != null) {
      return addKeyToObjective(key);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_AddKeyToCreature value) addKeyToCreature,
    required TResult Function(_AddKeyToObjective value) addKeyToObjective,
    required TResult Function(_StartMission value) startMission,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
  }) {
    return addKeyToObjective(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_AddKeyToCreature value)? addKeyToCreature,
    TResult? Function(_AddKeyToObjective value)? addKeyToObjective,
    TResult? Function(_StartMission value)? startMission,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
  }) {
    return addKeyToObjective?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_AddKeyToCreature value)? addKeyToCreature,
    TResult Function(_AddKeyToObjective value)? addKeyToObjective,
    TResult Function(_StartMission value)? startMission,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    required TResult orElse(),
  }) {
    if (addKeyToObjective != null) {
      return addKeyToObjective(this);
    }
    return orElse();
  }
}

abstract class _AddKeyToObjective implements MissionResultEvent {
  const factory _AddKeyToObjective(final GlobalKey<State<StatefulWidget>> key) =
      _$AddKeyToObjectiveImpl;

  GlobalKey<State<StatefulWidget>> get key;

  /// Create a copy of MissionResultEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddKeyToObjectiveImplCopyWith<_$AddKeyToObjectiveImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StartMissionImplCopyWith<$Res> {
  factory _$$StartMissionImplCopyWith(
          _$StartMissionImpl value, $Res Function(_$StartMissionImpl) then) =
      __$$StartMissionImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartMissionImplCopyWithImpl<$Res>
    extends _$MissionResultEventCopyWithImpl<$Res, _$StartMissionImpl>
    implements _$$StartMissionImplCopyWith<$Res> {
  __$$StartMissionImplCopyWithImpl(
      _$StartMissionImpl _value, $Res Function(_$StartMissionImpl) _then)
      : super(_value, _then);

  /// Create a copy of MissionResultEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartMissionImpl implements _StartMission {
  const _$StartMissionImpl();

  @override
  String toString() {
    return 'MissionResultEvent.startMission()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartMissionImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user, FaMission mission) init,
    required TResult Function(GlobalKey<State<StatefulWidget>> key)
        addKeyToCreature,
    required TResult Function(GlobalKey<State<StatefulWidget>> key)
        addKeyToObjective,
    required TResult Function() startMission,
    required TResult Function() progressToNextStep,
  }) {
    return startMission();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaMission mission)? init,
    TResult? Function(GlobalKey<State<StatefulWidget>> key)? addKeyToCreature,
    TResult? Function(GlobalKey<State<StatefulWidget>> key)? addKeyToObjective,
    TResult? Function()? startMission,
    TResult? Function()? progressToNextStep,
  }) {
    return startMission?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaMission mission)? init,
    TResult Function(GlobalKey<State<StatefulWidget>> key)? addKeyToCreature,
    TResult Function(GlobalKey<State<StatefulWidget>> key)? addKeyToObjective,
    TResult Function()? startMission,
    TResult Function()? progressToNextStep,
    required TResult orElse(),
  }) {
    if (startMission != null) {
      return startMission();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_AddKeyToCreature value) addKeyToCreature,
    required TResult Function(_AddKeyToObjective value) addKeyToObjective,
    required TResult Function(_StartMission value) startMission,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
  }) {
    return startMission(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_AddKeyToCreature value)? addKeyToCreature,
    TResult? Function(_AddKeyToObjective value)? addKeyToObjective,
    TResult? Function(_StartMission value)? startMission,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
  }) {
    return startMission?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_AddKeyToCreature value)? addKeyToCreature,
    TResult Function(_AddKeyToObjective value)? addKeyToObjective,
    TResult Function(_StartMission value)? startMission,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    required TResult orElse(),
  }) {
    if (startMission != null) {
      return startMission(this);
    }
    return orElse();
  }
}

abstract class _StartMission implements MissionResultEvent {
  const factory _StartMission() = _$StartMissionImpl;
}

/// @nodoc
abstract class _$$ProgressToNextStepImplCopyWith<$Res> {
  factory _$$ProgressToNextStepImplCopyWith(_$ProgressToNextStepImpl value,
          $Res Function(_$ProgressToNextStepImpl) then) =
      __$$ProgressToNextStepImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ProgressToNextStepImplCopyWithImpl<$Res>
    extends _$MissionResultEventCopyWithImpl<$Res, _$ProgressToNextStepImpl>
    implements _$$ProgressToNextStepImplCopyWith<$Res> {
  __$$ProgressToNextStepImplCopyWithImpl(_$ProgressToNextStepImpl _value,
      $Res Function(_$ProgressToNextStepImpl) _then)
      : super(_value, _then);

  /// Create a copy of MissionResultEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ProgressToNextStepImpl implements _ProgressToNextStep {
  const _$ProgressToNextStepImpl();

  @override
  String toString() {
    return 'MissionResultEvent.progressToNextStep()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ProgressToNextStepImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user, FaMission mission) init,
    required TResult Function(GlobalKey<State<StatefulWidget>> key)
        addKeyToCreature,
    required TResult Function(GlobalKey<State<StatefulWidget>> key)
        addKeyToObjective,
    required TResult Function() startMission,
    required TResult Function() progressToNextStep,
  }) {
    return progressToNextStep();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaMission mission)? init,
    TResult? Function(GlobalKey<State<StatefulWidget>> key)? addKeyToCreature,
    TResult? Function(GlobalKey<State<StatefulWidget>> key)? addKeyToObjective,
    TResult? Function()? startMission,
    TResult? Function()? progressToNextStep,
  }) {
    return progressToNextStep?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaMission mission)? init,
    TResult Function(GlobalKey<State<StatefulWidget>> key)? addKeyToCreature,
    TResult Function(GlobalKey<State<StatefulWidget>> key)? addKeyToObjective,
    TResult Function()? startMission,
    TResult Function()? progressToNextStep,
    required TResult orElse(),
  }) {
    if (progressToNextStep != null) {
      return progressToNextStep();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_AddKeyToCreature value) addKeyToCreature,
    required TResult Function(_AddKeyToObjective value) addKeyToObjective,
    required TResult Function(_StartMission value) startMission,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
  }) {
    return progressToNextStep(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_AddKeyToCreature value)? addKeyToCreature,
    TResult? Function(_AddKeyToObjective value)? addKeyToObjective,
    TResult? Function(_StartMission value)? startMission,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
  }) {
    return progressToNextStep?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_AddKeyToCreature value)? addKeyToCreature,
    TResult Function(_AddKeyToObjective value)? addKeyToObjective,
    TResult Function(_StartMission value)? startMission,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    required TResult orElse(),
  }) {
    if (progressToNextStep != null) {
      return progressToNextStep(this);
    }
    return orElse();
  }
}

abstract class _ProgressToNextStep implements MissionResultEvent {
  const factory _ProgressToNextStep() = _$ProgressToNextStepImpl;
}

/// @nodoc
mixin _$MissionResultState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isMissionCalculating => throw _privateConstructorUsedError;
  bool get isError => throw _privateConstructorUsedError;
  FAUser? get user => throw _privateConstructorUsedError;
  FaMission? get mission => throw _privateConstructorUsedError;
  FaLoadout? get loadout => throw _privateConstructorUsedError;
  List<GlobalKey<State<StatefulWidget>>> get creaturesKeys =>
      throw _privateConstructorUsedError;
  List<GlobalKey<State<StatefulWidget>>> get objectivesKeys =>
      throw _privateConstructorUsedError;
  List<FaCreature> get allCreatures => throw _privateConstructorUsedError;
  List<FaMissionObjective> get allObjectives =>
      throw _privateConstructorUsedError;
  FaCreature? get activeCreature => throw _privateConstructorUsedError;
  FaMissionObjective? get activeObjective => throw _privateConstructorUsedError;
  List<FaCreature> get waitingCreatures => throw _privateConstructorUsedError;
  List<FaMissionObjective> get pendingObjectives =>
      throw _privateConstructorUsedError;
  List<CreatureTrait> get playerCombatTraits =>
      throw _privateConstructorUsedError;
  double get currentSuccessRate => throw _privateConstructorUsedError;
  double get playerCp => throw _privateConstructorUsedError;
  double get objectiveCp => throw _privateConstructorUsedError;
  bool? get currentStepPlayerWins => throw _privateConstructorUsedError;
  bool get playerWon => throw _privateConstructorUsedError;
  bool get playerLost => throw _privateConstructorUsedError;
  MissionProgress get missionProgress => throw _privateConstructorUsedError;
  int get stepToken => throw _privateConstructorUsedError;

  /// Create a copy of MissionResultState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MissionResultStateCopyWith<MissionResultState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MissionResultStateCopyWith<$Res> {
  factory $MissionResultStateCopyWith(
          MissionResultState value, $Res Function(MissionResultState) then) =
      _$MissionResultStateCopyWithImpl<$Res, MissionResultState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isMissionCalculating,
      bool isError,
      FAUser? user,
      FaMission? mission,
      FaLoadout? loadout,
      List<GlobalKey<State<StatefulWidget>>> creaturesKeys,
      List<GlobalKey<State<StatefulWidget>>> objectivesKeys,
      List<FaCreature> allCreatures,
      List<FaMissionObjective> allObjectives,
      FaCreature? activeCreature,
      FaMissionObjective? activeObjective,
      List<FaCreature> waitingCreatures,
      List<FaMissionObjective> pendingObjectives,
      List<CreatureTrait> playerCombatTraits,
      double currentSuccessRate,
      double playerCp,
      double objectiveCp,
      bool? currentStepPlayerWins,
      bool playerWon,
      bool playerLost,
      MissionProgress missionProgress,
      int stepToken});

  $FAUserCopyWith<$Res>? get user;
  $FaMissionCopyWith<$Res>? get mission;
  $FaLoadoutCopyWith<$Res>? get loadout;
  $FaCreatureCopyWith<$Res>? get activeCreature;
  $FaMissionObjectiveCopyWith<$Res>? get activeObjective;
}

/// @nodoc
class _$MissionResultStateCopyWithImpl<$Res, $Val extends MissionResultState>
    implements $MissionResultStateCopyWith<$Res> {
  _$MissionResultStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MissionResultState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isMissionCalculating = null,
    Object? isError = null,
    Object? user = freezed,
    Object? mission = freezed,
    Object? loadout = freezed,
    Object? creaturesKeys = null,
    Object? objectivesKeys = null,
    Object? allCreatures = null,
    Object? allObjectives = null,
    Object? activeCreature = freezed,
    Object? activeObjective = freezed,
    Object? waitingCreatures = null,
    Object? pendingObjectives = null,
    Object? playerCombatTraits = null,
    Object? currentSuccessRate = null,
    Object? playerCp = null,
    Object? objectiveCp = null,
    Object? currentStepPlayerWins = freezed,
    Object? playerWon = null,
    Object? playerLost = null,
    Object? missionProgress = null,
    Object? stepToken = null,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isMissionCalculating: null == isMissionCalculating
          ? _value.isMissionCalculating
          : isMissionCalculating // ignore: cast_nullable_to_non_nullable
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
      loadout: freezed == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout?,
      creaturesKeys: null == creaturesKeys
          ? _value.creaturesKeys
          : creaturesKeys // ignore: cast_nullable_to_non_nullable
              as List<GlobalKey<State<StatefulWidget>>>,
      objectivesKeys: null == objectivesKeys
          ? _value.objectivesKeys
          : objectivesKeys // ignore: cast_nullable_to_non_nullable
              as List<GlobalKey<State<StatefulWidget>>>,
      allCreatures: null == allCreatures
          ? _value.allCreatures
          : allCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      allObjectives: null == allObjectives
          ? _value.allObjectives
          : allObjectives // ignore: cast_nullable_to_non_nullable
              as List<FaMissionObjective>,
      activeCreature: freezed == activeCreature
          ? _value.activeCreature
          : activeCreature // ignore: cast_nullable_to_non_nullable
              as FaCreature?,
      activeObjective: freezed == activeObjective
          ? _value.activeObjective
          : activeObjective // ignore: cast_nullable_to_non_nullable
              as FaMissionObjective?,
      waitingCreatures: null == waitingCreatures
          ? _value.waitingCreatures
          : waitingCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      pendingObjectives: null == pendingObjectives
          ? _value.pendingObjectives
          : pendingObjectives // ignore: cast_nullable_to_non_nullable
              as List<FaMissionObjective>,
      playerCombatTraits: null == playerCombatTraits
          ? _value.playerCombatTraits
          : playerCombatTraits // ignore: cast_nullable_to_non_nullable
              as List<CreatureTrait>,
      currentSuccessRate: null == currentSuccessRate
          ? _value.currentSuccessRate
          : currentSuccessRate // ignore: cast_nullable_to_non_nullable
              as double,
      playerCp: null == playerCp
          ? _value.playerCp
          : playerCp // ignore: cast_nullable_to_non_nullable
              as double,
      objectiveCp: null == objectiveCp
          ? _value.objectiveCp
          : objectiveCp // ignore: cast_nullable_to_non_nullable
              as double,
      currentStepPlayerWins: freezed == currentStepPlayerWins
          ? _value.currentStepPlayerWins
          : currentStepPlayerWins // ignore: cast_nullable_to_non_nullable
              as bool?,
      playerWon: null == playerWon
          ? _value.playerWon
          : playerWon // ignore: cast_nullable_to_non_nullable
              as bool,
      playerLost: null == playerLost
          ? _value.playerLost
          : playerLost // ignore: cast_nullable_to_non_nullable
              as bool,
      missionProgress: null == missionProgress
          ? _value.missionProgress
          : missionProgress // ignore: cast_nullable_to_non_nullable
              as MissionProgress,
      stepToken: null == stepToken
          ? _value.stepToken
          : stepToken // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  /// Create a copy of MissionResultState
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

  /// Create a copy of MissionResultState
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

  /// Create a copy of MissionResultState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaLoadoutCopyWith<$Res>? get loadout {
    if (_value.loadout == null) {
      return null;
    }

    return $FaLoadoutCopyWith<$Res>(_value.loadout!, (value) {
      return _then(_value.copyWith(loadout: value) as $Val);
    });
  }

  /// Create a copy of MissionResultState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaCreatureCopyWith<$Res>? get activeCreature {
    if (_value.activeCreature == null) {
      return null;
    }

    return $FaCreatureCopyWith<$Res>(_value.activeCreature!, (value) {
      return _then(_value.copyWith(activeCreature: value) as $Val);
    });
  }

  /// Create a copy of MissionResultState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaMissionObjectiveCopyWith<$Res>? get activeObjective {
    if (_value.activeObjective == null) {
      return null;
    }

    return $FaMissionObjectiveCopyWith<$Res>(_value.activeObjective!, (value) {
      return _then(_value.copyWith(activeObjective: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MissionResultStateImplCopyWith<$Res>
    implements $MissionResultStateCopyWith<$Res> {
  factory _$$MissionResultStateImplCopyWith(_$MissionResultStateImpl value,
          $Res Function(_$MissionResultStateImpl) then) =
      __$$MissionResultStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isMissionCalculating,
      bool isError,
      FAUser? user,
      FaMission? mission,
      FaLoadout? loadout,
      List<GlobalKey<State<StatefulWidget>>> creaturesKeys,
      List<GlobalKey<State<StatefulWidget>>> objectivesKeys,
      List<FaCreature> allCreatures,
      List<FaMissionObjective> allObjectives,
      FaCreature? activeCreature,
      FaMissionObjective? activeObjective,
      List<FaCreature> waitingCreatures,
      List<FaMissionObjective> pendingObjectives,
      List<CreatureTrait> playerCombatTraits,
      double currentSuccessRate,
      double playerCp,
      double objectiveCp,
      bool? currentStepPlayerWins,
      bool playerWon,
      bool playerLost,
      MissionProgress missionProgress,
      int stepToken});

  @override
  $FAUserCopyWith<$Res>? get user;
  @override
  $FaMissionCopyWith<$Res>? get mission;
  @override
  $FaLoadoutCopyWith<$Res>? get loadout;
  @override
  $FaCreatureCopyWith<$Res>? get activeCreature;
  @override
  $FaMissionObjectiveCopyWith<$Res>? get activeObjective;
}

/// @nodoc
class __$$MissionResultStateImplCopyWithImpl<$Res>
    extends _$MissionResultStateCopyWithImpl<$Res, _$MissionResultStateImpl>
    implements _$$MissionResultStateImplCopyWith<$Res> {
  __$$MissionResultStateImplCopyWithImpl(_$MissionResultStateImpl _value,
      $Res Function(_$MissionResultStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of MissionResultState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isMissionCalculating = null,
    Object? isError = null,
    Object? user = freezed,
    Object? mission = freezed,
    Object? loadout = freezed,
    Object? creaturesKeys = null,
    Object? objectivesKeys = null,
    Object? allCreatures = null,
    Object? allObjectives = null,
    Object? activeCreature = freezed,
    Object? activeObjective = freezed,
    Object? waitingCreatures = null,
    Object? pendingObjectives = null,
    Object? playerCombatTraits = null,
    Object? currentSuccessRate = null,
    Object? playerCp = null,
    Object? objectiveCp = null,
    Object? currentStepPlayerWins = freezed,
    Object? playerWon = null,
    Object? playerLost = null,
    Object? missionProgress = null,
    Object? stepToken = null,
  }) {
    return _then(_$MissionResultStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isMissionCalculating: null == isMissionCalculating
          ? _value.isMissionCalculating
          : isMissionCalculating // ignore: cast_nullable_to_non_nullable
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
      loadout: freezed == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout?,
      creaturesKeys: null == creaturesKeys
          ? _value._creaturesKeys
          : creaturesKeys // ignore: cast_nullable_to_non_nullable
              as List<GlobalKey<State<StatefulWidget>>>,
      objectivesKeys: null == objectivesKeys
          ? _value._objectivesKeys
          : objectivesKeys // ignore: cast_nullable_to_non_nullable
              as List<GlobalKey<State<StatefulWidget>>>,
      allCreatures: null == allCreatures
          ? _value._allCreatures
          : allCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      allObjectives: null == allObjectives
          ? _value._allObjectives
          : allObjectives // ignore: cast_nullable_to_non_nullable
              as List<FaMissionObjective>,
      activeCreature: freezed == activeCreature
          ? _value.activeCreature
          : activeCreature // ignore: cast_nullable_to_non_nullable
              as FaCreature?,
      activeObjective: freezed == activeObjective
          ? _value.activeObjective
          : activeObjective // ignore: cast_nullable_to_non_nullable
              as FaMissionObjective?,
      waitingCreatures: null == waitingCreatures
          ? _value._waitingCreatures
          : waitingCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      pendingObjectives: null == pendingObjectives
          ? _value._pendingObjectives
          : pendingObjectives // ignore: cast_nullable_to_non_nullable
              as List<FaMissionObjective>,
      playerCombatTraits: null == playerCombatTraits
          ? _value._playerCombatTraits
          : playerCombatTraits // ignore: cast_nullable_to_non_nullable
              as List<CreatureTrait>,
      currentSuccessRate: null == currentSuccessRate
          ? _value.currentSuccessRate
          : currentSuccessRate // ignore: cast_nullable_to_non_nullable
              as double,
      playerCp: null == playerCp
          ? _value.playerCp
          : playerCp // ignore: cast_nullable_to_non_nullable
              as double,
      objectiveCp: null == objectiveCp
          ? _value.objectiveCp
          : objectiveCp // ignore: cast_nullable_to_non_nullable
              as double,
      currentStepPlayerWins: freezed == currentStepPlayerWins
          ? _value.currentStepPlayerWins
          : currentStepPlayerWins // ignore: cast_nullable_to_non_nullable
              as bool?,
      playerWon: null == playerWon
          ? _value.playerWon
          : playerWon // ignore: cast_nullable_to_non_nullable
              as bool,
      playerLost: null == playerLost
          ? _value.playerLost
          : playerLost // ignore: cast_nullable_to_non_nullable
              as bool,
      missionProgress: null == missionProgress
          ? _value.missionProgress
          : missionProgress // ignore: cast_nullable_to_non_nullable
              as MissionProgress,
      stepToken: null == stepToken
          ? _value.stepToken
          : stepToken // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$MissionResultStateImpl implements _MissionResultState {
  const _$MissionResultStateImpl(
      {this.isLoading = false,
      this.isMissionCalculating = false,
      this.isError = false,
      this.user = null,
      this.mission,
      this.loadout,
      final List<GlobalKey<State<StatefulWidget>>> creaturesKeys = const [],
      final List<GlobalKey<State<StatefulWidget>>> objectivesKeys = const [],
      final List<FaCreature> allCreatures = const <FaCreature>[],
      final List<FaMissionObjective> allObjectives =
          const <FaMissionObjective>[],
      this.activeCreature,
      this.activeObjective,
      final List<FaCreature> waitingCreatures = const <FaCreature>[],
      final List<FaMissionObjective> pendingObjectives =
          const <FaMissionObjective>[],
      final List<CreatureTrait> playerCombatTraits = const <CreatureTrait>[],
      this.currentSuccessRate = 0.0,
      this.playerCp = 0.0,
      this.objectiveCp = 0.0,
      this.currentStepPlayerWins,
      this.playerWon = false,
      this.playerLost = false,
      this.missionProgress = MissionProgress.idle,
      this.stepToken = 0})
      : _creaturesKeys = creaturesKeys,
        _objectivesKeys = objectivesKeys,
        _allCreatures = allCreatures,
        _allObjectives = allObjectives,
        _waitingCreatures = waitingCreatures,
        _pendingObjectives = pendingObjectives,
        _playerCombatTraits = playerCombatTraits;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isMissionCalculating;
  @override
  @JsonKey()
  final bool isError;
  @override
  @JsonKey()
  final FAUser? user;
  @override
  final FaMission? mission;
  @override
  final FaLoadout? loadout;
  final List<GlobalKey<State<StatefulWidget>>> _creaturesKeys;
  @override
  @JsonKey()
  List<GlobalKey<State<StatefulWidget>>> get creaturesKeys {
    if (_creaturesKeys is EqualUnmodifiableListView) return _creaturesKeys;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_creaturesKeys);
  }

  final List<GlobalKey<State<StatefulWidget>>> _objectivesKeys;
  @override
  @JsonKey()
  List<GlobalKey<State<StatefulWidget>>> get objectivesKeys {
    if (_objectivesKeys is EqualUnmodifiableListView) return _objectivesKeys;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_objectivesKeys);
  }

  final List<FaCreature> _allCreatures;
  @override
  @JsonKey()
  List<FaCreature> get allCreatures {
    if (_allCreatures is EqualUnmodifiableListView) return _allCreatures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allCreatures);
  }

  final List<FaMissionObjective> _allObjectives;
  @override
  @JsonKey()
  List<FaMissionObjective> get allObjectives {
    if (_allObjectives is EqualUnmodifiableListView) return _allObjectives;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allObjectives);
  }

  @override
  final FaCreature? activeCreature;
  @override
  final FaMissionObjective? activeObjective;
  final List<FaCreature> _waitingCreatures;
  @override
  @JsonKey()
  List<FaCreature> get waitingCreatures {
    if (_waitingCreatures is EqualUnmodifiableListView)
      return _waitingCreatures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_waitingCreatures);
  }

  final List<FaMissionObjective> _pendingObjectives;
  @override
  @JsonKey()
  List<FaMissionObjective> get pendingObjectives {
    if (_pendingObjectives is EqualUnmodifiableListView)
      return _pendingObjectives;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pendingObjectives);
  }

  final List<CreatureTrait> _playerCombatTraits;
  @override
  @JsonKey()
  List<CreatureTrait> get playerCombatTraits {
    if (_playerCombatTraits is EqualUnmodifiableListView)
      return _playerCombatTraits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_playerCombatTraits);
  }

  @override
  @JsonKey()
  final double currentSuccessRate;
  @override
  @JsonKey()
  final double playerCp;
  @override
  @JsonKey()
  final double objectiveCp;
  @override
  final bool? currentStepPlayerWins;
  @override
  @JsonKey()
  final bool playerWon;
  @override
  @JsonKey()
  final bool playerLost;
  @override
  @JsonKey()
  final MissionProgress missionProgress;
  @override
  @JsonKey()
  final int stepToken;

  @override
  String toString() {
    return 'MissionResultState(isLoading: $isLoading, isMissionCalculating: $isMissionCalculating, isError: $isError, user: $user, mission: $mission, loadout: $loadout, creaturesKeys: $creaturesKeys, objectivesKeys: $objectivesKeys, allCreatures: $allCreatures, allObjectives: $allObjectives, activeCreature: $activeCreature, activeObjective: $activeObjective, waitingCreatures: $waitingCreatures, pendingObjectives: $pendingObjectives, playerCombatTraits: $playerCombatTraits, currentSuccessRate: $currentSuccessRate, playerCp: $playerCp, objectiveCp: $objectiveCp, currentStepPlayerWins: $currentStepPlayerWins, playerWon: $playerWon, playerLost: $playerLost, missionProgress: $missionProgress, stepToken: $stepToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MissionResultStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isMissionCalculating, isMissionCalculating) ||
                other.isMissionCalculating == isMissionCalculating) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.mission, mission) || other.mission == mission) &&
            (identical(other.loadout, loadout) || other.loadout == loadout) &&
            const DeepCollectionEquality()
                .equals(other._creaturesKeys, _creaturesKeys) &&
            const DeepCollectionEquality()
                .equals(other._objectivesKeys, _objectivesKeys) &&
            const DeepCollectionEquality()
                .equals(other._allCreatures, _allCreatures) &&
            const DeepCollectionEquality()
                .equals(other._allObjectives, _allObjectives) &&
            (identical(other.activeCreature, activeCreature) ||
                other.activeCreature == activeCreature) &&
            (identical(other.activeObjective, activeObjective) ||
                other.activeObjective == activeObjective) &&
            const DeepCollectionEquality()
                .equals(other._waitingCreatures, _waitingCreatures) &&
            const DeepCollectionEquality()
                .equals(other._pendingObjectives, _pendingObjectives) &&
            const DeepCollectionEquality()
                .equals(other._playerCombatTraits, _playerCombatTraits) &&
            (identical(other.currentSuccessRate, currentSuccessRate) ||
                other.currentSuccessRate == currentSuccessRate) &&
            (identical(other.playerCp, playerCp) ||
                other.playerCp == playerCp) &&
            (identical(other.objectiveCp, objectiveCp) ||
                other.objectiveCp == objectiveCp) &&
            (identical(other.currentStepPlayerWins, currentStepPlayerWins) ||
                other.currentStepPlayerWins == currentStepPlayerWins) &&
            (identical(other.playerWon, playerWon) ||
                other.playerWon == playerWon) &&
            (identical(other.playerLost, playerLost) ||
                other.playerLost == playerLost) &&
            (identical(other.missionProgress, missionProgress) ||
                other.missionProgress == missionProgress) &&
            (identical(other.stepToken, stepToken) ||
                other.stepToken == stepToken));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        isLoading,
        isMissionCalculating,
        isError,
        user,
        mission,
        loadout,
        const DeepCollectionEquality().hash(_creaturesKeys),
        const DeepCollectionEquality().hash(_objectivesKeys),
        const DeepCollectionEquality().hash(_allCreatures),
        const DeepCollectionEquality().hash(_allObjectives),
        activeCreature,
        activeObjective,
        const DeepCollectionEquality().hash(_waitingCreatures),
        const DeepCollectionEquality().hash(_pendingObjectives),
        const DeepCollectionEquality().hash(_playerCombatTraits),
        currentSuccessRate,
        playerCp,
        objectiveCp,
        currentStepPlayerWins,
        playerWon,
        playerLost,
        missionProgress,
        stepToken
      ]);

  /// Create a copy of MissionResultState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MissionResultStateImplCopyWith<_$MissionResultStateImpl> get copyWith =>
      __$$MissionResultStateImplCopyWithImpl<_$MissionResultStateImpl>(
          this, _$identity);
}

abstract class _MissionResultState implements MissionResultState {
  const factory _MissionResultState(
      {final bool isLoading,
      final bool isMissionCalculating,
      final bool isError,
      final FAUser? user,
      final FaMission? mission,
      final FaLoadout? loadout,
      final List<GlobalKey<State<StatefulWidget>>> creaturesKeys,
      final List<GlobalKey<State<StatefulWidget>>> objectivesKeys,
      final List<FaCreature> allCreatures,
      final List<FaMissionObjective> allObjectives,
      final FaCreature? activeCreature,
      final FaMissionObjective? activeObjective,
      final List<FaCreature> waitingCreatures,
      final List<FaMissionObjective> pendingObjectives,
      final List<CreatureTrait> playerCombatTraits,
      final double currentSuccessRate,
      final double playerCp,
      final double objectiveCp,
      final bool? currentStepPlayerWins,
      final bool playerWon,
      final bool playerLost,
      final MissionProgress missionProgress,
      final int stepToken}) = _$MissionResultStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isMissionCalculating;
  @override
  bool get isError;
  @override
  FAUser? get user;
  @override
  FaMission? get mission;
  @override
  FaLoadout? get loadout;
  @override
  List<GlobalKey<State<StatefulWidget>>> get creaturesKeys;
  @override
  List<GlobalKey<State<StatefulWidget>>> get objectivesKeys;
  @override
  List<FaCreature> get allCreatures;
  @override
  List<FaMissionObjective> get allObjectives;
  @override
  FaCreature? get activeCreature;
  @override
  FaMissionObjective? get activeObjective;
  @override
  List<FaCreature> get waitingCreatures;
  @override
  List<FaMissionObjective> get pendingObjectives;
  @override
  List<CreatureTrait> get playerCombatTraits;
  @override
  double get currentSuccessRate;
  @override
  double get playerCp;
  @override
  double get objectiveCp;
  @override
  bool? get currentStepPlayerWins;
  @override
  bool get playerWon;
  @override
  bool get playerLost;
  @override
  MissionProgress get missionProgress;
  @override
  int get stepToken;

  /// Create a copy of MissionResultState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MissionResultStateImplCopyWith<_$MissionResultStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
