// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'battle_engine_test_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$BattleEngineTestEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<FaCreature> playerCreatures,
            FaBattle battleConfig, List<BattleEffect>? enviromentEffects)
        started,
    required TResult Function() startBattle,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function() playerUsePotion,
    required TResult Function() swapSelectionRequested,
    required TResult Function() swapSelectionCancelled,
    required TResult Function(int index) playerSwap,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult? Function()? startBattle,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function()? playerUsePotion,
    TResult? Function()? swapSelectionRequested,
    TResult? Function()? swapSelectionCancelled,
    TResult? Function(int index)? playerSwap,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult Function()? startBattle,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function()? playerUsePotion,
    TResult Function()? swapSelectionRequested,
    TResult Function()? swapSelectionCancelled,
    TResult Function(int index)? playerSwap,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUsePotion value) playerUsePotion,
    required TResult Function(_SwapSelectionRequested value)
        swapSelectionRequested,
    required TResult Function(_SwapSelectionCancelled value)
        swapSelectionCancelled,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUsePotion value)? playerUsePotion,
    TResult? Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult? Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUsePotion value)? playerUsePotion,
    TResult Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BattleEngineTestEventCopyWith<$Res> {
  factory $BattleEngineTestEventCopyWith(BattleEngineTestEvent value,
          $Res Function(BattleEngineTestEvent) then) =
      _$BattleEngineTestEventCopyWithImpl<$Res, BattleEngineTestEvent>;
}

/// @nodoc
class _$BattleEngineTestEventCopyWithImpl<$Res,
        $Val extends BattleEngineTestEvent>
    implements $BattleEngineTestEventCopyWith<$Res> {
  _$BattleEngineTestEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BattleEngineTestEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
          _$StartedImpl value, $Res Function(_$StartedImpl) then) =
      __$$StartedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {List<FaCreature> playerCreatures,
      FaBattle battleConfig,
      List<BattleEffect>? enviromentEffects});

  $FaBattleCopyWith<$Res> get battleConfig;
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$BattleEngineTestEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
      _$StartedImpl _value, $Res Function(_$StartedImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEngineTestEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? playerCreatures = null,
    Object? battleConfig = null,
    Object? enviromentEffects = freezed,
  }) {
    return _then(_$StartedImpl(
      null == playerCreatures
          ? _value._playerCreatures
          : playerCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      null == battleConfig
          ? _value.battleConfig
          : battleConfig // ignore: cast_nullable_to_non_nullable
              as FaBattle,
      freezed == enviromentEffects
          ? _value._enviromentEffects
          : enviromentEffects // ignore: cast_nullable_to_non_nullable
              as List<BattleEffect>?,
    ));
  }

  /// Create a copy of BattleEngineTestEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaBattleCopyWith<$Res> get battleConfig {
    return $FaBattleCopyWith<$Res>(_value.battleConfig, (value) {
      return _then(_value.copyWith(battleConfig: value));
    });
  }
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl(final List<FaCreature> playerCreatures, this.battleConfig,
      final List<BattleEffect>? enviromentEffects)
      : _playerCreatures = playerCreatures,
        _enviromentEffects = enviromentEffects;

  final List<FaCreature> _playerCreatures;
  @override
  List<FaCreature> get playerCreatures {
    if (_playerCreatures is EqualUnmodifiableListView) return _playerCreatures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_playerCreatures);
  }

  @override
  final FaBattle battleConfig;
  final List<BattleEffect>? _enviromentEffects;
  @override
  List<BattleEffect>? get enviromentEffects {
    final value = _enviromentEffects;
    if (value == null) return null;
    if (_enviromentEffects is EqualUnmodifiableListView)
      return _enviromentEffects;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'BattleEngineTestEvent.started(playerCreatures: $playerCreatures, battleConfig: $battleConfig, enviromentEffects: $enviromentEffects)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StartedImpl &&
            const DeepCollectionEquality()
                .equals(other._playerCreatures, _playerCreatures) &&
            (identical(other.battleConfig, battleConfig) ||
                other.battleConfig == battleConfig) &&
            const DeepCollectionEquality()
                .equals(other._enviromentEffects, _enviromentEffects));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_playerCreatures),
      battleConfig,
      const DeepCollectionEquality().hash(_enviromentEffects));

  /// Create a copy of BattleEngineTestEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StartedImplCopyWith<_$StartedImpl> get copyWith =>
      __$$StartedImplCopyWithImpl<_$StartedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<FaCreature> playerCreatures,
            FaBattle battleConfig, List<BattleEffect>? enviromentEffects)
        started,
    required TResult Function() startBattle,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function() playerUsePotion,
    required TResult Function() swapSelectionRequested,
    required TResult Function() swapSelectionCancelled,
    required TResult Function(int index) playerSwap,
  }) {
    return started(playerCreatures, battleConfig, enviromentEffects);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult? Function()? startBattle,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function()? playerUsePotion,
    TResult? Function()? swapSelectionRequested,
    TResult? Function()? swapSelectionCancelled,
    TResult? Function(int index)? playerSwap,
  }) {
    return started?.call(playerCreatures, battleConfig, enviromentEffects);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult Function()? startBattle,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function()? playerUsePotion,
    TResult Function()? swapSelectionRequested,
    TResult Function()? swapSelectionCancelled,
    TResult Function(int index)? playerSwap,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(playerCreatures, battleConfig, enviromentEffects);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUsePotion value) playerUsePotion,
    required TResult Function(_SwapSelectionRequested value)
        swapSelectionRequested,
    required TResult Function(_SwapSelectionCancelled value)
        swapSelectionCancelled,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUsePotion value)? playerUsePotion,
    TResult? Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult? Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUsePotion value)? playerUsePotion,
    TResult Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements BattleEngineTestEvent {
  const factory _Started(
      final List<FaCreature> playerCreatures,
      final FaBattle battleConfig,
      final List<BattleEffect>? enviromentEffects) = _$StartedImpl;

  List<FaCreature> get playerCreatures;
  FaBattle get battleConfig;
  List<BattleEffect>? get enviromentEffects;

  /// Create a copy of BattleEngineTestEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StartedImplCopyWith<_$StartedImpl> get copyWith =>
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
    extends _$BattleEngineTestEventCopyWithImpl<$Res, _$StartBattleImpl>
    implements _$$StartBattleImplCopyWith<$Res> {
  __$$StartBattleImplCopyWithImpl(
      _$StartBattleImpl _value, $Res Function(_$StartBattleImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEngineTestEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartBattleImpl implements _StartBattle {
  const _$StartBattleImpl();

  @override
  String toString() {
    return 'BattleEngineTestEvent.startBattle()';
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
    required TResult Function(List<FaCreature> playerCreatures,
            FaBattle battleConfig, List<BattleEffect>? enviromentEffects)
        started,
    required TResult Function() startBattle,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function() playerUsePotion,
    required TResult Function() swapSelectionRequested,
    required TResult Function() swapSelectionCancelled,
    required TResult Function(int index) playerSwap,
  }) {
    return startBattle();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult? Function()? startBattle,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function()? playerUsePotion,
    TResult? Function()? swapSelectionRequested,
    TResult? Function()? swapSelectionCancelled,
    TResult? Function(int index)? playerSwap,
  }) {
    return startBattle?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult Function()? startBattle,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function()? playerUsePotion,
    TResult Function()? swapSelectionRequested,
    TResult Function()? swapSelectionCancelled,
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
    required TResult Function(_Started value) started,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUsePotion value) playerUsePotion,
    required TResult Function(_SwapSelectionRequested value)
        swapSelectionRequested,
    required TResult Function(_SwapSelectionCancelled value)
        swapSelectionCancelled,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return startBattle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUsePotion value)? playerUsePotion,
    TResult? Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult? Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return startBattle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUsePotion value)? playerUsePotion,
    TResult Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (startBattle != null) {
      return startBattle(this);
    }
    return orElse();
  }
}

