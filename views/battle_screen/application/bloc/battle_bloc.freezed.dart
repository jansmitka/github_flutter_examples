// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'battle_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$BattleEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, FaLoadout loadout, FaBattle battle)
        init,
    required TResult Function() startBattle,
    required TResult Function(FAUser user) userChanged,
    required TResult Function() progressToNextStep,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function(String itemId, double healAmount) playerUseItem,
    required TResult Function(int index) playerSwap,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult? Function()? startBattle,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function()? progressToNextStep,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function(String itemId, double healAmount)? playerUseItem,
    TResult? Function(int index)? playerSwap,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult Function()? startBattle,
    TResult Function(FAUser user)? userChanged,
    TResult Function()? progressToNextStep,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function(String itemId, double healAmount)? playerUseItem,
    TResult Function(int index)? playerSwap,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUseItem value) playerUseItem,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUseItem value)? playerUseItem,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUseItem value)? playerUseItem,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BattleEventCopyWith<$Res> {
  factory $BattleEventCopyWith(
          BattleEvent value, $Res Function(BattleEvent) then) =
      _$BattleEventCopyWithImpl<$Res, BattleEvent>;
}

/// @nodoc
class _$BattleEventCopyWithImpl<$Res, $Val extends BattleEvent>
    implements $BattleEventCopyWith<$Res> {
  _$BattleEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitImplCopyWith<$Res> {
  factory _$$InitImplCopyWith(
          _$InitImpl value, $Res Function(_$InitImpl) then) =
      __$$InitImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String userId, FaLoadout loadout, FaBattle battle});

  $FaLoadoutCopyWith<$Res> get loadout;
  $FaBattleCopyWith<$Res> get battle;
}

/// @nodoc
class __$$InitImplCopyWithImpl<$Res>
    extends _$BattleEventCopyWithImpl<$Res, _$InitImpl>
    implements _$$InitImplCopyWith<$Res> {
  __$$InitImplCopyWithImpl(_$InitImpl _value, $Res Function(_$InitImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? loadout = null,
    Object? battle = null,
  }) {
    return _then(_$InitImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      loadout: null == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout,
      battle: null == battle
          ? _value.battle
          : battle // ignore: cast_nullable_to_non_nullable
              as FaBattle,
    ));
  }

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaLoadoutCopyWith<$Res> get loadout {
    return $FaLoadoutCopyWith<$Res>(_value.loadout, (value) {
      return _then(_value.copyWith(loadout: value));
    });
  }

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaBattleCopyWith<$Res> get battle {
    return $FaBattleCopyWith<$Res>(_value.battle, (value) {
      return _then(_value.copyWith(battle: value));
    });
  }
}

/// @nodoc

class _$InitImpl implements _Init {
  const _$InitImpl(
      {required this.userId, required this.loadout, required this.battle});

  @override
  final String userId;
  @override
  final FaLoadout loadout;
  @override
  final FaBattle battle;

  @override
  String toString() {
    return 'BattleEvent.init(userId: $userId, loadout: $loadout, battle: $battle)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.loadout, loadout) || other.loadout == loadout) &&
            (identical(other.battle, battle) || other.battle == battle));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId, loadout, battle);

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
      __$$InitImplCopyWithImpl<_$InitImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, FaLoadout loadout, FaBattle battle)
        init,
    required TResult Function() startBattle,
    required TResult Function(FAUser user) userChanged,
    required TResult Function() progressToNextStep,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function(String itemId, double healAmount) playerUseItem,
    required TResult Function(int index) playerSwap,
  }) {
    return init(userId, loadout, battle);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult? Function()? startBattle,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function()? progressToNextStep,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function(String itemId, double healAmount)? playerUseItem,
    TResult? Function(int index)? playerSwap,
  }) {
    return init?.call(userId, loadout, battle);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult Function()? startBattle,
    TResult Function(FAUser user)? userChanged,
    TResult Function()? progressToNextStep,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function(String itemId, double healAmount)? playerUseItem,
    TResult Function(int index)? playerSwap,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(userId, loadout, battle);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUseItem value) playerUseItem,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return init(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUseItem value)? playerUseItem,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return init?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUseItem value)? playerUseItem,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(this);
    }
    return orElse();
  }
}

abstract class _Init implements BattleEvent {
  const factory _Init(
      {required final String userId,
      required final FaLoadout loadout,
      required final FaBattle battle}) = _$InitImpl;

  String get userId;
  FaLoadout get loadout;
  FaBattle get battle;

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StartBattleImplCopyWith<$Res> {
  factory _$$StartBattleImplCopyWith(
          _$StartBattleImpl value, $Res Function(_$StartBattleImpl) then) =
      __$$StartBattleImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartBattleImplCopyWithImpl<$Res>
    extends _$BattleEventCopyWithImpl<$Res, _$StartBattleImpl>
    implements _$$StartBattleImplCopyWith<$Res> {
  __$$StartBattleImplCopyWithImpl(
      _$StartBattleImpl _value, $Res Function(_$StartBattleImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartBattleImpl implements _StartBattle {
  const _$StartBattleImpl();

  @override
  String toString() {
    return 'BattleEvent.startBattle()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartBattleImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, FaLoadout loadout, FaBattle battle)
        init,
    required TResult Function() startBattle,
    required TResult Function(FAUser user) userChanged,
    required TResult Function() progressToNextStep,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function(String itemId, double healAmount) playerUseItem,
    required TResult Function(int index) playerSwap,
  }) {
    return startBattle();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult? Function()? startBattle,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function()? progressToNextStep,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function(String itemId, double healAmount)? playerUseItem,
    TResult? Function(int index)? playerSwap,
  }) {
    return startBattle?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult Function()? startBattle,
    TResult Function(FAUser user)? userChanged,
    TResult Function()? progressToNextStep,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function(String itemId, double healAmount)? playerUseItem,
    TResult Function(int index)? playerSwap,
    required TResult orElse(),
  }) {
    if (startBattle != null) {
      return startBattle();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUseItem value) playerUseItem,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return startBattle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUseItem value)? playerUseItem,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return startBattle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUseItem value)? playerUseItem,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (startBattle != null) {
      return startBattle(this);
    }
    return orElse();
  }
}

