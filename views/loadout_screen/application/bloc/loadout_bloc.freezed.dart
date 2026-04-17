// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loadout_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LoadoutEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)
        init,
    required TResult Function(FaCreature? creature) selectCreature,
    required TResult Function(CreatureSort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaCreature> rawCreatures) refetchCollection,
    required TResult Function(FaLoadout loadout) refetchLoadout,
    required TResult Function(FaCreature creature, int slotId)
        setCreatureToSlotFromInventory,
    required TResult Function(
            FaCreature creature, int slotId, int fromSlotIndex)
        setCreatureToSlotMove,
    required TResult Function(FaCreature creature, int slotId)
        removeCreatureFromSlot,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult? Function(FaCreature? creature)? selectCreature,
    TResult? Function(CreatureSort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult? Function(FaLoadout loadout)? refetchLoadout,
    TResult? Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult? Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult? Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult Function(FaCreature? creature)? selectCreature,
    TResult Function(CreatureSort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult Function(FaLoadout loadout)? refetchLoadout,
    TResult Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchCollection value) refetchCollection,
    required TResult Function(_RefetchLoadout value) refetchLoadout,
    required TResult Function(_SetCreatureToSlotFromInventory value)
        setCreatureToSlotFromInventory,
    required TResult Function(_SetCreatureToSlotMove value)
        setCreatureToSlotMove,
    required TResult Function(_RemoveCreatureFromSlot value)
        removeCreatureFromSlot,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchCollection value)? refetchCollection,
    TResult? Function(_RefetchLoadout value)? refetchLoadout,
    TResult? Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult? Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult? Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchCollection value)? refetchCollection,
    TResult Function(_RefetchLoadout value)? refetchLoadout,
    TResult Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoadoutEventCopyWith<$Res> {
  factory $LoadoutEventCopyWith(
          LoadoutEvent value, $Res Function(LoadoutEvent) then) =
      _$LoadoutEventCopyWithImpl<$Res, LoadoutEvent>;
}

/// @nodoc
class _$LoadoutEventCopyWithImpl<$Res, $Val extends LoadoutEvent>
    implements $LoadoutEventCopyWith<$Res> {
  _$LoadoutEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitImplCopyWith<$Res> {
  factory _$$InitImplCopyWith(
          _$InitImpl value, $Res Function(_$InitImpl) then) =
      __$$InitImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String userId, List<FaCreature> rawCreatures, FaLoadout loadout});

  $FaLoadoutCopyWith<$Res> get loadout;
}

/// @nodoc
class __$$InitImplCopyWithImpl<$Res>
    extends _$LoadoutEventCopyWithImpl<$Res, _$InitImpl>
    implements _$$InitImplCopyWith<$Res> {
  __$$InitImplCopyWithImpl(_$InitImpl _value, $Res Function(_$InitImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? rawCreatures = null,
    Object? loadout = null,
  }) {
    return _then(_$InitImpl(
      null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      null == rawCreatures
          ? _value._rawCreatures
          : rawCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      null == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout,
    ));
  }

  /// Create a copy of LoadoutEvent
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

class _$InitImpl implements _Init {
  const _$InitImpl(
      this.userId, final List<FaCreature> rawCreatures, this.loadout)
      : _rawCreatures = rawCreatures;

  @override
  final String userId;
  final List<FaCreature> _rawCreatures;
  @override
  List<FaCreature> get rawCreatures {
    if (_rawCreatures is EqualUnmodifiableListView) return _rawCreatures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rawCreatures);
  }

  @override
  final FaLoadout loadout;

  @override
  String toString() {
    return 'LoadoutEvent.init(userId: $userId, rawCreatures: $rawCreatures, loadout: $loadout)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            const DeepCollectionEquality()
                .equals(other._rawCreatures, _rawCreatures) &&
            (identical(other.loadout, loadout) || other.loadout == loadout));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId,
      const DeepCollectionEquality().hash(_rawCreatures), loadout);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
      __$$InitImplCopyWithImpl<_$InitImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)
        init,
    required TResult Function(FaCreature? creature) selectCreature,
    required TResult Function(CreatureSort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaCreature> rawCreatures) refetchCollection,
    required TResult Function(FaLoadout loadout) refetchLoadout,
    required TResult Function(FaCreature creature, int slotId)
        setCreatureToSlotFromInventory,
    required TResult Function(
            FaCreature creature, int slotId, int fromSlotIndex)
        setCreatureToSlotMove,
    required TResult Function(FaCreature creature, int slotId)
        removeCreatureFromSlot,
  }) {
    return init(userId, rawCreatures, loadout);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult? Function(FaCreature? creature)? selectCreature,
    TResult? Function(CreatureSort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult? Function(FaLoadout loadout)? refetchLoadout,
    TResult? Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult? Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult? Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
  }) {
    return init?.call(userId, rawCreatures, loadout);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult Function(FaCreature? creature)? selectCreature,
    TResult Function(CreatureSort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult Function(FaLoadout loadout)? refetchLoadout,
    TResult Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(userId, rawCreatures, loadout);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchCollection value) refetchCollection,
    required TResult Function(_RefetchLoadout value) refetchLoadout,
    required TResult Function(_SetCreatureToSlotFromInventory value)
        setCreatureToSlotFromInventory,
    required TResult Function(_SetCreatureToSlotMove value)
        setCreatureToSlotMove,
    required TResult Function(_RemoveCreatureFromSlot value)
        removeCreatureFromSlot,
  }) {
    return init(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchCollection value)? refetchCollection,
    TResult? Function(_RefetchLoadout value)? refetchLoadout,
    TResult? Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult? Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult? Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
  }) {
    return init?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchCollection value)? refetchCollection,
    TResult Function(_RefetchLoadout value)? refetchLoadout,
    TResult Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(this);
    }
    return orElse();
  }
}

abstract class _Init implements LoadoutEvent {
  const factory _Init(final String userId, final List<FaCreature> rawCreatures,
      final FaLoadout loadout) = _$InitImpl;

  String get userId;
  List<FaCreature> get rawCreatures;
  FaLoadout get loadout;

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectCreatureImplCopyWith<$Res> {
  factory _$$SelectCreatureImplCopyWith(_$SelectCreatureImpl value,
          $Res Function(_$SelectCreatureImpl) then) =
      __$$SelectCreatureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaCreature? creature});

  $FaCreatureCopyWith<$Res>? get creature;
}