abstract class _StartBattle implements BattleEngineTestEvent {
  const factory _StartBattle() = _$StartBattleImpl;
}

/// @nodoc
abstract class _$$PlayerBasicAttackImplCopyWith<$Res> {
  factory _$$PlayerBasicAttackImplCopyWith(_$PlayerBasicAttackImpl value,
          $Res Function(_$PlayerBasicAttackImpl) then) =
      __$$PlayerBasicAttackImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PlayerBasicAttackImplCopyWithImpl<$Res>
    extends _$BattleEngineTestEventCopyWithImpl<$Res, _$PlayerBasicAttackImpl>
    implements _$$PlayerBasicAttackImplCopyWith<$Res> {
  __$$PlayerBasicAttackImplCopyWithImpl(_$PlayerBasicAttackImpl _value,
      $Res Function(_$PlayerBasicAttackImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEngineTestEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$PlayerBasicAttackImpl implements _PlayerBasicAttack {
  const _$PlayerBasicAttackImpl();

  @override
  String toString() {
    return 'BattleEngineTestEvent.playerBasicAttack()';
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
    required TResult Function(List<FaCreature> playerCreatures,
            FaBattle battleConfig, List<BattleEffect>? enviromentEffects)
        started,
    required TResult Function() startBattle,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function() playerUsePotion,
    required TResult Function() swapSelectionRequested,
    required TResult Function() swapSelectionCancelled,
    required TResult Function(int index) playerSwap,
  }) {
    return playerBasicAttack();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult? Function()? startBattle,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function()? playerUsePotion,
    TResult? Function()? swapSelectionRequested,
    TResult? Function()? swapSelectionCancelled,
    TResult? Function(int index)? playerSwap,
  }) {
    return playerBasicAttack?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult Function()? startBattle,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function()? playerUsePotion,
    TResult Function()? swapSelectionRequested,
    TResult Function()? swapSelectionCancelled,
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
    required TResult Function(_Started value) started,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUsePotion value) playerUsePotion,
    required TResult Function(_SwapSelectionRequested value)
        swapSelectionRequested,
    required TResult Function(_SwapSelectionCancelled value)
        swapSelectionCancelled,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return playerBasicAttack(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUsePotion value)? playerUsePotion,
    TResult? Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult? Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return playerBasicAttack?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUsePotion value)? playerUsePotion,
    TResult Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (playerBasicAttack != null) {
      return playerBasicAttack(this);
    }
    return orElse();
  }
}