abstract class _StartBattle implements BattleEvent {
  const factory _StartBattle() = _$StartBattleImpl;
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
    extends _$BattleEventCopyWithImpl<$Res, _$UserChangedImpl>
    implements _$$UserChangedImplCopyWith<$Res> {
  __$$UserChangedImplCopyWithImpl(
      _$UserChangedImpl _value, $Res Function(_$UserChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEvent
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

  /// Create a copy of BattleEvent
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
    return 'BattleEvent.userChanged(user: $user)';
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

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserChangedImplCopyWith<_$UserChangedImpl> get copyWith =>
      __$$UserChangedImplCopyWithImpl<_$UserChangedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, FaLoadout loadout, FaBattle battle)
        init,
    required TResult Function() startBattle,
    required TResult Function(FAUser user) userChanged,
    required TResult Function() progressToNextStep,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function(String itemId, double healAmount) playerUseItem,
    required TResult Function(int index) playerSwap,
  }) {
    return userChanged(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult? Function()? startBattle,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function()? progressToNextStep,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function(String itemId, double healAmount)? playerUseItem,
    TResult? Function(int index)? playerSwap,
  }) {
    return userChanged?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult Function()? startBattle,
    TResult Function(FAUser user)? userChanged,
    TResult Function()? progressToNextStep,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function(String itemId, double healAmount)? playerUseItem,
    TResult Function(int index)? playerSwap,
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
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUseItem value) playerUseItem,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return userChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUseItem value)? playerUseItem,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return userChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUseItem value)? playerUseItem,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (userChanged != null) {
      return userChanged(this);
    }
    return orElse();
  }
}

abstract class _UserChanged implements BattleEvent {
  const factory _UserChanged(final FAUser user) = _$UserChangedImpl;

  FAUser get user;

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserChangedImplCopyWith<_$UserChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ProgressToNextStepImplCopyWith<$Res> {
  factory _$$ProgressToNextStepImplCopyWith(_$ProgressToNextStepImpl value,
          $Res Function(_$ProgressToNextStepImpl) then) =
      __$$ProgressToNextStepImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ProgressToNextStepImplCopyWithImpl<$Res>
    extends _$BattleEventCopyWithImpl<$Res, _$ProgressToNextStepImpl>
    implements _$$ProgressToNextStepImplCopyWith<$Res> {
  __$$ProgressToNextStepImplCopyWithImpl(_$ProgressToNextStepImpl _value,
      $Res Function(_$ProgressToNextStepImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ProgressToNextStepImpl implements _ProgressToNextStep {
  const _$ProgressToNextStepImpl();

  @override
  String toString() {
    return 'BattleEvent.progressToNextStep()';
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
    required TResult Function(String userId, FaLoadout loadout, FaBattle battle)
        init,
    required TResult Function() startBattle,
    required TResult Function(FAUser user) userChanged,
    required TResult Function() progressToNextStep,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function(String itemId, double healAmount) playerUseItem,
    required TResult Function(int index) playerSwap,
  }) {
    return progressToNextStep();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult? Function()? startBattle,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function()? progressToNextStep,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function(String itemId, double healAmount)? playerUseItem,
    TResult? Function(int index)? playerSwap,
  }) {
    return progressToNextStep?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult Function()? startBattle,
    TResult Function(FAUser user)? userChanged,
    TResult Function()? progressToNextStep,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function(String itemId, double healAmount)? playerUseItem,
    TResult Function(int index)? playerSwap,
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
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUseItem value) playerUseItem,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return progressToNextStep(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUseItem value)? playerUseItem,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return progressToNextStep?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUseItem value)? playerUseItem,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (progressToNextStep != null) {
      return progressToNextStep(this);
    }
    return orElse();
  }
}

abstract class _ProgressToNextStep implements BattleEvent {
  const factory _ProgressToNextStep() = _$ProgressToNextStepImpl;
}

/// @nodoc
abstract class _$$PlayerBasicAttackImplCopyWith<$Res> {
  factory _$$PlayerBasicAttackImplCopyWith(_$PlayerBasicAttackImpl value,
          $Res Function(_$PlayerBasicAttackImpl) then) =
      __$$PlayerBasicAttackImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PlayerBasicAttackImplCopyWithImpl<$Res>
    extends _$BattleEventCopyWithImpl<$Res, _$PlayerBasicAttackImpl>
    implements _$$PlayerBasicAttackImplCopyWith<$Res> {
  __$$PlayerBasicAttackImplCopyWithImpl(_$PlayerBasicAttackImpl _value,
      $Res Function(_$PlayerBasicAttackImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$PlayerBasicAttackImpl implements _PlayerBasicAttack {
  const _$PlayerBasicAttackImpl();

  @override
  String toString() {
    return 'BattleEvent.playerBasicAttack()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$PlayerBasicAttackImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, FaLoadout loadout, FaBattle battle)
        init,
    required TResult Function() startBattle,
    required TResult Function(FAUser user) userChanged,
    required TResult Function() progressToNextStep,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function(String itemId, double healAmount) playerUseItem,
    required TResult Function(int index) playerSwap,
  }) {
    return playerBasicAttack();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult? Function()? startBattle,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function()? progressToNextStep,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function(String itemId, double healAmount)? playerUseItem,
    TResult? Function(int index)? playerSwap,
  }) {
    return playerBasicAttack?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult Function()? startBattle,
    TResult Function(FAUser user)? userChanged,
    TResult Function()? progressToNextStep,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function(String itemId, double healAmount)? playerUseItem,
    TResult Function(int index)? playerSwap,
    required TResult orElse(),
  }) {
    if (playerBasicAttack != null) {
      return playerBasicAttack();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUseItem value) playerUseItem,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return playerBasicAttack(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUseItem value)? playerUseItem,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return playerBasicAttack?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUseItem value)? playerUseItem,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (playerBasicAttack != null) {
      return playerBasicAttack(this);
    }
    return orElse();
  }
}

abstract class _PlayerBasicAttack implements BattleEvent {
  const factory _PlayerBasicAttack() = _$PlayerBasicAttackImpl;
}

/// @nodoc
abstract class _$$PlayerUseAbilityImplCopyWith<$Res> {
  factory _$$PlayerUseAbilityImplCopyWith(_$PlayerUseAbilityImpl value,
          $Res Function(_$PlayerUseAbilityImpl) then) =
      __$$PlayerUseAbilityImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String abilityId});
}