/// @nodoc
class __$$SelectCreatureImplCopyWithImpl<$Res>
    extends _$LoadoutEventCopyWithImpl<$Res, _$SelectCreatureImpl>
    implements _$$SelectCreatureImplCopyWith<$Res> {
  __$$SelectCreatureImplCopyWithImpl(
      _$SelectCreatureImpl _value, $Res Function(_$SelectCreatureImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? creature = freezed,
  }) {
    return _then(_$SelectCreatureImpl(
      freezed == creature
          ? _value.creature
          : creature // ignore: cast_nullable_to_non_nullable
              as FaCreature?,
    ));
  }

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaCreatureCopyWith<$Res>? get creature {
    if (_value.creature == null) {
      return null;
    }

    return $FaCreatureCopyWith<$Res>(_value.creature!, (value) {
      return _then(_value.copyWith(creature: value));
    });
  }
}

/// @nodoc

class _$SelectCreatureImpl implements _SelectCreature {
  const _$SelectCreatureImpl(this.creature);

  @override
  final FaCreature? creature;

  @override
  String toString() {
    return 'LoadoutEvent.selectCreature(creature: $creature)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectCreatureImpl &&
            (identical(other.creature, creature) ||
                other.creature == creature));
  }

  @override
  int get hashCode => Object.hash(runtimeType, creature);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectCreatureImplCopyWith<_$SelectCreatureImpl> get copyWith =>
      __$$SelectCreatureImplCopyWithImpl<_$SelectCreatureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)
        init,
    required TResult Function(FaCreature? creature) selectCreature,
    required TResult Function(CreatureSort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaCreature> rawCreatures) refetchCollection,
    required TResult Function(FaLoadout loadout) refetchLoadout,
    required TResult Function(FaCreature creature, int slotId)
        setCreatureToSlotFromInventory,
    required TResult Function(
            FaCreature creature, int slotId, int fromSlotIndex)
        setCreatureToSlotMove,
    required TResult Function(FaCreature creature, int slotId)
        removeCreatureFromSlot,
  }) {
    return selectCreature(creature);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult? Function(FaCreature? creature)? selectCreature,
    TResult? Function(CreatureSort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult? Function(FaLoadout loadout)? refetchLoadout,
    TResult? Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult? Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult? Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
  }) {
    return selectCreature?.call(creature);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult Function(FaCreature? creature)? selectCreature,
    TResult Function(CreatureSort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult Function(FaLoadout loadout)? refetchLoadout,
    TResult Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (selectCreature != null) {
      return selectCreature(creature);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchCollection value) refetchCollection,
    required TResult Function(_RefetchLoadout value) refetchLoadout,
    required TResult Function(_SetCreatureToSlotFromInventory value)
        setCreatureToSlotFromInventory,
    required TResult Function(_SetCreatureToSlotMove value)
        setCreatureToSlotMove,
    required TResult Function(_RemoveCreatureFromSlot value)
        removeCreatureFromSlot,
  }) {
    return selectCreature(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchCollection value)? refetchCollection,
    TResult? Function(_RefetchLoadout value)? refetchLoadout,
    TResult? Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult? Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult? Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
  }) {
    return selectCreature?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchCollection value)? refetchCollection,
    TResult Function(_RefetchLoadout value)? refetchLoadout,
    TResult Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (selectCreature != null) {
      return selectCreature(this);
    }
    return orElse();
  }
}

abstract class _SelectCreature implements LoadoutEvent {
  const factory _SelectCreature(final FaCreature? creature) =
      _$SelectCreatureImpl;

  FaCreature? get creature;

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectCreatureImplCopyWith<_$SelectCreatureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ChangeSortTypeImplCopyWith<$Res> {
  factory _$$ChangeSortTypeImplCopyWith(_$ChangeSortTypeImpl value,
          $Res Function(_$ChangeSortTypeImpl) then) =
      __$$ChangeSortTypeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({CreatureSort sortType});
}

/// @nodoc
class __$$ChangeSortTypeImplCopyWithImpl<$Res>
    extends _$LoadoutEventCopyWithImpl<$Res, _$ChangeSortTypeImpl>
    implements _$$ChangeSortTypeImplCopyWith<$Res> {
  __$$ChangeSortTypeImplCopyWithImpl(
      _$ChangeSortTypeImpl _value, $Res Function(_$ChangeSortTypeImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sortType = null,
  }) {
    return _then(_$ChangeSortTypeImpl(
      null == sortType
          ? _value.sortType
          : sortType // ignore: cast_nullable_to_non_nullable
              as CreatureSort,
    ));
  }
}

/// @nodoc

class _$ChangeSortTypeImpl implements _ChangeSortType {
  const _$ChangeSortTypeImpl(this.sortType);

  @override
  final CreatureSort sortType;

  @override
  String toString() {
    return 'LoadoutEvent.changeSortType(sortType: $sortType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChangeSortTypeImpl &&
            (identical(other.sortType, sortType) ||
                other.sortType == sortType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, sortType);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChangeSortTypeImplCopyWith<_$ChangeSortTypeImpl> get copyWith =>
      __$$ChangeSortTypeImplCopyWithImpl<_$ChangeSortTypeImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)
        init,
    required TResult Function(FaCreature? creature) selectCreature,
    required TResult Function(CreatureSort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaCreature> rawCreatures) refetchCollection,
    required TResult Function(FaLoadout loadout) refetchLoadout,
    required TResult Function(FaCreature creature, int slotId)
        setCreatureToSlotFromInventory,
    required TResult Function(
            FaCreature creature, int slotId, int fromSlotIndex)
        setCreatureToSlotMove,
    required TResult Function(FaCreature creature, int slotId)
        removeCreatureFromSlot,
  }) {
    return changeSortType(sortType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult? Function(FaCreature? creature)? selectCreature,
    TResult? Function(CreatureSort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult? Function(FaLoadout loadout)? refetchLoadout,
    TResult? Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult? Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult? Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
  }) {
    return changeSortType?.call(sortType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult Function(FaCreature? creature)? selectCreature,
    TResult Function(CreatureSort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult Function(FaLoadout loadout)? refetchLoadout,
    TResult Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (changeSortType != null) {
      return changeSortType(sortType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchCollection value) refetchCollection,
    required TResult Function(_RefetchLoadout value) refetchLoadout,
    required TResult Function(_SetCreatureToSlotFromInventory value)
        setCreatureToSlotFromInventory,
    required TResult Function(_SetCreatureToSlotMove value)
        setCreatureToSlotMove,
    required TResult Function(_RemoveCreatureFromSlot value)
        removeCreatureFromSlot,
  }) {
    return changeSortType(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchCollection value)? refetchCollection,
    TResult? Function(_RefetchLoadout value)? refetchLoadout,
    TResult? Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult? Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult? Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
  }) {
    return changeSortType?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchCollection value)? refetchCollection,
    TResult Function(_RefetchLoadout value)? refetchLoadout,
    TResult Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (changeSortType != null) {
      return changeSortType(this);
    }
    return orElse();
  }
}