abstract class _PlayerBasicAttack implements BattleEngineTestEvent {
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
    extends _$BattleEngineTestEventCopyWithImpl<$Res, _$PlayerUseAbilityImpl>
    implements _$$PlayerUseAbilityImplCopyWith<$Res> {
  __$$PlayerUseAbilityImplCopyWithImpl(_$PlayerUseAbilityImpl _value,
      $Res Function(_$PlayerUseAbilityImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEngineTestEvent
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
    return 'BattleEngineTestEvent.playerUseAbility(abilityId: $abilityId)';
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

  /// Create a copy of BattleEngineTestEvent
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
    required TResult Function(List<FaCreature> playerCreatures,
            FaBattle battleConfig, List<BattleEffect>? enviromentEffects)
        started,
    required TResult Function() startBattle,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function() playerUsePotion,
    required TResult Function() swapSelectionRequested,
    required TResult Function() swapSelectionCancelled,
    required TResult Function(int index) playerSwap,
  }) {
    return playerUseAbility(abilityId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult? Function()? startBattle,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function()? playerUsePotion,
    TResult? Function()? swapSelectionRequested,
    TResult? Function()? swapSelectionCancelled,
    TResult? Function(int index)? playerSwap,
  }) {
    return playerUseAbility?.call(abilityId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult Function()? startBattle,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function()? playerUsePotion,
    TResult Function()? swapSelectionRequested,
    TResult Function()? swapSelectionCancelled,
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
    required TResult Function(_Started value) started,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUsePotion value) playerUsePotion,
    required TResult Function(_SwapSelectionRequested value)
        swapSelectionRequested,
    required TResult Function(_SwapSelectionCancelled value)
        swapSelectionCancelled,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return playerUseAbility(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUsePotion value)? playerUsePotion,
    TResult? Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult? Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return playerUseAbility?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUsePotion value)? playerUsePotion,
    TResult Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (playerUseAbility != null) {
      return playerUseAbility(this);
    }
    return orElse();
  }
}

abstract class _PlayerUseAbility implements BattleEngineTestEvent {
  const factory _PlayerUseAbility(final String abilityId) =
      _$PlayerUseAbilityImpl;

  String get abilityId;

  /// Create a copy of BattleEngineTestEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlayerUseAbilityImplCopyWith<_$PlayerUseAbilityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PlayerUsePotionImplCopyWith<$Res> {
  factory _$$PlayerUsePotionImplCopyWith(_$PlayerUsePotionImpl value,
          $Res Function(_$PlayerUsePotionImpl) then) =
      __$$PlayerUsePotionImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PlayerUsePotionImplCopyWithImpl<$Res>
    extends _$BattleEngineTestEventCopyWithImpl<$Res, _$PlayerUsePotionImpl>
    implements _$$PlayerUsePotionImplCopyWith<$Res> {
  __$$PlayerUsePotionImplCopyWithImpl(
      _$PlayerUsePotionImpl _value, $Res Function(_$PlayerUsePotionImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEngineTestEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$PlayerUsePotionImpl implements _PlayerUsePotion {
  const _$PlayerUsePotionImpl();

  @override
  String toString() {
    return 'BattleEngineTestEvent.playerUsePotion()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$PlayerUsePotionImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<FaCreature> playerCreatures,
            FaBattle battleConfig, List<BattleEffect>? enviromentEffects)
        started,
    required TResult Function() startBattle,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function() playerUsePotion,
    required TResult Function() swapSelectionRequested,
    required TResult Function() swapSelectionCancelled,
    required TResult Function(int index) playerSwap,
  }) {
    return playerUsePotion();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult? Function()? startBattle,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function()? playerUsePotion,
    TResult? Function()? swapSelectionRequested,
    TResult? Function()? swapSelectionCancelled,
    TResult? Function(int index)? playerSwap,
  }) {
    return playerUsePotion?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult Function()? startBattle,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function()? playerUsePotion,
    TResult Function()? swapSelectionRequested,
    TResult Function()? swapSelectionCancelled,
    TResult Function(int index)? playerSwap,
    required TResult orElse(),
  }) {
    if (playerUsePotion != null) {
      return playerUsePotion();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUsePotion value) playerUsePotion,
    required TResult Function(_SwapSelectionRequested value)
        swapSelectionRequested,
    required TResult Function(_SwapSelectionCancelled value)
        swapSelectionCancelled,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return playerUsePotion(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUsePotion value)? playerUsePotion,
    TResult? Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult? Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return playerUsePotion?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUsePotion value)? playerUsePotion,
    TResult Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (playerUsePotion != null) {
      return playerUsePotion(this);
    }
    return orElse();
  }
}