/// @nodoc
class __$$PlayerUseAbilityImplCopyWithImpl<$Res>
    extends _$BattleEventCopyWithImpl<$Res, _$PlayerUseAbilityImpl>
    implements _$$PlayerUseAbilityImplCopyWith<$Res> {
  __$$PlayerUseAbilityImplCopyWithImpl(_$PlayerUseAbilityImpl _value,
      $Res Function(_$PlayerUseAbilityImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? abilityId = null,
  }) {
    return _then(_$PlayerUseAbilityImpl(
      null == abilityId
          ? _value.abilityId
          : abilityId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$PlayerUseAbilityImpl implements _PlayerUseAbility {
  const _$PlayerUseAbilityImpl(this.abilityId);

  @override
  final String abilityId;

  @override
  String toString() {
    return 'BattleEvent.playerUseAbility(abilityId: $abilityId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerUseAbilityImpl &&
            (identical(other.abilityId, abilityId) ||
                other.abilityId == abilityId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, abilityId);

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerUseAbilityImplCopyWith<_$PlayerUseAbilityImpl> get copyWith =>
      __$$PlayerUseAbilityImplCopyWithImpl<_$PlayerUseAbilityImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, FaLoadout loadout, FaBattle battle)
        init,
    required TResult Function() startBattle,
    required TResult Function(FAUser user) userChanged,
    required TResult Function() progressToNextStep,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function(String itemId, double healAmount) playerUseItem,
    required TResult Function(int index) playerSwap,
  }) {
    return playerUseAbility(abilityId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult? Function()? startBattle,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function()? progressToNextStep,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function(String itemId, double healAmount)? playerUseItem,
    TResult? Function(int index)? playerSwap,
  }) {
    return playerUseAbility?.call(abilityId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult Function()? startBattle,
    TResult Function(FAUser user)? userChanged,
    TResult Function()? progressToNextStep,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function(String itemId, double healAmount)? playerUseItem,
    TResult Function(int index)? playerSwap,
    required TResult orElse(),
  }) {
    if (playerUseAbility != null) {
      return playerUseAbility(abilityId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUseItem value) playerUseItem,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return playerUseAbility(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUseItem value)? playerUseItem,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return playerUseAbility?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUseItem value)? playerUseItem,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (playerUseAbility != null) {
      return playerUseAbility(this);
    }
    return orElse();
  }
}

abstract class _PlayerUseAbility implements BattleEvent {
  const factory _PlayerUseAbility(final String abilityId) =
      _$PlayerUseAbilityImpl;

  String get abilityId;

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlayerUseAbilityImplCopyWith<_$PlayerUseAbilityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PlayerUseItemImplCopyWith<$Res> {
  factory _$$PlayerUseItemImplCopyWith(
          _$PlayerUseItemImpl value, $Res Function(_$PlayerUseItemImpl) then) =
      __$$PlayerUseItemImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String itemId, double healAmount});
}

/// @nodoc
class __$$PlayerUseItemImplCopyWithImpl<$Res>
    extends _$BattleEventCopyWithImpl<$Res, _$PlayerUseItemImpl>
    implements _$$PlayerUseItemImplCopyWith<$Res> {
  __$$PlayerUseItemImplCopyWithImpl(
      _$PlayerUseItemImpl _value, $Res Function(_$PlayerUseItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? healAmount = null,
  }) {
    return _then(_$PlayerUseItemImpl(
      itemId: null == itemId
          ? _value.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as String,
      healAmount: null == healAmount
          ? _value.healAmount
          : healAmount // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$PlayerUseItemImpl implements _PlayerUseItem {
  const _$PlayerUseItemImpl(
      {this.itemId = 'battle_potion', this.healAmount = 20});

  @override
  @JsonKey()
  final String itemId;
  @override
  @JsonKey()
  final double healAmount;

  @override
  String toString() {
    return 'BattleEvent.playerUseItem(itemId: $itemId, healAmount: $healAmount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerUseItemImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.healAmount, healAmount) ||
                other.healAmount == healAmount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, itemId, healAmount);

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerUseItemImplCopyWith<_$PlayerUseItemImpl> get copyWith =>
      __$$PlayerUseItemImplCopyWithImpl<_$PlayerUseItemImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, FaLoadout loadout, FaBattle battle)
        init,
    required TResult Function() startBattle,
    required TResult Function(FAUser user) userChanged,
    required TResult Function() progressToNextStep,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function(String itemId, double healAmount) playerUseItem,
    required TResult Function(int index) playerSwap,
  }) {
    return playerUseItem(itemId, healAmount);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult? Function()? startBattle,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function()? progressToNextStep,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function(String itemId, double healAmount)? playerUseItem,
    TResult? Function(int index)? playerSwap,
  }) {
    return playerUseItem?.call(itemId, healAmount);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult Function()? startBattle,
    TResult Function(FAUser user)? userChanged,
    TResult Function()? progressToNextStep,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function(String itemId, double healAmount)? playerUseItem,
    TResult Function(int index)? playerSwap,
    required TResult orElse(),
  }) {
    if (playerUseItem != null) {
      return playerUseItem(itemId, healAmount);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUseItem value) playerUseItem,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return playerUseItem(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUseItem value)? playerUseItem,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return playerUseItem?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUseItem value)? playerUseItem,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (playerUseItem != null) {
      return playerUseItem(this);
    }
    return orElse();
  }
}

abstract class _PlayerUseItem implements BattleEvent {
  const factory _PlayerUseItem({final String itemId, final double healAmount}) =
      _$PlayerUseItemImpl;

  String get itemId;
  double get healAmount;

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlayerUseItemImplCopyWith<_$PlayerUseItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PlayerSwapImplCopyWith<$Res> {
  factory _$$PlayerSwapImplCopyWith(
          _$PlayerSwapImpl value, $Res Function(_$PlayerSwapImpl) then) =
      __$$PlayerSwapImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int index});
}