abstract class _ChangeSortType implements LoadoutEvent {
  const factory _ChangeSortType(final CreatureSort sortType) =
      _$ChangeSortTypeImpl;

  CreatureSort get sortType;

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChangeSortTypeImplCopyWith<_$ChangeSortTypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FilterByTextImplCopyWith<$Res> {
  factory _$$FilterByTextImplCopyWith(
          _$FilterByTextImpl value, $Res Function(_$FilterByTextImpl) then) =
      __$$FilterByTextImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String text});
}

/// @nodoc
class __$$FilterByTextImplCopyWithImpl<$Res>
    extends _$LoadoutEventCopyWithImpl<$Res, _$FilterByTextImpl>
    implements _$$FilterByTextImplCopyWith<$Res> {
  __$$FilterByTextImplCopyWithImpl(
      _$FilterByTextImpl _value, $Res Function(_$FilterByTextImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
  }) {
    return _then(_$FilterByTextImpl(
      null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FilterByTextImpl implements _FilterByText {
  const _$FilterByTextImpl(this.text);

  @override
  final String text;

  @override
  String toString() {
    return 'LoadoutEvent.filterByText(text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FilterByTextImpl &&
            (identical(other.text, text) || other.text == text));
  }

  @override
  int get hashCode => Object.hash(runtimeType, text);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FilterByTextImplCopyWith<_$FilterByTextImpl> get copyWith =>
      __$$FilterByTextImplCopyWithImpl<_$FilterByTextImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)
        init,
    required TResult Function(FaCreature? creature) selectCreature,
    required TResult Function(CreatureSort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaCreature> rawCreatures) refetchCollection,
    required TResult Function(FaLoadout loadout) refetchLoadout,
    required TResult Function(FaCreature creature, int slotId)
        setCreatureToSlotFromInventory,
    required TResult Function(
            FaCreature creature, int slotId, int fromSlotIndex)
        setCreatureToSlotMove,
    required TResult Function(FaCreature creature, int slotId)
        removeCreatureFromSlot,
  }) {
    return filterByText(text);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult? Function(FaCreature? creature)? selectCreature,
    TResult? Function(CreatureSort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult? Function(FaLoadout loadout)? refetchLoadout,
    TResult? Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult? Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult? Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
  }) {
    return filterByText?.call(text);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult Function(FaCreature? creature)? selectCreature,
    TResult Function(CreatureSort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult Function(FaLoadout loadout)? refetchLoadout,
    TResult Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (filterByText != null) {
      return filterByText(text);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchCollection value) refetchCollection,
    required TResult Function(_RefetchLoadout value) refetchLoadout,
    required TResult Function(_SetCreatureToSlotFromInventory value)
        setCreatureToSlotFromInventory,
    required TResult Function(_SetCreatureToSlotMove value)
        setCreatureToSlotMove,
    required TResult Function(_RemoveCreatureFromSlot value)
        removeCreatureFromSlot,
  }) {
    return filterByText(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchCollection value)? refetchCollection,
    TResult? Function(_RefetchLoadout value)? refetchLoadout,
    TResult? Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult? Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult? Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
  }) {
    return filterByText?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchCollection value)? refetchCollection,
    TResult Function(_RefetchLoadout value)? refetchLoadout,
    TResult Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (filterByText != null) {
      return filterByText(this);
    }
    return orElse();
  }
}

abstract class _FilterByText implements LoadoutEvent {
  const factory _FilterByText(final String text) = _$FilterByTextImpl;

  String get text;

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FilterByTextImplCopyWith<_$FilterByTextImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RefetchCollectionImplCopyWith<$Res> {
  factory _$$RefetchCollectionImplCopyWith(_$RefetchCollectionImpl value,
          $Res Function(_$RefetchCollectionImpl) then) =
      __$$RefetchCollectionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<FaCreature> rawCreatures});
}

/// @nodoc
class __$$RefetchCollectionImplCopyWithImpl<$Res>
    extends _$LoadoutEventCopyWithImpl<$Res, _$RefetchCollectionImpl>
    implements _$$RefetchCollectionImplCopyWith<$Res> {
  __$$RefetchCollectionImplCopyWithImpl(_$RefetchCollectionImpl _value,
      $Res Function(_$RefetchCollectionImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rawCreatures = null,
  }) {
    return _then(_$RefetchCollectionImpl(
      null == rawCreatures
          ? _value._rawCreatures
          : rawCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
    ));
  }
}

/// @nodoc

class _$RefetchCollectionImpl implements _RefetchCollection {
  const _$RefetchCollectionImpl(final List<FaCreature> rawCreatures)
      : _rawCreatures = rawCreatures;