abstract class _PlayerUsePotion implements BattleEngineTestEvent {
  const factory _PlayerUsePotion() = _$PlayerUsePotionImpl;
}

/// @nodoc
abstract class _$$SwapSelectionRequestedImplCopyWith<$Res> {
  factory _$$SwapSelectionRequestedImplCopyWith(
          _$SwapSelectionRequestedImpl value,
          $Res Function(_$SwapSelectionRequestedImpl) then) =
      __$$SwapSelectionRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SwapSelectionRequestedImplCopyWithImpl<$Res>
    extends _$BattleEngineTestEventCopyWithImpl<$Res,
        _$SwapSelectionRequestedImpl>
    implements _$$SwapSelectionRequestedImplCopyWith<$Res> {
  __$$SwapSelectionRequestedImplCopyWithImpl(
      _$SwapSelectionRequestedImpl _value,
      $Res Function(_$SwapSelectionRequestedImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEngineTestEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SwapSelectionRequestedImpl implements _SwapSelectionRequested {
  const _$SwapSelectionRequestedImpl();

  @override
  String toString() {
    return 'BattleEngineTestEvent.swapSelectionRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SwapSelectionRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<FaCreature> playerCreatures,
            FaBattle battleConfig, List<BattleEffect>? enviromentEffects)
        started,
    required TResult Function() startBattle,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function() playerUsePotion,
    required TResult Function() swapSelectionRequested,
    required TResult Function() swapSelectionCancelled,
    required TResult Function(int index) playerSwap,
  }) {
    return swapSelectionRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult? Function()? startBattle,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function()? playerUsePotion,
    TResult? Function()? swapSelectionRequested,
    TResult? Function()? swapSelectionCancelled,
    TResult? Function(int index)? playerSwap,
  }) {
    return swapSelectionRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult Function()? startBattle,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function()? playerUsePotion,
    TResult Function()? swapSelectionRequested,
    TResult Function()? swapSelectionCancelled,
    TResult Function(int index)? playerSwap,
    required TResult orElse(),
  }) {
    if (swapSelectionRequested != null) {
      return swapSelectionRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUsePotion value) playerUsePotion,
    required TResult Function(_SwapSelectionRequested value)
        swapSelectionRequested,
    required TResult Function(_SwapSelectionCancelled value)
        swapSelectionCancelled,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return swapSelectionRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUsePotion value)? playerUsePotion,
    TResult? Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult? Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return swapSelectionRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUsePotion value)? playerUsePotion,
    TResult Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (swapSelectionRequested != null) {
      return swapSelectionRequested(this);
    }
    return orElse();
  }
}

abstract class _SwapSelectionRequested implements BattleEngineTestEvent {
  const factory _SwapSelectionRequested() = _$SwapSelectionRequestedImpl;
}