/// @nodoc
class __$$PlayerSwapImplCopyWithImpl<$Res>
    extends _$BattleEventCopyWithImpl<$Res, _$PlayerSwapImpl>
    implements _$$PlayerSwapImplCopyWith<$Res> {
  __$$PlayerSwapImplCopyWithImpl(
      _$PlayerSwapImpl _value, $Res Function(_$PlayerSwapImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? index = null,
  }) {
    return _then(_$PlayerSwapImpl(
      null == index
          ? _value.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$PlayerSwapImpl implements _PlayerSwap {
  const _$PlayerSwapImpl(this.index);

  @override
  final int index;

  @override
  String toString() {
    return 'BattleEvent.playerSwap(index: $index)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerSwapImpl &&
            (identical(other.index, index) || other.index == index));
  }

  @override
  int get hashCode => Object.hash(runtimeType, index);

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerSwapImplCopyWith<_$PlayerSwapImpl> get copyWith =>
      __$$PlayerSwapImplCopyWithImpl<_$PlayerSwapImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, FaLoadout loadout, FaBattle battle)
        init,
    required TResult Function() startBattle,
    required TResult Function(FAUser user) userChanged,
    required TResult Function() progressToNextStep,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function(String itemId, double healAmount) playerUseItem,
    required TResult Function(int index) playerSwap,
  }) {
    return playerSwap(index);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult? Function()? startBattle,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function()? progressToNextStep,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function(String itemId, double healAmount)? playerUseItem,
    TResult? Function(int index)? playerSwap,
  }) {
    return playerSwap?.call(index);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, FaLoadout loadout, FaBattle battle)? init,
    TResult Function()? startBattle,
    TResult Function(FAUser user)? userChanged,
    TResult Function()? progressToNextStep,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function(String itemId, double healAmount)? playerUseItem,
    TResult Function(int index)? playerSwap,
    required TResult orElse(),
  }) {
    if (playerSwap != null) {
      return playerSwap(index);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_ProgressToNextStep value) progressToNextStep,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUseItem value) playerUseItem,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return playerSwap(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_ProgressToNextStep value)? progressToNextStep,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUseItem value)? playerUseItem,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return playerSwap?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_ProgressToNextStep value)? progressToNextStep,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUseItem value)? playerUseItem,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (playerSwap != null) {
      return playerSwap(this);
    }
    return orElse();
  }
}

abstract class _PlayerSwap implements BattleEvent {
  const factory _PlayerSwap(final int index) = _$PlayerSwapImpl;

  int get index;

  /// Create a copy of BattleEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlayerSwapImplCopyWith<_$PlayerSwapImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$BattleState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isBattleLoading => throw _privateConstructorUsedError;
  bool get isError => throw _privateConstructorUsedError;
  FaGameConfig? get gameConfig => throw _privateConstructorUsedError;
  FAUser? get user => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  FaLoadout? get loadout => throw _privateConstructorUsedError;
  FaBattle? get battle => throw _privateConstructorUsedError;
  engine.BattleState? get battleEngineState =>
      throw _privateConstructorUsedError;
  FaCreature? get activeEnemyCreature => throw _privateConstructorUsedError;
  FaCreature? get activePlayerCreature => throw _privateConstructorUsedError;
  List<FaCreature> get enemyCreatures => throw _privateConstructorUsedError;
  List<FaCreature> get playerCreatures => throw _privateConstructorUsedError;
  List<FaCreature> get playerCreaturesAll => throw _privateConstructorUsedError;
  List<CreatureTrait> get playerCombatTraits =>
      throw _privateConstructorUsedError;
  List<CreatureTrait> get enemyCombatTraits =>
      throw _privateConstructorUsedError;
  double get currentBattleSuccessRate => throw _privateConstructorUsedError;
  double get enemyCp => throw _privateConstructorUsedError;
  double get playerCp => throw _privateConstructorUsedError;
  double get winProbability => throw _privateConstructorUsedError;
  List<BattleLog> get battleLogs => throw _privateConstructorUsedError;
  List<BattleLog> get lastFrameLogs => throw _privateConstructorUsedError;
  battle_events.BattleCommand? get preparedEnemyCommand =>
      throw _privateConstructorUsedError;
  engine.Side? get awaitingInputFrom => throw _privateConstructorUsedError;
  int get currentTurn => throw _privateConstructorUsedError;
  int get playerPower => throw _privateConstructorUsedError;
  int get enemyPower => throw _privateConstructorUsedError;
  bool? get currentStepPlayerWins => throw _privateConstructorUsedError;
  bool get playerWin => throw _privateConstructorUsedError;
  bool get playerLose => throw _privateConstructorUsedError;
  BattleProgress get battleProgress => throw _privateConstructorUsedError;

  /// Create a copy of BattleState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BattleStateCopyWith<BattleState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BattleStateCopyWith<$Res> {
  factory $BattleStateCopyWith(
          BattleState value, $Res Function(BattleState) then) =
      _$BattleStateCopyWithImpl<$Res, BattleState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isBattleLoading,
      bool isError,
      FaGameConfig? gameConfig,
      FAUser? user,
      String? userId,
      FaLoadout? loadout,
      FaBattle? battle,
      engine.BattleState? battleEngineState,
      FaCreature? activeEnemyCreature,
      FaCreature? activePlayerCreature,
      List<FaCreature> enemyCreatures,
      List<FaCreature> playerCreatures,
      List<FaCreature> playerCreaturesAll,
      List<CreatureTrait> playerCombatTraits,
      List<CreatureTrait> enemyCombatTraits,
      double currentBattleSuccessRate,
      double enemyCp,
      double playerCp,
      double winProbability,
      List<BattleLog> battleLogs,
      List<BattleLog> lastFrameLogs,
      battle_events.BattleCommand? preparedEnemyCommand,
      engine.Side? awaitingInputFrom,
      int currentTurn,
      int playerPower,
      int enemyPower,
      bool? currentStepPlayerWins,
      bool playerWin,
      bool playerLose,
      BattleProgress battleProgress});

  $FaGameConfigCopyWith<$Res>? get gameConfig;
  $FAUserCopyWith<$Res>? get user;
  $FaLoadoutCopyWith<$Res>? get loadout;
  $FaBattleCopyWith<$Res>? get battle;
  $FaCreatureCopyWith<$Res>? get activeEnemyCreature;
  $FaCreatureCopyWith<$Res>? get activePlayerCreature;
}