  final List<FaCreature> _rawCreatures;
  @override
  List<FaCreature> get rawCreatures {
    if (_rawCreatures is EqualUnmodifiableListView) return _rawCreatures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rawCreatures);
  }

  @override
  String toString() {
    return 'LoadoutEvent.refetchCollection(rawCreatures: $rawCreatures)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RefetchCollectionImpl &&
            const DeepCollectionEquality()
                .equals(other._rawCreatures, _rawCreatures));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_rawCreatures));

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RefetchCollectionImplCopyWith<_$RefetchCollectionImpl> get copyWith =>
      __$$RefetchCollectionImplCopyWithImpl<_$RefetchCollectionImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)
        init,
    required TResult Function(FaCreature? creature) selectCreature,
    required TResult Function(CreatureSort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaCreature> rawCreatures) refetchCollection,
    required TResult Function(FaLoadout loadout) refetchLoadout,
    required TResult Function(FaCreature creature, int slotId)
        setCreatureToSlotFromInventory,
    required TResult Function(
            FaCreature creature, int slotId, int fromSlotIndex)
        setCreatureToSlotMove,
    required TResult Function(FaCreature creature, int slotId)
        removeCreatureFromSlot,
  }) {
    return refetchCollection(rawCreatures);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult? Function(FaCreature? creature)? selectCreature,
    TResult? Function(CreatureSort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult? Function(FaLoadout loadout)? refetchLoadout,
    TResult? Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult? Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult? Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
  }) {
    return refetchCollection?.call(rawCreatures);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult Function(FaCreature? creature)? selectCreature,
    TResult Function(CreatureSort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult Function(FaLoadout loadout)? refetchLoadout,
    TResult Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (refetchCollection != null) {
      return refetchCollection(rawCreatures);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchCollection value) refetchCollection,
    required TResult Function(_RefetchLoadout value) refetchLoadout,
    required TResult Function(_SetCreatureToSlotFromInventory value)
        setCreatureToSlotFromInventory,
    required TResult Function(_SetCreatureToSlotMove value)
        setCreatureToSlotMove,
    required TResult Function(_RemoveCreatureFromSlot value)
        removeCreatureFromSlot,
  }) {
    return refetchCollection(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchCollection value)? refetchCollection,
    TResult? Function(_RefetchLoadout value)? refetchLoadout,
    TResult? Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult? Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult? Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
  }) {
    return refetchCollection?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchCollection value)? refetchCollection,
    TResult Function(_RefetchLoadout value)? refetchLoadout,
    TResult Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (refetchCollection != null) {
      return refetchCollection(this);
    }
    return orElse();
  }
}

abstract class _RefetchCollection implements LoadoutEvent {
  const factory _RefetchCollection(final List<FaCreature> rawCreatures) =
      _$RefetchCollectionImpl;

  List<FaCreature> get rawCreatures;

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RefetchCollectionImplCopyWith<_$RefetchCollectionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RefetchLoadoutImplCopyWith<$Res> {
  factory _$$RefetchLoadoutImplCopyWith(_$RefetchLoadoutImpl value,
          $Res Function(_$RefetchLoadoutImpl) then) =
      __$$RefetchLoadoutImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaLoadout loadout});

  $FaLoadoutCopyWith<$Res> get loadout;
}

/// @nodoc
class __$$RefetchLoadoutImplCopyWithImpl<$Res>
    extends _$LoadoutEventCopyWithImpl<$Res, _$RefetchLoadoutImpl>
    implements _$$RefetchLoadoutImplCopyWith<$Res> {
  __$$RefetchLoadoutImplCopyWithImpl(
      _$RefetchLoadoutImpl _value, $Res Function(_$RefetchLoadoutImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loadout = null,
  }) {
    return _then(_$RefetchLoadoutImpl(
      null == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout,
    ));
  }

  /// Create a copy of LoadoutEvent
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

class _$RefetchLoadoutImpl implements _RefetchLoadout {
  const _$RefetchLoadoutImpl(this.loadout);

  @override
  final FaLoadout loadout;

  @override
  String toString() {
    return 'LoadoutEvent.refetchLoadout(loadout: $loadout)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RefetchLoadoutImpl &&
            (identical(other.loadout, loadout) || other.loadout == loadout));
  }

  @override
  int get hashCode => Object.hash(runtimeType, loadout);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RefetchLoadoutImplCopyWith<_$RefetchLoadoutImpl> get copyWith =>
      __$$RefetchLoadoutImplCopyWithImpl<_$RefetchLoadoutImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)
        init,
    required TResult Function(FaCreature? creature) selectCreature,
    required TResult Function(CreatureSort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaCreature> rawCreatures) refetchCollection,
    required TResult Function(FaLoadout loadout) refetchLoadout,
    required TResult Function(FaCreature creature, int slotId)
        setCreatureToSlotFromInventory,
    required TResult Function(
            FaCreature creature, int slotId, int fromSlotIndex)
        setCreatureToSlotMove,
    required TResult Function(FaCreature creature, int slotId)
        removeCreatureFromSlot,
  }) {
    return refetchLoadout(loadout);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult? Function(FaCreature? creature)? selectCreature,
    TResult? Function(CreatureSort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult? Function(FaLoadout loadout)? refetchLoadout,
    TResult? Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult? Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult? Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
  }) {
    return refetchLoadout?.call(loadout);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult Function(FaCreature? creature)? selectCreature,
    TResult Function(CreatureSort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult Function(FaLoadout loadout)? refetchLoadout,
    TResult Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (refetchLoadout != null) {
      return refetchLoadout(loadout);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchCollection value) refetchCollection,
    required TResult Function(_RefetchLoadout value) refetchLoadout,
    required TResult Function(_SetCreatureToSlotFromInventory value)
        setCreatureToSlotFromInventory,
    required TResult Function(_SetCreatureToSlotMove value)
        setCreatureToSlotMove,
    required TResult Function(_RemoveCreatureFromSlot value)
        removeCreatureFromSlot,
  }) {
    return refetchLoadout(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchCollection value)? refetchCollection,
    TResult? Function(_RefetchLoadout value)? refetchLoadout,
    TResult? Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult? Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult? Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
  }) {
    return refetchLoadout?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchCollection value)? refetchCollection,
    TResult Function(_RefetchLoadout value)? refetchLoadout,
    TResult Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (refetchLoadout != null) {
      return refetchLoadout(this);
    }
    return orElse();
  }
}

abstract class _RefetchLoadout implements LoadoutEvent {
  const factory _RefetchLoadout(final FaLoadout loadout) = _$RefetchLoadoutImpl;

  FaLoadout get loadout;

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RefetchLoadoutImplCopyWith<_$RefetchLoadoutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SetCreatureToSlotFromInventoryImplCopyWith<$Res> {
  factory _$$SetCreatureToSlotFromInventoryImplCopyWith(
          _$SetCreatureToSlotFromInventoryImpl value,
          $Res Function(_$SetCreatureToSlotFromInventoryImpl) then) =
      __$$SetCreatureToSlotFromInventoryImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaCreature creature, int slotId});

  $FaCreatureCopyWith<$Res> get creature;
}