/// @nodoc
abstract class _$$SwapSelectionCancelledImplCopyWith<$Res> {
  factory _$$SwapSelectionCancelledImplCopyWith(
          _$SwapSelectionCancelledImpl value,
          $Res Function(_$SwapSelectionCancelledImpl) then) =
      __$$SwapSelectionCancelledImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SwapSelectionCancelledImplCopyWithImpl<$Res>
    extends _$BattleEngineTestEventCopyWithImpl<$Res,
        _$SwapSelectionCancelledImpl>
    implements _$$SwapSelectionCancelledImplCopyWith<$Res> {
  __$$SwapSelectionCancelledImplCopyWithImpl(
      _$SwapSelectionCancelledImpl _value,
      $Res Function(_$SwapSelectionCancelledImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEngineTestEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SwapSelectionCancelledImpl implements _SwapSelectionCancelled {
  const _$SwapSelectionCancelledImpl();

  @override
  String toString() {
    return 'BattleEngineTestEvent.swapSelectionCancelled()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SwapSelectionCancelledImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<FaCreature> playerCreatures,
            FaBattle battleConfig, List<BattleEffect>? enviromentEffects)
        started,
    required TResult Function() startBattle,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function() playerUsePotion,
    required TResult Function() swapSelectionRequested,
    required TResult Function() swapSelectionCancelled,
    required TResult Function(int index) playerSwap,
  }) {
    return swapSelectionCancelled();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult? Function()? startBattle,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function()? playerUsePotion,
    TResult? Function()? swapSelectionRequested,
    TResult? Function()? swapSelectionCancelled,
    TResult? Function(int index)? playerSwap,
  }) {
    return swapSelectionCancelled?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult Function()? startBattle,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function()? playerUsePotion,
    TResult Function()? swapSelectionRequested,
    TResult Function()? swapSelectionCancelled,
    TResult Function(int index)? playerSwap,
    required TResult orElse(),
  }) {
    if (swapSelectionCancelled != null) {
      return swapSelectionCancelled();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUsePotion value) playerUsePotion,
    required TResult Function(_SwapSelectionRequested value)
        swapSelectionRequested,
    required TResult Function(_SwapSelectionCancelled value)
        swapSelectionCancelled,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return swapSelectionCancelled(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUsePotion value)? playerUsePotion,
    TResult? Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult? Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return swapSelectionCancelled?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUsePotion value)? playerUsePotion,
    TResult Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (swapSelectionCancelled != null) {
      return swapSelectionCancelled(this);
    }
    return orElse();
  }
}

abstract class _SwapSelectionCancelled implements BattleEngineTestEvent {
  const factory _SwapSelectionCancelled() = _$SwapSelectionCancelledImpl;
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
    extends _$BattleEngineTestEventCopyWithImpl<$Res, _$PlayerSwapImpl>
    implements _$$PlayerSwapImplCopyWith<$Res> {
  __$$PlayerSwapImplCopyWithImpl(
      _$PlayerSwapImpl _value, $Res Function(_$PlayerSwapImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEngineTestEvent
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
    return 'BattleEngineTestEvent.playerSwap(index: $index)';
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

  /// Create a copy of BattleEngineTestEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerSwapImplCopyWith<_$PlayerSwapImpl> get copyWith =>
      __$$PlayerSwapImplCopyWithImpl<_$PlayerSwapImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<FaCreature> playerCreatures,
            FaBattle battleConfig, List<BattleEffect>? enviromentEffects)
        started,
    required TResult Function() startBattle,
    required TResult Function() playerBasicAttack,
    required TResult Function(String abilityId) playerUseAbility,
    required TResult Function() playerUsePotion,
    required TResult Function() swapSelectionRequested,
    required TResult Function() swapSelectionCancelled,
    required TResult Function(int index) playerSwap,
  }) {
    return playerSwap(index);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult? Function()? startBattle,
    TResult? Function()? playerBasicAttack,
    TResult? Function(String abilityId)? playerUseAbility,
    TResult? Function()? playerUsePotion,
    TResult? Function()? swapSelectionRequested,
    TResult? Function()? swapSelectionCancelled,
    TResult? Function(int index)? playerSwap,
  }) {
    return playerSwap?.call(index);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<FaCreature> playerCreatures, FaBattle battleConfig,
            List<BattleEffect>? enviromentEffects)?
        started,
    TResult Function()? startBattle,
    TResult Function()? playerBasicAttack,
    TResult Function(String abilityId)? playerUseAbility,
    TResult Function()? playerUsePotion,
    TResult Function()? swapSelectionRequested,
    TResult Function()? swapSelectionCancelled,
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
    required TResult Function(_Started value) started,
    required TResult Function(_StartBattle value) startBattle,
    required TResult Function(_PlayerBasicAttack value) playerBasicAttack,
    required TResult Function(_PlayerUseAbility value) playerUseAbility,
    required TResult Function(_PlayerUsePotion value) playerUsePotion,
    required TResult Function(_SwapSelectionRequested value)
        swapSelectionRequested,
    required TResult Function(_SwapSelectionCancelled value)
        swapSelectionCancelled,
    required TResult Function(_PlayerSwap value) playerSwap,
  }) {
    return playerSwap(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_StartBattle value)? startBattle,
    TResult? Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult? Function(_PlayerUseAbility value)? playerUseAbility,
    TResult? Function(_PlayerUsePotion value)? playerUsePotion,
    TResult? Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult? Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult? Function(_PlayerSwap value)? playerSwap,
  }) {
    return playerSwap?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_StartBattle value)? startBattle,
    TResult Function(_PlayerBasicAttack value)? playerBasicAttack,
    TResult Function(_PlayerUseAbility value)? playerUseAbility,
    TResult Function(_PlayerUsePotion value)? playerUsePotion,
    TResult Function(_SwapSelectionRequested value)? swapSelectionRequested,
    TResult Function(_SwapSelectionCancelled value)? swapSelectionCancelled,
    TResult Function(_PlayerSwap value)? playerSwap,
    required TResult orElse(),
  }) {
    if (playerSwap != null) {
      return playerSwap(this);
    }
    return orElse();
  }
}