/// @nodoc
class _$BattleStateCopyWithImpl<$Res, $Val extends BattleState>
    implements $BattleStateCopyWith<$Res> {
  _$BattleStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BattleState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isBattleLoading = null,
    Object? isError = null,
    Object? gameConfig = freezed,
    Object? user = freezed,
    Object? userId = freezed,
    Object? loadout = freezed,
    Object? battle = freezed,
    Object? battleEngineState = freezed,
    Object? activeEnemyCreature = freezed,
    Object? activePlayerCreature = freezed,
    Object? enemyCreatures = null,
    Object? playerCreatures = null,
    Object? playerCreaturesAll = null,
    Object? playerCombatTraits = null,
    Object? enemyCombatTraits = null,
    Object? currentBattleSuccessRate = null,
    Object? enemyCp = null,
    Object? playerCp = null,
    Object? winProbability = null,
    Object? battleLogs = null,
    Object? lastFrameLogs = null,
    Object? preparedEnemyCommand = freezed,
    Object? awaitingInputFrom = freezed,
    Object? currentTurn = null,
    Object? playerPower = null,
    Object? enemyPower = null,
    Object? currentStepPlayerWins = freezed,
    Object? playerWin = null,
    Object? playerLose = null,
    Object? battleProgress = null,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isBattleLoading: null == isBattleLoading
          ? _value.isBattleLoading
          : isBattleLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: null == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as bool,
      gameConfig: freezed == gameConfig
          ? _value.gameConfig
          : gameConfig // ignore: cast_nullable_to_non_nullable
              as FaGameConfig?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as FAUser?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      loadout: freezed == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout?,
      battle: freezed == battle
          ? _value.battle
          : battle // ignore: cast_nullable_to_non_nullable
              as FaBattle?,
      battleEngineState: freezed == battleEngineState
          ? _value.battleEngineState
          : battleEngineState // ignore: cast_nullable_to_non_nullable
              as engine.BattleState?,
      activeEnemyCreature: freezed == activeEnemyCreature
          ? _value.activeEnemyCreature
          : activeEnemyCreature // ignore: cast_nullable_to_non_nullable
              as FaCreature?,
      activePlayerCreature: freezed == activePlayerCreature
          ? _value.activePlayerCreature
          : activePlayerCreature // ignore: cast_nullable_to_non_nullable
              as FaCreature?,
      enemyCreatures: null == enemyCreatures
          ? _value.enemyCreatures
          : enemyCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      playerCreatures: null == playerCreatures
          ? _value.playerCreatures
          : playerCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      playerCreaturesAll: null == playerCreaturesAll
          ? _value.playerCreaturesAll
          : playerCreaturesAll // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      playerCombatTraits: null == playerCombatTraits
          ? _value.playerCombatTraits
          : playerCombatTraits // ignore: cast_nullable_to_non_nullable
              as List<CreatureTrait>,
      enemyCombatTraits: null == enemyCombatTraits
          ? _value.enemyCombatTraits
          : enemyCombatTraits // ignore: cast_nullable_to_non_nullable
              as List<CreatureTrait>,
      currentBattleSuccessRate: null == currentBattleSuccessRate
          ? _value.currentBattleSuccessRate
          : currentBattleSuccessRate // ignore: cast_nullable_to_non_nullable
              as double,
      enemyCp: null == enemyCp
          ? _value.enemyCp
          : enemyCp // ignore: cast_nullable_to_non_nullable
              as double,
      playerCp: null == playerCp
          ? _value.playerCp
          : playerCp // ignore: cast_nullable_to_non_nullable
              as double,
      winProbability: null == winProbability
          ? _value.winProbability
          : winProbability // ignore: cast_nullable_to_non_nullable
              as double,
      battleLogs: null == battleLogs
          ? _value.battleLogs
          : battleLogs // ignore: cast_nullable_to_non_nullable
              as List<BattleLog>,
      lastFrameLogs: null == lastFrameLogs
          ? _value.lastFrameLogs
          : lastFrameLogs // ignore: cast_nullable_to_non_nullable
              as List<BattleLog>,
      preparedEnemyCommand: freezed == preparedEnemyCommand
          ? _value.preparedEnemyCommand
          : preparedEnemyCommand // ignore: cast_nullable_to_non_nullable
              as battle_events.BattleCommand?,
      awaitingInputFrom: freezed == awaitingInputFrom
          ? _value.awaitingInputFrom
          : awaitingInputFrom // ignore: cast_nullable_to_non_nullable
              as engine.Side?,
      currentTurn: null == currentTurn
          ? _value.currentTurn
          : currentTurn // ignore: cast_nullable_to_non_nullable
              as int,
      playerPower: null == playerPower
          ? _value.playerPower
          : playerPower // ignore: cast_nullable_to_non_nullable
              as int,
      enemyPower: null == enemyPower
          ? _value.enemyPower
          : enemyPower // ignore: cast_nullable_to_non_nullable
              as int,
      currentStepPlayerWins: freezed == currentStepPlayerWins
          ? _value.currentStepPlayerWins
          : currentStepPlayerWins // ignore: cast_nullable_to_non_nullable
              as bool?,
      playerWin: null == playerWin
          ? _value.playerWin
          : playerWin // ignore: cast_nullable_to_non_nullable
              as bool,
      playerLose: null == playerLose
          ? _value.playerLose
          : playerLose // ignore: cast_nullable_to_non_nullable
              as bool,
      battleProgress: null == battleProgress
          ? _value.battleProgress
          : battleProgress // ignore: cast_nullable_to_non_nullable
              as BattleProgress,
    ) as $Val);
  }

  /// Create a copy of BattleState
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

  /// Create a copy of BattleState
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

  /// Create a copy of BattleState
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

  /// Create a copy of BattleState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaBattleCopyWith<$Res>? get battle {
    if (_value.battle == null) {
      return null;
    }

    return $FaBattleCopyWith<$Res>(_value.battle!, (value) {
      return _then(_value.copyWith(battle: value) as $Val);
    });
  }

  /// Create a copy of BattleState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaCreatureCopyWith<$Res>? get activeEnemyCreature {
    if (_value.activeEnemyCreature == null) {
      return null;
    }

    return $FaCreatureCopyWith<$Res>(_value.activeEnemyCreature!, (value) {
      return _then(_value.copyWith(activeEnemyCreature: value) as $Val);
    });
  }

  /// Create a copy of BattleState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaCreatureCopyWith<$Res>? get activePlayerCreature {
    if (_value.activePlayerCreature == null) {
      return null;
    }

    return $FaCreatureCopyWith<$Res>(_value.activePlayerCreature!, (value) {
      return _then(_value.copyWith(activePlayerCreature: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BattleStateImplCopyWith<$Res>
    implements $BattleStateCopyWith<$Res> {
  factory _$$BattleStateImplCopyWith(
          _$BattleStateImpl value, $Res Function(_$BattleStateImpl) then) =
      __$$BattleStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isBattleLoading,
      bool isError,
      FaGameConfig? gameConfig,
      FAUser? user,
      String? userId,
      FaLoadout? loadout,
      FaBattle? battle,
      engine.BattleState? battleEngineState,
      FaCreature? activeEnemyCreature,
      FaCreature? activePlayerCreature,
      List<FaCreature> enemyCreatures,
      List<FaCreature> playerCreatures,
      List<FaCreature> playerCreaturesAll,
      List<CreatureTrait> playerCombatTraits,
      List<CreatureTrait> enemyCombatTraits,
      double currentBattleSuccessRate,
      double enemyCp,
      double playerCp,
      double winProbability,
      List<BattleLog> battleLogs,
      List<BattleLog> lastFrameLogs,
      battle_events.BattleCommand? preparedEnemyCommand,
      engine.Side? awaitingInputFrom,
      int currentTurn,
      int playerPower,
      int enemyPower,
      bool? currentStepPlayerWins,
      bool playerWin,
      bool playerLose,
      BattleProgress battleProgress});

  @override
  $FaGameConfigCopyWith<$Res>? get gameConfig;
  @override
  $FAUserCopyWith<$Res>? get user;
  @override
  $FaLoadoutCopyWith<$Res>? get loadout;
  @override
  $FaBattleCopyWith<$Res>? get battle;
  @override
  $FaCreatureCopyWith<$Res>? get activeEnemyCreature;
  @override
  $FaCreatureCopyWith<$Res>? get activePlayerCreature;
}

/// @nodoc
class __$$BattleStateImplCopyWithImpl<$Res>
    extends _$BattleStateCopyWithImpl<$Res, _$BattleStateImpl>
    implements _$$BattleStateImplCopyWith<$Res> {
  __$$BattleStateImplCopyWithImpl(
      _$BattleStateImpl _value, $Res Function(_$BattleStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isBattleLoading = null,
    Object? isError = null,
    Object? gameConfig = freezed,
    Object? user = freezed,
    Object? userId = freezed,
    Object? loadout = freezed,
    Object? battle = freezed,
    Object? battleEngineState = freezed,
    Object? activeEnemyCreature = freezed,
    Object? activePlayerCreature = freezed,
    Object? enemyCreatures = null,
    Object? playerCreatures = null,
    Object? playerCreaturesAll = null,
    Object? playerCombatTraits = null,
    Object? enemyCombatTraits = null,
    Object? currentBattleSuccessRate = null,
    Object? enemyCp = null,
    Object? playerCp = null,
    Object? winProbability = null,
    Object? battleLogs = null,
    Object? lastFrameLogs = null,
    Object? preparedEnemyCommand = freezed,
    Object? awaitingInputFrom = freezed,
    Object? currentTurn = null,
    Object? playerPower = null,
    Object? enemyPower = null,
    Object? currentStepPlayerWins = freezed,
    Object? playerWin = null,
    Object? playerLose = null,
    Object? battleProgress = null,
  }) {
    return _then(_$BattleStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isBattleLoading: null == isBattleLoading
          ? _value.isBattleLoading
          : isBattleLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: null == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as bool,
      gameConfig: freezed == gameConfig
          ? _value.gameConfig
          : gameConfig // ignore: cast_nullable_to_non_nullable
              as FaGameConfig?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as FAUser?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      loadout: freezed == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout?,
      battle: freezed == battle
          ? _value.battle
          : battle // ignore: cast_nullable_to_non_nullable
              as FaBattle?,
      battleEngineState: freezed == battleEngineState
          ? _value.battleEngineState
          : battleEngineState // ignore: cast_nullable_to_non_nullable
              as engine.BattleState?,
      activeEnemyCreature: freezed == activeEnemyCreature
          ? _value.activeEnemyCreature
          : activeEnemyCreature // ignore: cast_nullable_to_non_nullable
              as FaCreature?,
      activePlayerCreature: freezed == activePlayerCreature
          ? _value.activePlayerCreature
          : activePlayerCreature // ignore: cast_nullable_to_non_nullable
              as FaCreature?,
      enemyCreatures: null == enemyCreatures
          ? _value._enemyCreatures
          : enemyCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      playerCreatures: null == playerCreatures
          ? _value._playerCreatures
          : playerCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      playerCreaturesAll: null == playerCreaturesAll
          ? _value._playerCreaturesAll
          : playerCreaturesAll // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      playerCombatTraits: null == playerCombatTraits
          ? _value._playerCombatTraits
          : playerCombatTraits // ignore: cast_nullable_to_non_nullable
              as List<CreatureTrait>,
      enemyCombatTraits: null == enemyCombatTraits
          ? _value._enemyCombatTraits
          : enemyCombatTraits // ignore: cast_nullable_to_non_nullable
              as List<CreatureTrait>,
      currentBattleSuccessRate: null == currentBattleSuccessRate
          ? _value.currentBattleSuccessRate
          : currentBattleSuccessRate // ignore: cast_nullable_to_non_nullable
              as double,
      enemyCp: null == enemyCp
          ? _value.enemyCp
          : enemyCp // ignore: cast_nullable_to_non_nullable
              as double,
      playerCp: null == playerCp
          ? _value.playerCp
          : playerCp // ignore: cast_nullable_to_non_nullable
              as double,
      winProbability: null == winProbability
          ? _value.winProbability
          : winProbability // ignore: cast_nullable_to_non_nullable
              as double,
      battleLogs: null == battleLogs
          ? _value._battleLogs
          : battleLogs // ignore: cast_nullable_to_non_nullable
              as List<BattleLog>,
      lastFrameLogs: null == lastFrameLogs
          ? _value._lastFrameLogs
          : lastFrameLogs // ignore: cast_nullable_to_non_nullable
              as List<BattleLog>,
      preparedEnemyCommand: freezed == preparedEnemyCommand
          ? _value.preparedEnemyCommand
          : preparedEnemyCommand // ignore: cast_nullable_to_non_nullable
              as battle_events.BattleCommand?,
      awaitingInputFrom: freezed == awaitingInputFrom
          ? _value.awaitingInputFrom
          : awaitingInputFrom // ignore: cast_nullable_to_non_nullable
              as engine.Side?,
      currentTurn: null == currentTurn
          ? _value.currentTurn
          : currentTurn // ignore: cast_nullable_to_non_nullable
              as int,
      playerPower: null == playerPower
          ? _value.playerPower
          : playerPower // ignore: cast_nullable_to_non_nullable
              as int,
      enemyPower: null == enemyPower
          ? _value.enemyPower
          : enemyPower // ignore: cast_nullable_to_non_nullable
              as int,
      currentStepPlayerWins: freezed == currentStepPlayerWins
          ? _value.currentStepPlayerWins
          : currentStepPlayerWins // ignore: cast_nullable_to_non_nullable
              as bool?,
      playerWin: null == playerWin
          ? _value.playerWin
          : playerWin // ignore: cast_nullable_to_non_nullable
              as bool,
      playerLose: null == playerLose
          ? _value.playerLose
          : playerLose // ignore: cast_nullable_to_non_nullable
              as bool,
      battleProgress: null == battleProgress
          ? _value.battleProgress
          : battleProgress // ignore: cast_nullable_to_non_nullable
              as BattleProgress,
    ));
  }
}

/// @nodoc

class _$BattleStateImpl implements _BattleState {
  const _$BattleStateImpl(
      {this.isLoading = false,
      this.isBattleLoading = false,
      this.isError = false,
      this.gameConfig = null,
      this.user,
      this.userId,
      this.loadout,
      this.battle,
      this.battleEngineState,
      this.activeEnemyCreature,
      this.activePlayerCreature,
      final List<FaCreature> enemyCreatures = const <FaCreature>[],
      final List<FaCreature> playerCreatures = const <FaCreature>[],
      final List<FaCreature> playerCreaturesAll = const <FaCreature>[],
      final List<CreatureTrait> playerCombatTraits = const <CreatureTrait>[],
      final List<CreatureTrait> enemyCombatTraits = const <CreatureTrait>[],
      this.currentBattleSuccessRate = 0,
      this.enemyCp = 0,
      this.playerCp = 0,
      this.winProbability = 0,
      final List<BattleLog> battleLogs = const <BattleLog>[],
      final List<BattleLog> lastFrameLogs = const <BattleLog>[],
      this.preparedEnemyCommand,
      this.awaitingInputFrom,
      this.currentTurn = 0,
      this.playerPower = 0,
      this.enemyPower = 0,
      this.currentStepPlayerWins,
      this.playerWin = false,
      this.playerLose = false,
      this.battleProgress = BattleProgress.idle})
      : _enemyCreatures = enemyCreatures,
        _playerCreatures = playerCreatures,
        _playerCreaturesAll = playerCreaturesAll,
        _playerCombatTraits = playerCombatTraits,
        _enemyCombatTraits = enemyCombatTraits,
        _battleLogs = battleLogs,
        _lastFrameLogs = lastFrameLogs;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isBattleLoading;
  @override
  @JsonKey()
  final bool isError;
  @override
  @JsonKey()
  final FaGameConfig? gameConfig;
  @override
  final FAUser? user;
  @override
  final String? userId;
  @override
  final FaLoadout? loadout;
  @override
  final FaBattle? battle;
  @override
  final engine.BattleState? battleEngineState;
  @override
  final FaCreature? activeEnemyCreature;
  @override
  final FaCreature? activePlayerCreature;
  final List<FaCreature> _enemyCreatures;
  @override
  @JsonKey()
  List<FaCreature> get enemyCreatures {
    if (_enemyCreatures is EqualUnmodifiableListView) return _enemyCreatures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_enemyCreatures);
  }

  final List<FaCreature> _playerCreatures;
  @override
  @JsonKey()
  List<FaCreature> get playerCreatures {
    if (_playerCreatures is EqualUnmodifiableListView) return _playerCreatures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_playerCreatures);
  }

  final List<FaCreature> _playerCreaturesAll;
  @override
  @JsonKey()
  List<FaCreature> get playerCreaturesAll {
    if (_playerCreaturesAll is EqualUnmodifiableListView)
      return _playerCreaturesAll;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_playerCreaturesAll);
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

  final List<CreatureTrait> _enemyCombatTraits;
  @override
  @JsonKey()
  List<CreatureTrait> get enemyCombatTraits {
    if (_enemyCombatTraits is EqualUnmodifiableListView)
      return _enemyCombatTraits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_enemyCombatTraits);
  }

  @override
  @JsonKey()
  final double currentBattleSuccessRate;
  @override
  @JsonKey()
  final double enemyCp;
  @override
  @JsonKey()
  final double playerCp;
  @override
  @JsonKey()
  final double winProbability;
  final List<BattleLog> _battleLogs;
  @override
  @JsonKey()
  List<BattleLog> get battleLogs {
    if (_battleLogs is EqualUnmodifiableListView) return _battleLogs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_battleLogs);
  }

  final List<BattleLog> _lastFrameLogs;
  @override
  @JsonKey()
  List<BattleLog> get lastFrameLogs {
    if (_lastFrameLogs is EqualUnmodifiableListView) return _lastFrameLogs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lastFrameLogs);
  }

  @override
  final battle_events.BattleCommand? preparedEnemyCommand;
  @override
  final engine.Side? awaitingInputFrom;
  @override
  @JsonKey()
  final int currentTurn;
  @override
  @JsonKey()
  final int playerPower;
  @override
  @JsonKey()
  final int enemyPower;
  @override
  final bool? currentStepPlayerWins;
  @override
  @JsonKey()
  final bool playerWin;
  @override
  @JsonKey()
  final bool playerLose;
  @override
  @JsonKey()
  final BattleProgress battleProgress;

  @override
  String toString() {
    return 'BattleState(isLoading: $isLoading, isBattleLoading: $isBattleLoading, isError: $isError, gameConfig: $gameConfig, user: $user, userId: $userId, loadout: $loadout, battle: $battle, battleEngineState: $battleEngineState, activeEnemyCreature: $activeEnemyCreature, activePlayerCreature: $activePlayerCreature, enemyCreatures: $enemyCreatures, playerCreatures: $playerCreatures, playerCreaturesAll: $playerCreaturesAll, playerCombatTraits: $playerCombatTraits, enemyCombatTraits: $enemyCombatTraits, currentBattleSuccessRate: $currentBattleSuccessRate, enemyCp: $enemyCp, playerCp: $playerCp, winProbability: $winProbability, battleLogs: $battleLogs, lastFrameLogs: $lastFrameLogs, preparedEnemyCommand: $preparedEnemyCommand, awaitingInputFrom: $awaitingInputFrom, currentTurn: $currentTurn, playerPower: $playerPower, enemyPower: $enemyPower, currentStepPlayerWins: $currentStepPlayerWins, playerWin: $playerWin, playerLose: $playerLose, battleProgress: $battleProgress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BattleStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isBattleLoading, isBattleLoading) ||
                other.isBattleLoading == isBattleLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.gameConfig, gameConfig) ||
                other.gameConfig == gameConfig) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.loadout, loadout) || other.loadout == loadout) &&
            (identical(other.battle, battle) || other.battle == battle) &&
            (identical(other.battleEngineState, battleEngineState) ||
                other.battleEngineState == battleEngineState) &&
            (identical(other.activeEnemyCreature, activeEnemyCreature) ||
                other.activeEnemyCreature == activeEnemyCreature) &&
            (identical(other.activePlayerCreature, activePlayerCreature) ||
                other.activePlayerCreature == activePlayerCreature) &&
            const DeepCollectionEquality()
                .equals(other._enemyCreatures, _enemyCreatures) &&
            const DeepCollectionEquality()
                .equals(other._playerCreatures, _playerCreatures) &&
            const DeepCollectionEquality()
                .equals(other._playerCreaturesAll, _playerCreaturesAll) &&
            const DeepCollectionEquality()
                .equals(other._playerCombatTraits, _playerCombatTraits) &&
            const DeepCollectionEquality()
                .equals(other._enemyCombatTraits, _enemyCombatTraits) &&
            (identical(
                    other.currentBattleSuccessRate, currentBattleSuccessRate) ||
                other.currentBattleSuccessRate == currentBattleSuccessRate) &&
            (identical(other.enemyCp, enemyCp) || other.enemyCp == enemyCp) &&
            (identical(other.playerCp, playerCp) ||
                other.playerCp == playerCp) &&
            (identical(other.winProbability, winProbability) ||
                other.winProbability == winProbability) &&
            const DeepCollectionEquality()
                .equals(other._battleLogs, _battleLogs) &&
            const DeepCollectionEquality()
                .equals(other._lastFrameLogs, _lastFrameLogs) &&
            (identical(other.preparedEnemyCommand, preparedEnemyCommand) ||
                other.preparedEnemyCommand == preparedEnemyCommand) &&
            (identical(other.awaitingInputFrom, awaitingInputFrom) ||
                other.awaitingInputFrom == awaitingInputFrom) &&
            (identical(other.currentTurn, currentTurn) ||
                other.currentTurn == currentTurn) &&
            (identical(other.playerPower, playerPower) ||
                other.playerPower == playerPower) &&
            (identical(other.enemyPower, enemyPower) ||
                other.enemyPower == enemyPower) &&
            (identical(other.currentStepPlayerWins, currentStepPlayerWins) ||
                other.currentStepPlayerWins == currentStepPlayerWins) &&
            (identical(other.playerWin, playerWin) ||
                other.playerWin == playerWin) &&
            (identical(other.playerLose, playerLose) ||
                other.playerLose == playerLose) &&
            (identical(other.battleProgress, battleProgress) ||
                other.battleProgress == battleProgress));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        isLoading,
        isBattleLoading,
        isError,
        gameConfig,
        user,
        userId,
        loadout,
        battle,
        battleEngineState,
        activeEnemyCreature,
        activePlayerCreature,
        const DeepCollectionEquality().hash(_enemyCreatures),
        const DeepCollectionEquality().hash(_playerCreatures),
        const DeepCollectionEquality().hash(_playerCreaturesAll),
        const DeepCollectionEquality().hash(_playerCombatTraits),
        const DeepCollectionEquality().hash(_enemyCombatTraits),
        currentBattleSuccessRate,
        enemyCp,
        playerCp,
        winProbability,
        const DeepCollectionEquality().hash(_battleLogs),
        const DeepCollectionEquality().hash(_lastFrameLogs),
        preparedEnemyCommand,
        awaitingInputFrom,
        currentTurn,
        playerPower,
        enemyPower,
        currentStepPlayerWins,
        playerWin,
        playerLose,
        battleProgress
      ]);

  /// Create a copy of BattleState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BattleStateImplCopyWith<_$BattleStateImpl> get copyWith =>
      __$$BattleStateImplCopyWithImpl<_$BattleStateImpl>(this, _$identity);
}