/// @nodoc
class __$$SetCreatureToSlotFromInventoryImplCopyWithImpl<$Res>
    extends _$LoadoutEventCopyWithImpl<$Res,
        _$SetCreatureToSlotFromInventoryImpl>
    implements _$$SetCreatureToSlotFromInventoryImplCopyWith<$Res> {
  __$$SetCreatureToSlotFromInventoryImplCopyWithImpl(
      _$SetCreatureToSlotFromInventoryImpl _value,
      $Res Function(_$SetCreatureToSlotFromInventoryImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? creature = null,
    Object? slotId = null,
  }) {
    return _then(_$SetCreatureToSlotFromInventoryImpl(
      null == creature
          ? _value.creature
          : creature // ignore: cast_nullable_to_non_nullable
              as FaCreature,
      null == slotId
          ? _value.slotId
          : slotId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaCreatureCopyWith<$Res> get creature {
    return $FaCreatureCopyWith<$Res>(_value.creature, (value) {
      return _then(_value.copyWith(creature: value));
    });
  }
}

/// @nodoc

class _$SetCreatureToSlotFromInventoryImpl
    implements _SetCreatureToSlotFromInventory {
  const _$SetCreatureToSlotFromInventoryImpl(this.creature, this.slotId);

  @override
  final FaCreature creature;
  @override
  final int slotId;

  @override
  String toString() {
    return 'LoadoutEvent.setCreatureToSlotFromInventory(creature: $creature, slotId: $slotId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetCreatureToSlotFromInventoryImpl &&
            (identical(other.creature, creature) ||
                other.creature == creature) &&
            (identical(other.slotId, slotId) || other.slotId == slotId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, creature, slotId);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetCreatureToSlotFromInventoryImplCopyWith<
          _$SetCreatureToSlotFromInventoryImpl>
      get copyWith => __$$SetCreatureToSlotFromInventoryImplCopyWithImpl<
          _$SetCreatureToSlotFromInventoryImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)
        init,
    required TResult Function(FaCreature? creature) selectCreature,
    required TResult Function(CreatureSort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaCreature> rawCreatures) refetchCollection,
    required TResult Function(FaLoadout loadout) refetchLoadout,
    required TResult Function(FaCreature creature, int slotId)
        setCreatureToSlotFromInventory,
    required TResult Function(
            FaCreature creature, int slotId, int fromSlotIndex)
        setCreatureToSlotMove,
    required TResult Function(FaCreature creature, int slotId)
        removeCreatureFromSlot,
  }) {
    return setCreatureToSlotFromInventory(creature, slotId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult? Function(FaCreature? creature)? selectCreature,
    TResult? Function(CreatureSort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult? Function(FaLoadout loadout)? refetchLoadout,
    TResult? Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult? Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult? Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
  }) {
    return setCreatureToSlotFromInventory?.call(creature, slotId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult Function(FaCreature? creature)? selectCreature,
    TResult Function(CreatureSort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult Function(FaLoadout loadout)? refetchLoadout,
    TResult Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (setCreatureToSlotFromInventory != null) {
      return setCreatureToSlotFromInventory(creature, slotId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchCollection value) refetchCollection,
    required TResult Function(_RefetchLoadout value) refetchLoadout,
    required TResult Function(_SetCreatureToSlotFromInventory value)
        setCreatureToSlotFromInventory,
    required TResult Function(_SetCreatureToSlotMove value)
        setCreatureToSlotMove,
    required TResult Function(_RemoveCreatureFromSlot value)
        removeCreatureFromSlot,
  }) {
    return setCreatureToSlotFromInventory(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchCollection value)? refetchCollection,
    TResult? Function(_RefetchLoadout value)? refetchLoadout,
    TResult? Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult? Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult? Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
  }) {
    return setCreatureToSlotFromInventory?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchCollection value)? refetchCollection,
    TResult Function(_RefetchLoadout value)? refetchLoadout,
    TResult Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (setCreatureToSlotFromInventory != null) {
      return setCreatureToSlotFromInventory(this);
    }
    return orElse();
  }
}

abstract class _SetCreatureToSlotFromInventory implements LoadoutEvent {
  const factory _SetCreatureToSlotFromInventory(
          final FaCreature creature, final int slotId) =
      _$SetCreatureToSlotFromInventoryImpl;

  FaCreature get creature;
  int get slotId;

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetCreatureToSlotFromInventoryImplCopyWith<
          _$SetCreatureToSlotFromInventoryImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SetCreatureToSlotMoveImplCopyWith<$Res> {
  factory _$$SetCreatureToSlotMoveImplCopyWith(
          _$SetCreatureToSlotMoveImpl value,
          $Res Function(_$SetCreatureToSlotMoveImpl) then) =
      __$$SetCreatureToSlotMoveImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaCreature creature, int slotId, int fromSlotIndex});

  $FaCreatureCopyWith<$Res> get creature;
}

/// @nodoc
class __$$SetCreatureToSlotMoveImplCopyWithImpl<$Res>
    extends _$LoadoutEventCopyWithImpl<$Res, _$SetCreatureToSlotMoveImpl>
    implements _$$SetCreatureToSlotMoveImplCopyWith<$Res> {
  __$$SetCreatureToSlotMoveImplCopyWithImpl(_$SetCreatureToSlotMoveImpl _value,
      $Res Function(_$SetCreatureToSlotMoveImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? creature = null,
    Object? slotId = null,
    Object? fromSlotIndex = null,
  }) {
    return _then(_$SetCreatureToSlotMoveImpl(
      null == creature
          ? _value.creature
          : creature // ignore: cast_nullable_to_non_nullable
              as FaCreature,
      null == slotId
          ? _value.slotId
          : slotId // ignore: cast_nullable_to_non_nullable
              as int,
      null == fromSlotIndex
          ? _value.fromSlotIndex
          : fromSlotIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaCreatureCopyWith<$Res> get creature {
    return $FaCreatureCopyWith<$Res>(_value.creature, (value) {
      return _then(_value.copyWith(creature: value));
    });
  }
}

/// @nodoc

class _$SetCreatureToSlotMoveImpl implements _SetCreatureToSlotMove {
  const _$SetCreatureToSlotMoveImpl(
      this.creature, this.slotId, this.fromSlotIndex);

  @override
  final FaCreature creature;
  @override
  final int slotId;
  @override
  final int fromSlotIndex;

  @override
  String toString() {
    return 'LoadoutEvent.setCreatureToSlotMove(creature: $creature, slotId: $slotId, fromSlotIndex: $fromSlotIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetCreatureToSlotMoveImpl &&
            (identical(other.creature, creature) ||
                other.creature == creature) &&
            (identical(other.slotId, slotId) || other.slotId == slotId) &&
            (identical(other.fromSlotIndex, fromSlotIndex) ||
                other.fromSlotIndex == fromSlotIndex));
  }

  @override
  int get hashCode => Object.hash(runtimeType, creature, slotId, fromSlotIndex);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetCreatureToSlotMoveImplCopyWith<_$SetCreatureToSlotMoveImpl>
      get copyWith => __$$SetCreatureToSlotMoveImplCopyWithImpl<
          _$SetCreatureToSlotMoveImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)
        init,
    required TResult Function(FaCreature? creature) selectCreature,
    required TResult Function(CreatureSort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaCreature> rawCreatures) refetchCollection,
    required TResult Function(FaLoadout loadout) refetchLoadout,
    required TResult Function(FaCreature creature, int slotId)
        setCreatureToSlotFromInventory,
    required TResult Function(
            FaCreature creature, int slotId, int fromSlotIndex)
        setCreatureToSlotMove,
    required TResult Function(FaCreature creature, int slotId)
        removeCreatureFromSlot,
  }) {
    return setCreatureToSlotMove(creature, slotId, fromSlotIndex);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult? Function(FaCreature? creature)? selectCreature,
    TResult? Function(CreatureSort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult? Function(FaLoadout loadout)? refetchLoadout,
    TResult? Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult? Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult? Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
  }) {
    return setCreatureToSlotMove?.call(creature, slotId, fromSlotIndex);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult Function(FaCreature? creature)? selectCreature,
    TResult Function(CreatureSort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult Function(FaLoadout loadout)? refetchLoadout,
    TResult Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (setCreatureToSlotMove != null) {
      return setCreatureToSlotMove(creature, slotId, fromSlotIndex);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchCollection value) refetchCollection,
    required TResult Function(_RefetchLoadout value) refetchLoadout,
    required TResult Function(_SetCreatureToSlotFromInventory value)
        setCreatureToSlotFromInventory,
    required TResult Function(_SetCreatureToSlotMove value)
        setCreatureToSlotMove,
    required TResult Function(_RemoveCreatureFromSlot value)
        removeCreatureFromSlot,
  }) {
    return setCreatureToSlotMove(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchCollection value)? refetchCollection,
    TResult? Function(_RefetchLoadout value)? refetchLoadout,
    TResult? Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult? Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult? Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
  }) {
    return setCreatureToSlotMove?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchCollection value)? refetchCollection,
    TResult Function(_RefetchLoadout value)? refetchLoadout,
    TResult Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (setCreatureToSlotMove != null) {
      return setCreatureToSlotMove(this);
    }
    return orElse();
  }
}