abstract class _PlayerSwap implements BattleEngineTestEvent {
  const factory _PlayerSwap(final int index) = _$PlayerSwapImpl;

  int get index;

  /// Create a copy of BattleEngineTestEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlayerSwapImplCopyWith<_$PlayerSwapImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$BattleEngineTestState {
  bool get initialized => throw _privateConstructorUsedError;
  FaBattle? get battleConfig => throw _privateConstructorUsedError;
  BattleState? get battleState => throw _privateConstructorUsedError;
  List<BattleStateEvent> get lastEvents => throw _privateConstructorUsedError;
  List<BattleLog> get lastLogs => throw _privateConstructorUsedError;
  FaBattleInfo? get battleInfo => throw _privateConstructorUsedError;
  bool get isSelectingSwapTarget => throw _privateConstructorUsedError;
  BattleCommand? get preparedEnemyCommand => throw _privateConstructorUsedError;
  Side? get awaitingInputFrom => throw _privateConstructorUsedError;
  bool get battleEnded => throw _privateConstructorUsedError;
  Side? get winner => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;

  /// Create a copy of BattleEngineTestState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BattleEngineTestStateCopyWith<BattleEngineTestState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BattleEngineTestStateCopyWith<$Res> {
  factory $BattleEngineTestStateCopyWith(BattleEngineTestState value,
          $Res Function(BattleEngineTestState) then) =
      _$BattleEngineTestStateCopyWithImpl<$Res, BattleEngineTestState>;
  @useResult
  $Res call(
      {bool initialized,
      FaBattle? battleConfig,
      BattleState? battleState,
      List<BattleStateEvent> lastEvents,
      List<BattleLog> lastLogs,
      FaBattleInfo? battleInfo,
      bool isSelectingSwapTarget,
      BattleCommand? preparedEnemyCommand,
      Side? awaitingInputFrom,
      bool battleEnded,
      Side? winner,
      String? message});

  $FaBattleCopyWith<$Res>? get battleConfig;
  $FaBattleInfoCopyWith<$Res>? get battleInfo;
}