abstract class _BattleState implements BattleState {
  const factory _BattleState(
      {final bool isLoading,
      final bool isBattleLoading,
      final bool isError,
      final FaGameConfig? gameConfig,
      final FAUser? user,
      final String? userId,
      final FaLoadout? loadout,
      final FaBattle? battle,
      final engine.BattleState? battleEngineState,
      final FaCreature? activeEnemyCreature,
      final FaCreature? activePlayerCreature,
      final List<FaCreature> enemyCreatures,
      final List<FaCreature> playerCreatures,
      final List<FaCreature> playerCreaturesAll,
      final List<CreatureTrait> playerCombatTraits,
      final List<CreatureTrait> enemyCombatTraits,
      final double currentBattleSuccessRate,
      final double enemyCp,
      final double playerCp,
      final double winProbability,
      final List<BattleLog> battleLogs,
      final List<BattleLog> lastFrameLogs,
      final battle_events.BattleCommand? preparedEnemyCommand,
      final engine.Side? awaitingInputFrom,
      final int currentTurn,
      final int playerPower,
      final int enemyPower,
      final bool? currentStepPlayerWins,
      final bool playerWin,
      final bool playerLose,
      final BattleProgress battleProgress}) = _$BattleStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isBattleLoading;
  @override
  bool get isError;
  @override
  FaGameConfig? get gameConfig;
  @override
  FAUser? get user;
  @override
  String? get userId;
  @override
  FaLoadout? get loadout;
  @override
  FaBattle? get battle;
  @override
  engine.BattleState? get battleEngineState;
  @override
  FaCreature? get activeEnemyCreature;
  @override
  FaCreature? get activePlayerCreature;
  @override
  List<FaCreature> get enemyCreatures;
  @override
  List<FaCreature> get playerCreatures;
  @override
  List<FaCreature> get playerCreaturesAll;
  @override
  List<CreatureTrait> get playerCombatTraits;
  @override
  List<CreatureTrait> get enemyCombatTraits;
  @override
  double get currentBattleSuccessRate;
  @override
  double get enemyCp;
  @override
  double get playerCp;
  @override
  double get winProbability;
  @override
  List<BattleLog> get battleLogs;
  @override
  List<BattleLog> get lastFrameLogs;
  @override
  battle_events.BattleCommand? get preparedEnemyCommand;
  @override
  engine.Side? get awaitingInputFrom;
  @override
  int get currentTurn;
  @override
  int get playerPower;
  @override
  int get enemyPower;
  @override
  bool? get currentStepPlayerWins;
  @override
  bool get playerWin;
  @override
  bool get playerLose;
  @override
  BattleProgress get battleProgress;

  /// Create a copy of BattleState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BattleStateImplCopyWith<_$BattleStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