abstract class _SetCreatureToSlotMove implements LoadoutEvent {
  const factory _SetCreatureToSlotMove(final FaCreature creature,
      final int slotId, final int fromSlotIndex) = _$SetCreatureToSlotMoveImpl;

  FaCreature get creature;
  int get slotId;
  int get fromSlotIndex;

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetCreatureToSlotMoveImplCopyWith<_$SetCreatureToSlotMoveImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RemoveCreatureFromSlotImplCopyWith<$Res> {
  factory _$$RemoveCreatureFromSlotImplCopyWith(
          _$RemoveCreatureFromSlotImpl value,
          $Res Function(_$RemoveCreatureFromSlotImpl) then) =
      __$$RemoveCreatureFromSlotImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaCreature creature, int slotId});

  $FaCreatureCopyWith<$Res> get creature;
}

/// @nodoc
class __$$RemoveCreatureFromSlotImplCopyWithImpl<$Res>
    extends _$LoadoutEventCopyWithImpl<$Res, _$RemoveCreatureFromSlotImpl>
    implements _$$RemoveCreatureFromSlotImplCopyWith<$Res> {
  __$$RemoveCreatureFromSlotImplCopyWithImpl(
      _$RemoveCreatureFromSlotImpl _value,
      $Res Function(_$RemoveCreatureFromSlotImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? creature = null,
    Object? slotId = null,
  }) {
    return _then(_$RemoveCreatureFromSlotImpl(
      null == creature
          ? _value.creature
          : creature // ignore: cast_nullable_to_non_nullable
              as FaCreature,
      null == slotId
          ? _value.slotId
          : slotId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaCreatureCopyWith<$Res> get creature {
    return $FaCreatureCopyWith<$Res>(_value.creature, (value) {
      return _then(_value.copyWith(creature: value));
    });
  }
}

/// @nodoc

class _$RemoveCreatureFromSlotImpl implements _RemoveCreatureFromSlot {
  const _$RemoveCreatureFromSlotImpl(this.creature, this.slotId);

  @override
  final FaCreature creature;
  @override
  final int slotId;

  @override
  String toString() {
    return 'LoadoutEvent.removeCreatureFromSlot(creature: $creature, slotId: $slotId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RemoveCreatureFromSlotImpl &&
            (identical(other.creature, creature) ||
                other.creature == creature) &&
            (identical(other.slotId, slotId) || other.slotId == slotId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, creature, slotId);

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RemoveCreatureFromSlotImplCopyWith<_$RemoveCreatureFromSlotImpl>
      get copyWith => __$$RemoveCreatureFromSlotImplCopyWithImpl<
          _$RemoveCreatureFromSlotImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)
        init,
    required TResult Function(FaCreature? creature) selectCreature,
    required TResult Function(CreatureSort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaCreature> rawCreatures) refetchCollection,
    required TResult Function(FaLoadout loadout) refetchLoadout,
    required TResult Function(FaCreature creature, int slotId)
        setCreatureToSlotFromInventory,
    required TResult Function(
            FaCreature creature, int slotId, int fromSlotIndex)
        setCreatureToSlotMove,
    required TResult Function(FaCreature creature, int slotId)
        removeCreatureFromSlot,
  }) {
    return removeCreatureFromSlot(creature, slotId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult? Function(FaCreature? creature)? selectCreature,
    TResult? Function(CreatureSort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult? Function(FaLoadout loadout)? refetchLoadout,
    TResult? Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult? Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult? Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
  }) {
    return removeCreatureFromSlot?.call(creature, slotId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String userId, List<FaCreature> rawCreatures, FaLoadout loadout)?
        init,
    TResult Function(FaCreature? creature)? selectCreature,
    TResult Function(CreatureSort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaCreature> rawCreatures)? refetchCollection,
    TResult Function(FaLoadout loadout)? refetchLoadout,
    TResult Function(FaCreature creature, int slotId)?
        setCreatureToSlotFromInventory,
    TResult Function(FaCreature creature, int slotId, int fromSlotIndex)?
        setCreatureToSlotMove,
    TResult Function(FaCreature creature, int slotId)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (removeCreatureFromSlot != null) {
      return removeCreatureFromSlot(creature, slotId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchCollection value) refetchCollection,
    required TResult Function(_RefetchLoadout value) refetchLoadout,
    required TResult Function(_SetCreatureToSlotFromInventory value)
        setCreatureToSlotFromInventory,
    required TResult Function(_SetCreatureToSlotMove value)
        setCreatureToSlotMove,
    required TResult Function(_RemoveCreatureFromSlot value)
        removeCreatureFromSlot,
  }) {
    return removeCreatureFromSlot(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchCollection value)? refetchCollection,
    TResult? Function(_RefetchLoadout value)? refetchLoadout,
    TResult? Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult? Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult? Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
  }) {
    return removeCreatureFromSlot?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchCollection value)? refetchCollection,
    TResult Function(_RefetchLoadout value)? refetchLoadout,
    TResult Function(_SetCreatureToSlotFromInventory value)?
        setCreatureToSlotFromInventory,
    TResult Function(_SetCreatureToSlotMove value)? setCreatureToSlotMove,
    TResult Function(_RemoveCreatureFromSlot value)? removeCreatureFromSlot,
    required TResult orElse(),
  }) {
    if (removeCreatureFromSlot != null) {
      return removeCreatureFromSlot(this);
    }
    return orElse();
  }
}