/// @nodoc
class _$BattleEngineTestStateCopyWithImpl<$Res,
        $Val extends BattleEngineTestState>
    implements $BattleEngineTestStateCopyWith<$Res> {
  _$BattleEngineTestStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BattleEngineTestState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? initialized = null,
    Object? battleConfig = freezed,
    Object? battleState = freezed,
    Object? lastEvents = null,
    Object? lastLogs = null,
    Object? battleInfo = freezed,
    Object? isSelectingSwapTarget = null,
    Object? preparedEnemyCommand = freezed,
    Object? awaitingInputFrom = freezed,
    Object? battleEnded = null,
    Object? winner = freezed,
    Object? message = freezed,
  }) {
    return _then(_value.copyWith(
      initialized: null == initialized
          ? _value.initialized
          : initialized // ignore: cast_nullable_to_non_nullable
              as bool,
      battleConfig: freezed == battleConfig
          ? _value.battleConfig
          : battleConfig // ignore: cast_nullable_to_non_nullable
              as FaBattle?,
      battleState: freezed == battleState
          ? _value.battleState
          : battleState // ignore: cast_nullable_to_non_nullable
              as BattleState?,
      lastEvents: null == lastEvents
          ? _value.lastEvents
          : lastEvents // ignore: cast_nullable_to_non_nullable
              as List<BattleStateEvent>,
      lastLogs: null == lastLogs
          ? _value.lastLogs
          : lastLogs // ignore: cast_nullable_to_non_nullable
              as List<BattleLog>,
      battleInfo: freezed == battleInfo
          ? _value.battleInfo
          : battleInfo // ignore: cast_nullable_to_non_nullable
              as FaBattleInfo?,
      isSelectingSwapTarget: null == isSelectingSwapTarget
          ? _value.isSelectingSwapTarget
          : isSelectingSwapTarget // ignore: cast_nullable_to_non_nullable
              as bool,
      preparedEnemyCommand: freezed == preparedEnemyCommand
          ? _value.preparedEnemyCommand
          : preparedEnemyCommand // ignore: cast_nullable_to_non_nullable
              as BattleCommand?,
      awaitingInputFrom: freezed == awaitingInputFrom
          ? _value.awaitingInputFrom
          : awaitingInputFrom // ignore: cast_nullable_to_non_nullable
              as Side?,
      battleEnded: null == battleEnded
          ? _value.battleEnded
          : battleEnded // ignore: cast_nullable_to_non_nullable
              as bool,
      winner: freezed == winner
          ? _value.winner
          : winner // ignore: cast_nullable_to_non_nullable
              as Side?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of BattleEngineTestState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaBattleCopyWith<$Res>? get battleConfig {
    if (_value.battleConfig == null) {
      return null;
    }

    return $FaBattleCopyWith<$Res>(_value.battleConfig!, (value) {
      return _then(_value.copyWith(battleConfig: value) as $Val);
    });
  }

  /// Create a copy of BattleEngineTestState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaBattleInfoCopyWith<$Res>? get battleInfo {
    if (_value.battleInfo == null) {
      return null;
    }

    return $FaBattleInfoCopyWith<$Res>(_value.battleInfo!, (value) {
      return _then(_value.copyWith(battleInfo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BattleEngineTestStateImplCopyWith<$Res>
    implements $BattleEngineTestStateCopyWith<$Res> {
  factory _$$BattleEngineTestStateImplCopyWith(
          _$BattleEngineTestStateImpl value,
          $Res Function(_$BattleEngineTestStateImpl) then) =
      __$$BattleEngineTestStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool initialized,
      FaBattle? battleConfig,
      BattleState? battleState,
      List<BattleStateEvent> lastEvents,
      List<BattleLog> lastLogs,
      FaBattleInfo? battleInfo,
      bool isSelectingSwapTarget,
      BattleCommand? preparedEnemyCommand,
      Side? awaitingInputFrom,
      bool battleEnded,
      Side? winner,
      String? message});

  @override
  $FaBattleCopyWith<$Res>? get battleConfig;
  @override
  $FaBattleInfoCopyWith<$Res>? get battleInfo;
}

/// @nodoc
class __$$BattleEngineTestStateImplCopyWithImpl<$Res>
    extends _$BattleEngineTestStateCopyWithImpl<$Res,
        _$BattleEngineTestStateImpl>
    implements _$$BattleEngineTestStateImplCopyWith<$Res> {
  __$$BattleEngineTestStateImplCopyWithImpl(_$BattleEngineTestStateImpl _value,
      $Res Function(_$BattleEngineTestStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of BattleEngineTestState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? initialized = null,
    Object? battleConfig = freezed,
    Object? battleState = freezed,
    Object? lastEvents = null,
    Object? lastLogs = null,
    Object? battleInfo = freezed,
    Object? isSelectingSwapTarget = null,
    Object? preparedEnemyCommand = freezed,
    Object? awaitingInputFrom = freezed,
    Object? battleEnded = null,
    Object? winner = freezed,
    Object? message = freezed,
  }) {
    return _then(_$BattleEngineTestStateImpl(
      initialized: null == initialized
          ? _value.initialized
          : initialized // ignore: cast_nullable_to_non_nullable
              as bool,
      battleConfig: freezed == battleConfig
          ? _value.battleConfig
          : battleConfig // ignore: cast_nullable_to_non_nullable
              as FaBattle?,
      battleState: freezed == battleState
          ? _value.battleState
          : battleState // ignore: cast_nullable_to_non_nullable
              as BattleState?,
      lastEvents: null == lastEvents
          ? _value._lastEvents
          : lastEvents // ignore: cast_nullable_to_non_nullable
              as List<BattleStateEvent>,
      lastLogs: null == lastLogs
          ? _value._lastLogs
          : lastLogs // ignore: cast_nullable_to_non_nullable
              as List<BattleLog>,
      battleInfo: freezed == battleInfo
          ? _value.battleInfo
          : battleInfo // ignore: cast_nullable_to_non_nullable
              as FaBattleInfo?,
      isSelectingSwapTarget: null == isSelectingSwapTarget
          ? _value.isSelectingSwapTarget
          : isSelectingSwapTarget // ignore: cast_nullable_to_non_nullable
              as bool,
      preparedEnemyCommand: freezed == preparedEnemyCommand
          ? _value.preparedEnemyCommand
          : preparedEnemyCommand // ignore: cast_nullable_to_non_nullable
              as BattleCommand?,
      awaitingInputFrom: freezed == awaitingInputFrom
          ? _value.awaitingInputFrom
          : awaitingInputFrom // ignore: cast_nullable_to_non_nullable
              as Side?,
      battleEnded: null == battleEnded
          ? _value.battleEnded
          : battleEnded // ignore: cast_nullable_to_non_nullable
              as bool,
      winner: freezed == winner
          ? _value.winner
          : winner // ignore: cast_nullable_to_non_nullable
              as Side?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$BattleEngineTestStateImpl implements _BattleEngineTestState {
  const _$BattleEngineTestStateImpl(
      {this.initialized = false,
      this.battleConfig,
      this.battleState,
      final List<BattleStateEvent> lastEvents = const <BattleStateEvent>[],
      final List<BattleLog> lastLogs = const <BattleLog>[],
      this.battleInfo,
      this.isSelectingSwapTarget = false,
      this.preparedEnemyCommand,
      this.awaitingInputFrom,
      this.battleEnded = false,
      this.winner,
      this.message})
      : _lastEvents = lastEvents,
        _lastLogs = lastLogs;

  @override
  @JsonKey()
  final bool initialized;
  @override
  final FaBattle? battleConfig;
  @override
  final BattleState? battleState;
  final List<BattleStateEvent> _lastEvents;
  @override
  @JsonKey()
  List<BattleStateEvent> get lastEvents {
    if (_lastEvents is EqualUnmodifiableListView) return _lastEvents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lastEvents);
  }

  final List<BattleLog> _lastLogs;
  @override
  @JsonKey()
  List<BattleLog> get lastLogs {
    if (_lastLogs is EqualUnmodifiableListView) return _lastLogs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lastLogs);
  }

  @override
  final FaBattleInfo? battleInfo;
  @override
  @JsonKey()
  final bool isSelectingSwapTarget;
  @override
  final BattleCommand? preparedEnemyCommand;
  @override
  final Side? awaitingInputFrom;
  @override
  @JsonKey()
  final bool battleEnded;
  @override
  final Side? winner;
  @override
  final String? message;

  @override
  String toString() {
    return 'BattleEngineTestState(initialized: $initialized, battleConfig: $battleConfig, battleState: $battleState, lastEvents: $lastEvents, lastLogs: $lastLogs, battleInfo: $battleInfo, isSelectingSwapTarget: $isSelectingSwapTarget, preparedEnemyCommand: $preparedEnemyCommand, awaitingInputFrom: $awaitingInputFrom, battleEnded: $battleEnded, winner: $winner, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BattleEngineTestStateImpl &&
            (identical(other.initialized, initialized) ||
                other.initialized == initialized) &&
            (identical(other.battleConfig, battleConfig) ||
                other.battleConfig == battleConfig) &&
            (identical(other.battleState, battleState) ||
                other.battleState == battleState) &&
            const DeepCollectionEquality()
                .equals(other._lastEvents, _lastEvents) &&
            const DeepCollectionEquality().equals(other._lastLogs, _lastLogs) &&
            (identical(other.battleInfo, battleInfo) ||
                other.battleInfo == battleInfo) &&
            (identical(other.isSelectingSwapTarget, isSelectingSwapTarget) ||
                other.isSelectingSwapTarget == isSelectingSwapTarget) &&
            (identical(other.preparedEnemyCommand, preparedEnemyCommand) ||
                other.preparedEnemyCommand == preparedEnemyCommand) &&
            (identical(other.awaitingInputFrom, awaitingInputFrom) ||
                other.awaitingInputFrom == awaitingInputFrom) &&
            (identical(other.battleEnded, battleEnded) ||
                other.battleEnded == battleEnded) &&
            (identical(other.winner, winner) || other.winner == winner) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      initialized,
      battleConfig,
      battleState,
      const DeepCollectionEquality().hash(_lastEvents),
      const DeepCollectionEquality().hash(_lastLogs),
      battleInfo,
      isSelectingSwapTarget,
      preparedEnemyCommand,
      awaitingInputFrom,
      battleEnded,
      winner,
      message);

  /// Create a copy of BattleEngineTestState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BattleEngineTestStateImplCopyWith<_$BattleEngineTestStateImpl>
      get copyWith => __$$BattleEngineTestStateImplCopyWithImpl<
          _$BattleEngineTestStateImpl>(this, _$identity);
}

abstract class _BattleEngineTestState implements BattleEngineTestState {
  const factory _BattleEngineTestState(
      {final bool initialized,
      final FaBattle? battleConfig,
      final BattleState? battleState,
      final List<BattleStateEvent> lastEvents,
      final List<BattleLog> lastLogs,
      final FaBattleInfo? battleInfo,
      final bool isSelectingSwapTarget,
      final BattleCommand? preparedEnemyCommand,
      final Side? awaitingInputFrom,
      final bool battleEnded,
      final Side? winner,
      final String? message}) = _$BattleEngineTestStateImpl;

  @override
  bool get initialized;
  @override
  FaBattle? get battleConfig;
  @override
  BattleState? get battleState;
  @override
  List<BattleStateEvent> get lastEvents;
  @override
  List<BattleLog> get lastLogs;
  @override
  FaBattleInfo? get battleInfo;
  @override
  bool get isSelectingSwapTarget;
  @override
  BattleCommand? get preparedEnemyCommand;
  @override
  Side? get awaitingInputFrom;
  @override
  bool get battleEnded;
  @override
  Side? get winner;
  @override
  String? get message;

  /// Create a copy of BattleEngineTestState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BattleEngineTestStateImplCopyWith<_$BattleEngineTestStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