abstract class _RemoveCreatureFromSlot implements LoadoutEvent {
  const factory _RemoveCreatureFromSlot(
          final FaCreature creature, final int slotId) =
      _$RemoveCreatureFromSlotImpl;

  FaCreature get creature;
  int get slotId;

  /// Create a copy of LoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RemoveCreatureFromSlotImplCopyWith<_$RemoveCreatureFromSlotImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$LoadoutState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isError => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  FaGameConfig? get gameConfig => throw _privateConstructorUsedError;
  List<FaCreature> get creatures => throw _privateConstructorUsedError;
  List<FaCreature> get rawCreatures => throw _privateConstructorUsedError;
  FaCreature? get selectedCreature => throw _privateConstructorUsedError;
  FaLoadout? get loadout => throw _privateConstructorUsedError;
  CreatureSort get selectedSortType => throw _privateConstructorUsedError;
  String get filterText => throw _privateConstructorUsedError;
  Map<String, EffectiveStats> get computedStats =>
      throw _privateConstructorUsedError;
  double get combatPower => throw _privateConstructorUsedError;

  /// Create a copy of LoadoutState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoadoutStateCopyWith<LoadoutState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoadoutStateCopyWith<$Res> {
  factory $LoadoutStateCopyWith(
          LoadoutState value, $Res Function(LoadoutState) then) =
      _$LoadoutStateCopyWithImpl<$Res, LoadoutState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isError,
      String userId,
      FaGameConfig? gameConfig,
      List<FaCreature> creatures,
      List<FaCreature> rawCreatures,
      FaCreature? selectedCreature,
      FaLoadout? loadout,
      CreatureSort selectedSortType,
      String filterText,
      Map<String, EffectiveStats> computedStats,
      double combatPower});

  $FaGameConfigCopyWith<$Res>? get gameConfig;
  $FaCreatureCopyWith<$Res>? get selectedCreature;
  $FaLoadoutCopyWith<$Res>? get loadout;
}

/// @nodoc
class _$LoadoutStateCopyWithImpl<$Res, $Val extends LoadoutState>
    implements $LoadoutStateCopyWith<$Res> {
  _$LoadoutStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoadoutState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? userId = null,
    Object? gameConfig = freezed,
    Object? creatures = null,
    Object? rawCreatures = null,
    Object? selectedCreature = freezed,
    Object? loadout = freezed,
    Object? selectedSortType = null,
    Object? filterText = null,
    Object? computedStats = null,
    Object? combatPower = null,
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
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      gameConfig: freezed == gameConfig
          ? _value.gameConfig
          : gameConfig // ignore: cast_nullable_to_non_nullable
              as FaGameConfig?,
      creatures: null == creatures
          ? _value.creatures
          : creatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      rawCreatures: null == rawCreatures
          ? _value.rawCreatures
          : rawCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      selectedCreature: freezed == selectedCreature
          ? _value.selectedCreature
          : selectedCreature // ignore: cast_nullable_to_non_nullable
              as FaCreature?,
      loadout: freezed == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout?,
      selectedSortType: null == selectedSortType
          ? _value.selectedSortType
          : selectedSortType // ignore: cast_nullable_to_non_nullable
              as CreatureSort,
      filterText: null == filterText
          ? _value.filterText
          : filterText // ignore: cast_nullable_to_non_nullable
              as String,
      computedStats: null == computedStats
          ? _value.computedStats
          : computedStats // ignore: cast_nullable_to_non_nullable
              as Map<String, EffectiveStats>,
      combatPower: null == combatPower
          ? _value.combatPower
          : combatPower // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }

  /// Create a copy of LoadoutState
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

  /// Create a copy of LoadoutState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaCreatureCopyWith<$Res>? get selectedCreature {
    if (_value.selectedCreature == null) {
      return null;
    }

    return $FaCreatureCopyWith<$Res>(_value.selectedCreature!, (value) {
      return _then(_value.copyWith(selectedCreature: value) as $Val);
    });
  }

  /// Create a copy of LoadoutState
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
}

/// @nodoc
abstract class _$$LoadoutStateImplCopyWith<$Res>
    implements $LoadoutStateCopyWith<$Res> {
  factory _$$LoadoutStateImplCopyWith(
          _$LoadoutStateImpl value, $Res Function(_$LoadoutStateImpl) then) =
      __$$LoadoutStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isError,
      String userId,
      FaGameConfig? gameConfig,
      List<FaCreature> creatures,
      List<FaCreature> rawCreatures,
      FaCreature? selectedCreature,
      FaLoadout? loadout,
      CreatureSort selectedSortType,
      String filterText,
      Map<String, EffectiveStats> computedStats,
      double combatPower});

  @override
  $FaGameConfigCopyWith<$Res>? get gameConfig;
  @override
  $FaCreatureCopyWith<$Res>? get selectedCreature;
  @override
  $FaLoadoutCopyWith<$Res>? get loadout;
}

/// @nodoc
class __$$LoadoutStateImplCopyWithImpl<$Res>
    extends _$LoadoutStateCopyWithImpl<$Res, _$LoadoutStateImpl>
    implements _$$LoadoutStateImplCopyWith<$Res> {
  __$$LoadoutStateImplCopyWithImpl(
      _$LoadoutStateImpl _value, $Res Function(_$LoadoutStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoadoutState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? userId = null,
    Object? gameConfig = freezed,
    Object? creatures = null,
    Object? rawCreatures = null,
    Object? selectedCreature = freezed,
    Object? loadout = freezed,
    Object? selectedSortType = null,
    Object? filterText = null,
    Object? computedStats = null,
    Object? combatPower = null,
  }) {
    return _then(_$LoadoutStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: null == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as bool,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      gameConfig: freezed == gameConfig
          ? _value.gameConfig
          : gameConfig // ignore: cast_nullable_to_non_nullable
              as FaGameConfig?,
      creatures: null == creatures
          ? _value._creatures
          : creatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      rawCreatures: null == rawCreatures
          ? _value._rawCreatures
          : rawCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      selectedCreature: freezed == selectedCreature
          ? _value.selectedCreature
          : selectedCreature // ignore: cast_nullable_to_non_nullable
              as FaCreature?,
      loadout: freezed == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout?,
      selectedSortType: null == selectedSortType
          ? _value.selectedSortType
          : selectedSortType // ignore: cast_nullable_to_non_nullable
              as CreatureSort,
      filterText: null == filterText
          ? _value.filterText
          : filterText // ignore: cast_nullable_to_non_nullable
              as String,
      computedStats: null == computedStats
          ? _value._computedStats
          : computedStats // ignore: cast_nullable_to_non_nullable
              as Map<String, EffectiveStats>,
      combatPower: null == combatPower
          ? _value.combatPower
          : combatPower // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$LoadoutStateImpl implements _LoadoutState {
  const _$LoadoutStateImpl(
      {this.isLoading = false,
      this.isError = false,
      this.userId = '',
      this.gameConfig = null,
      final List<FaCreature> creatures = const <FaCreature>[],
      final List<FaCreature> rawCreatures = const <FaCreature>[],
      this.selectedCreature = null,
      this.loadout = null,
      this.selectedSortType = CreatureSort.typeDsc,
      this.filterText = '',
      final Map<String, EffectiveStats> computedStats = const {},
      this.combatPower = 0})
      : _creatures = creatures,
        _rawCreatures = rawCreatures,
        _computedStats = computedStats;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isError;
  @override
  @JsonKey()
  final String userId;
  @override
  @JsonKey()
  final FaGameConfig? gameConfig;
  final List<FaCreature> _creatures;
  @override
  @JsonKey()
  List<FaCreature> get creatures {
    if (_creatures is EqualUnmodifiableListView) return _creatures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_creatures);
  }

  final List<FaCreature> _rawCreatures;
  @override
  @JsonKey()
  List<FaCreature> get rawCreatures {
    if (_rawCreatures is EqualUnmodifiableListView) return _rawCreatures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rawCreatures);
  }

  @override
  @JsonKey()
  final FaCreature? selectedCreature;
  @override
  @JsonKey()
  final FaLoadout? loadout;
  @override
  @JsonKey()
  final CreatureSort selectedSortType;
  @override
  @JsonKey()
  final String filterText;
  final Map<String, EffectiveStats> _computedStats;
  @override
  @JsonKey()
  Map<String, EffectiveStats> get computedStats {
    if (_computedStats is EqualUnmodifiableMapView) return _computedStats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_computedStats);
  }

  @override
  @JsonKey()
  final double combatPower;

  @override
  String toString() {
    return 'LoadoutState(isLoading: $isLoading, isError: $isError, userId: $userId, gameConfig: $gameConfig, creatures: $creatures, rawCreatures: $rawCreatures, selectedCreature: $selectedCreature, loadout: $loadout, selectedSortType: $selectedSortType, filterText: $filterText, computedStats: $computedStats, combatPower: $combatPower)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadoutStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.gameConfig, gameConfig) ||
                other.gameConfig == gameConfig) &&
            const DeepCollectionEquality()
                .equals(other._creatures, _creatures) &&
            const DeepCollectionEquality()
                .equals(other._rawCreatures, _rawCreatures) &&
            (identical(other.selectedCreature, selectedCreature) ||
                other.selectedCreature == selectedCreature) &&
            (identical(other.loadout, loadout) || other.loadout == loadout) &&
            (identical(other.selectedSortType, selectedSortType) ||
                other.selectedSortType == selectedSortType) &&
            (identical(other.filterText, filterText) ||
                other.filterText == filterText) &&
            const DeepCollectionEquality()
                .equals(other._computedStats, _computedStats) &&
            (identical(other.combatPower, combatPower) ||
                other.combatPower == combatPower));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isError,
      userId,
      gameConfig,
      const DeepCollectionEquality().hash(_creatures),
      const DeepCollectionEquality().hash(_rawCreatures),
      selectedCreature,
      loadout,
      selectedSortType,
      filterText,
      const DeepCollectionEquality().hash(_computedStats),
      combatPower);

  /// Create a copy of LoadoutState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadoutStateImplCopyWith<_$LoadoutStateImpl> get copyWith =>
      __$$LoadoutStateImplCopyWithImpl<_$LoadoutStateImpl>(this, _$identity);
}

abstract class _LoadoutState implements LoadoutState {
  const factory _LoadoutState(
      {final bool isLoading,
      final bool isError,
      final String userId,
      final FaGameConfig? gameConfig,
      final List<FaCreature> creatures,
      final List<FaCreature> rawCreatures,
      final FaCreature? selectedCreature,
      final FaLoadout? loadout,
      final CreatureSort selectedSortType,
      final String filterText,
      final Map<String, EffectiveStats> computedStats,
      final double combatPower}) = _$LoadoutStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isError;
  @override
  String get userId;
  @override
  FaGameConfig? get gameConfig;
  @override
  List<FaCreature> get creatures;
  @override
  List<FaCreature> get rawCreatures;
  @override
  FaCreature? get selectedCreature;
  @override
  FaLoadout? get loadout;
  @override
  CreatureSort get selectedSortType;
  @override
  String get filterText;
  @override
  Map<String, EffectiveStats> get computedStats;
  @override
  double get combatPower;

  /// Create a copy of LoadoutState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadoutStateImplCopyWith<_$LoadoutStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
