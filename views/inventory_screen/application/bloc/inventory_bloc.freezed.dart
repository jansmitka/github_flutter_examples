// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$InventoryEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaItem> rawItems) init,
    required TResult Function(FaItem? item) selectItem,
    required TResult Function(InventorySort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaItem> rawItems) refetchInventory,
    required TResult Function(FaItem egg, int userLimit, FaItem? incubator)
        hatchEgg,
    required TResult Function(FaItem blueprint) learnBlueprint,
    required TResult Function(
            BuildContext context, FaItem mission, int userLimit)
        discoverMission,
    required TResult Function(
            FaItem potion, FaLoadout loadout, FaCreature creature)
        addPotionToCreature,
    required TResult Function(
            FaItem equipment, FaLoadout loadout, FaCreature creature)
        addEquipmentToCreature,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaItem> rawItems)? init,
    TResult? Function(FaItem? item)? selectItem,
    TResult? Function(InventorySort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaItem> rawItems)? refetchInventory,
    TResult? Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult? Function(FaItem blueprint)? learnBlueprint,
    TResult? Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult? Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult? Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaItem> rawItems)? init,
    TResult Function(FaItem? item)? selectItem,
    TResult Function(InventorySort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaItem> rawItems)? refetchInventory,
    TResult Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult Function(FaItem blueprint)? learnBlueprint,
    TResult Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchInventory value) refetchInventory,
    required TResult Function(_HatchEgg value) hatchEgg,
    required TResult Function(_LearnBlueprint value) learnBlueprint,
    required TResult Function(_DiscoverMission value) discoverMission,
    required TResult Function(_AddPotionToCreature value) addPotionToCreature,
    required TResult Function(_AddEquipmentToCreature value)
        addEquipmentToCreature,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchInventory value)? refetchInventory,
    TResult? Function(_HatchEgg value)? hatchEgg,
    TResult? Function(_LearnBlueprint value)? learnBlueprint,
    TResult? Function(_DiscoverMission value)? discoverMission,
    TResult? Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult? Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchInventory value)? refetchInventory,
    TResult Function(_HatchEgg value)? hatchEgg,
    TResult Function(_LearnBlueprint value)? learnBlueprint,
    TResult Function(_DiscoverMission value)? discoverMission,
    TResult Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryEventCopyWith<$Res> {
  factory $InventoryEventCopyWith(
          InventoryEvent value, $Res Function(InventoryEvent) then) =
      _$InventoryEventCopyWithImpl<$Res, InventoryEvent>;
}

/// @nodoc
class _$InventoryEventCopyWithImpl<$Res, $Val extends InventoryEvent>
    implements $InventoryEventCopyWith<$Res> {
  _$InventoryEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitImplCopyWith<$Res> {
  factory _$$InitImplCopyWith(
          _$InitImpl value, $Res Function(_$InitImpl) then) =
      __$$InitImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String userId, List<FaItem> rawItems});
}

/// @nodoc
class __$$InitImplCopyWithImpl<$Res>
    extends _$InventoryEventCopyWithImpl<$Res, _$InitImpl>
    implements _$$InitImplCopyWith<$Res> {
  __$$InitImplCopyWithImpl(_$InitImpl _value, $Res Function(_$InitImpl) _then)
      : super(_value, _then);

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? rawItems = null,
  }) {
    return _then(_$InitImpl(
      null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      null == rawItems
          ? _value._rawItems
          : rawItems // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
    ));
  }
}

/// @nodoc

class _$InitImpl implements _Init {
  const _$InitImpl(this.userId, final List<FaItem> rawItems)
      : _rawItems = rawItems;

  @override
  final String userId;
  final List<FaItem> _rawItems;
  @override
  List<FaItem> get rawItems {
    if (_rawItems is EqualUnmodifiableListView) return _rawItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rawItems);
  }

  @override
  String toString() {
    return 'InventoryEvent.init(userId: $userId, rawItems: $rawItems)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            const DeepCollectionEquality().equals(other._rawItems, _rawItems));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, userId, const DeepCollectionEquality().hash(_rawItems));

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
      __$$InitImplCopyWithImpl<_$InitImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaItem> rawItems) init,
    required TResult Function(FaItem? item) selectItem,
    required TResult Function(InventorySort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaItem> rawItems) refetchInventory,
    required TResult Function(FaItem egg, int userLimit, FaItem? incubator)
        hatchEgg,
    required TResult Function(FaItem blueprint) learnBlueprint,
    required TResult Function(
            BuildContext context, FaItem mission, int userLimit)
        discoverMission,
    required TResult Function(
            FaItem potion, FaLoadout loadout, FaCreature creature)
        addPotionToCreature,
    required TResult Function(
            FaItem equipment, FaLoadout loadout, FaCreature creature)
        addEquipmentToCreature,
  }) {
    return init(userId, rawItems);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaItem> rawItems)? init,
    TResult? Function(FaItem? item)? selectItem,
    TResult? Function(InventorySort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaItem> rawItems)? refetchInventory,
    TResult? Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult? Function(FaItem blueprint)? learnBlueprint,
    TResult? Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult? Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult? Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
  }) {
    return init?.call(userId, rawItems);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaItem> rawItems)? init,
    TResult Function(FaItem? item)? selectItem,
    TResult Function(InventorySort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaItem> rawItems)? refetchInventory,
    TResult Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult Function(FaItem blueprint)? learnBlueprint,
    TResult Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(userId, rawItems);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchInventory value) refetchInventory,
    required TResult Function(_HatchEgg value) hatchEgg,
    required TResult Function(_LearnBlueprint value) learnBlueprint,
    required TResult Function(_DiscoverMission value) discoverMission,
    required TResult Function(_AddPotionToCreature value) addPotionToCreature,
    required TResult Function(_AddEquipmentToCreature value)
        addEquipmentToCreature,
  }) {
    return init(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchInventory value)? refetchInventory,
    TResult? Function(_HatchEgg value)? hatchEgg,
    TResult? Function(_LearnBlueprint value)? learnBlueprint,
    TResult? Function(_DiscoverMission value)? discoverMission,
    TResult? Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult? Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
  }) {
    return init?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchInventory value)? refetchInventory,
    TResult Function(_HatchEgg value)? hatchEgg,
    TResult Function(_LearnBlueprint value)? learnBlueprint,
    TResult Function(_DiscoverMission value)? discoverMission,
    TResult Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(this);
    }
    return orElse();
  }
}

abstract class _Init implements InventoryEvent {
  const factory _Init(final String userId, final List<FaItem> rawItems) =
      _$InitImpl;

  String get userId;
  List<FaItem> get rawItems;

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectItemImplCopyWith<$Res> {
  factory _$$SelectItemImplCopyWith(
          _$SelectItemImpl value, $Res Function(_$SelectItemImpl) then) =
      __$$SelectItemImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaItem? item});

  $FaItemCopyWith<$Res>? get item;
}

/// @nodoc
class __$$SelectItemImplCopyWithImpl<$Res>
    extends _$InventoryEventCopyWithImpl<$Res, _$SelectItemImpl>
    implements _$$SelectItemImplCopyWith<$Res> {
  __$$SelectItemImplCopyWithImpl(
      _$SelectItemImpl _value, $Res Function(_$SelectItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? item = freezed,
  }) {
    return _then(_$SelectItemImpl(
      freezed == item
          ? _value.item
          : item // ignore: cast_nullable_to_non_nullable
              as FaItem?,
    ));
  }

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaItemCopyWith<$Res>? get item {
    if (_value.item == null) {
      return null;
    }

    return $FaItemCopyWith<$Res>(_value.item!, (value) {
      return _then(_value.copyWith(item: value));
    });
  }
}

/// @nodoc

class _$SelectItemImpl implements _SelectItem {
  const _$SelectItemImpl(this.item);

  @override
  final FaItem? item;

  @override
  String toString() {
    return 'InventoryEvent.selectItem(item: $item)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectItemImpl &&
            (identical(other.item, item) || other.item == item));
  }

  @override
  int get hashCode => Object.hash(runtimeType, item);

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectItemImplCopyWith<_$SelectItemImpl> get copyWith =>
      __$$SelectItemImplCopyWithImpl<_$SelectItemImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaItem> rawItems) init,
    required TResult Function(FaItem? item) selectItem,
    required TResult Function(InventorySort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaItem> rawItems) refetchInventory,
    required TResult Function(FaItem egg, int userLimit, FaItem? incubator)
        hatchEgg,
    required TResult Function(FaItem blueprint) learnBlueprint,
    required TResult Function(
            BuildContext context, FaItem mission, int userLimit)
        discoverMission,
    required TResult Function(
            FaItem potion, FaLoadout loadout, FaCreature creature)
        addPotionToCreature,
    required TResult Function(
            FaItem equipment, FaLoadout loadout, FaCreature creature)
        addEquipmentToCreature,
  }) {
    return selectItem(item);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaItem> rawItems)? init,
    TResult? Function(FaItem? item)? selectItem,
    TResult? Function(InventorySort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaItem> rawItems)? refetchInventory,
    TResult? Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult? Function(FaItem blueprint)? learnBlueprint,
    TResult? Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult? Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult? Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
  }) {
    return selectItem?.call(item);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaItem> rawItems)? init,
    TResult Function(FaItem? item)? selectItem,
    TResult Function(InventorySort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaItem> rawItems)? refetchInventory,
    TResult Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult Function(FaItem blueprint)? learnBlueprint,
    TResult Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (selectItem != null) {
      return selectItem(item);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchInventory value) refetchInventory,
    required TResult Function(_HatchEgg value) hatchEgg,
    required TResult Function(_LearnBlueprint value) learnBlueprint,
    required TResult Function(_DiscoverMission value) discoverMission,
    required TResult Function(_AddPotionToCreature value) addPotionToCreature,
    required TResult Function(_AddEquipmentToCreature value)
        addEquipmentToCreature,
  }) {
    return selectItem(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchInventory value)? refetchInventory,
    TResult? Function(_HatchEgg value)? hatchEgg,
    TResult? Function(_LearnBlueprint value)? learnBlueprint,
    TResult? Function(_DiscoverMission value)? discoverMission,
    TResult? Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult? Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
  }) {
    return selectItem?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchInventory value)? refetchInventory,
    TResult Function(_HatchEgg value)? hatchEgg,
    TResult Function(_LearnBlueprint value)? learnBlueprint,
    TResult Function(_DiscoverMission value)? discoverMission,
    TResult Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (selectItem != null) {
      return selectItem(this);
    }
    return orElse();
  }
}

abstract class _SelectItem implements InventoryEvent {
  const factory _SelectItem(final FaItem? item) = _$SelectItemImpl;

  FaItem? get item;

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectItemImplCopyWith<_$SelectItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ChangeSortTypeImplCopyWith<$Res> {
  factory _$$ChangeSortTypeImplCopyWith(_$ChangeSortTypeImpl value,
          $Res Function(_$ChangeSortTypeImpl) then) =
      __$$ChangeSortTypeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({InventorySort sortType});
}

/// @nodoc
class __$$ChangeSortTypeImplCopyWithImpl<$Res>
    extends _$InventoryEventCopyWithImpl<$Res, _$ChangeSortTypeImpl>
    implements _$$ChangeSortTypeImplCopyWith<$Res> {
  __$$ChangeSortTypeImplCopyWithImpl(
      _$ChangeSortTypeImpl _value, $Res Function(_$ChangeSortTypeImpl) _then)
      : super(_value, _then);

  /// Create a copy of InventoryEvent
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
              as InventorySort,
    ));
  }
}

/// @nodoc

class _$ChangeSortTypeImpl implements _ChangeSortType {
  const _$ChangeSortTypeImpl(this.sortType);

  @override
  final InventorySort sortType;

  @override
  String toString() {
    return 'InventoryEvent.changeSortType(sortType: $sortType)';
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

  /// Create a copy of InventoryEvent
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
    required TResult Function(String userId, List<FaItem> rawItems) init,
    required TResult Function(FaItem? item) selectItem,
    required TResult Function(InventorySort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaItem> rawItems) refetchInventory,
    required TResult Function(FaItem egg, int userLimit, FaItem? incubator)
        hatchEgg,
    required TResult Function(FaItem blueprint) learnBlueprint,
    required TResult Function(
            BuildContext context, FaItem mission, int userLimit)
        discoverMission,
    required TResult Function(
            FaItem potion, FaLoadout loadout, FaCreature creature)
        addPotionToCreature,
    required TResult Function(
            FaItem equipment, FaLoadout loadout, FaCreature creature)
        addEquipmentToCreature,
  }) {
    return changeSortType(sortType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaItem> rawItems)? init,
    TResult? Function(FaItem? item)? selectItem,
    TResult? Function(InventorySort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaItem> rawItems)? refetchInventory,
    TResult? Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult? Function(FaItem blueprint)? learnBlueprint,
    TResult? Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult? Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult? Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
  }) {
    return changeSortType?.call(sortType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaItem> rawItems)? init,
    TResult Function(FaItem? item)? selectItem,
    TResult Function(InventorySort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaItem> rawItems)? refetchInventory,
    TResult Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult Function(FaItem blueprint)? learnBlueprint,
    TResult Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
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
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchInventory value) refetchInventory,
    required TResult Function(_HatchEgg value) hatchEgg,
    required TResult Function(_LearnBlueprint value) learnBlueprint,
    required TResult Function(_DiscoverMission value) discoverMission,
    required TResult Function(_AddPotionToCreature value) addPotionToCreature,
    required TResult Function(_AddEquipmentToCreature value)
        addEquipmentToCreature,
  }) {
    return changeSortType(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchInventory value)? refetchInventory,
    TResult? Function(_HatchEgg value)? hatchEgg,
    TResult? Function(_LearnBlueprint value)? learnBlueprint,
    TResult? Function(_DiscoverMission value)? discoverMission,
    TResult? Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult? Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
  }) {
    return changeSortType?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchInventory value)? refetchInventory,
    TResult Function(_HatchEgg value)? hatchEgg,
    TResult Function(_LearnBlueprint value)? learnBlueprint,
    TResult Function(_DiscoverMission value)? discoverMission,
    TResult Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (changeSortType != null) {
      return changeSortType(this);
    }
    return orElse();
  }
}

abstract class _ChangeSortType implements InventoryEvent {
  const factory _ChangeSortType(final InventorySort sortType) =
      _$ChangeSortTypeImpl;

  InventorySort get sortType;

  /// Create a copy of InventoryEvent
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
    extends _$InventoryEventCopyWithImpl<$Res, _$FilterByTextImpl>
    implements _$$FilterByTextImplCopyWith<$Res> {
  __$$FilterByTextImplCopyWithImpl(
      _$FilterByTextImpl _value, $Res Function(_$FilterByTextImpl) _then)
      : super(_value, _then);

  /// Create a copy of InventoryEvent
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
    return 'InventoryEvent.filterByText(text: $text)';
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

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FilterByTextImplCopyWith<_$FilterByTextImpl> get copyWith =>
      __$$FilterByTextImplCopyWithImpl<_$FilterByTextImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaItem> rawItems) init,
    required TResult Function(FaItem? item) selectItem,
    required TResult Function(InventorySort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaItem> rawItems) refetchInventory,
    required TResult Function(FaItem egg, int userLimit, FaItem? incubator)
        hatchEgg,
    required TResult Function(FaItem blueprint) learnBlueprint,
    required TResult Function(
            BuildContext context, FaItem mission, int userLimit)
        discoverMission,
    required TResult Function(
            FaItem potion, FaLoadout loadout, FaCreature creature)
        addPotionToCreature,
    required TResult Function(
            FaItem equipment, FaLoadout loadout, FaCreature creature)
        addEquipmentToCreature,
  }) {
    return filterByText(text);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaItem> rawItems)? init,
    TResult? Function(FaItem? item)? selectItem,
    TResult? Function(InventorySort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaItem> rawItems)? refetchInventory,
    TResult? Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult? Function(FaItem blueprint)? learnBlueprint,
    TResult? Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult? Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult? Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
  }) {
    return filterByText?.call(text);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaItem> rawItems)? init,
    TResult Function(FaItem? item)? selectItem,
    TResult Function(InventorySort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaItem> rawItems)? refetchInventory,
    TResult Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult Function(FaItem blueprint)? learnBlueprint,
    TResult Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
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
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchInventory value) refetchInventory,
    required TResult Function(_HatchEgg value) hatchEgg,
    required TResult Function(_LearnBlueprint value) learnBlueprint,
    required TResult Function(_DiscoverMission value) discoverMission,
    required TResult Function(_AddPotionToCreature value) addPotionToCreature,
    required TResult Function(_AddEquipmentToCreature value)
        addEquipmentToCreature,
  }) {
    return filterByText(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchInventory value)? refetchInventory,
    TResult? Function(_HatchEgg value)? hatchEgg,
    TResult? Function(_LearnBlueprint value)? learnBlueprint,
    TResult? Function(_DiscoverMission value)? discoverMission,
    TResult? Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult? Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
  }) {
    return filterByText?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchInventory value)? refetchInventory,
    TResult Function(_HatchEgg value)? hatchEgg,
    TResult Function(_LearnBlueprint value)? learnBlueprint,
    TResult Function(_DiscoverMission value)? discoverMission,
    TResult Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (filterByText != null) {
      return filterByText(this);
    }
    return orElse();
  }
}

abstract class _FilterByText implements InventoryEvent {
  const factory _FilterByText(final String text) = _$FilterByTextImpl;

  String get text;

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FilterByTextImplCopyWith<_$FilterByTextImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RefetchInventoryImplCopyWith<$Res> {
  factory _$$RefetchInventoryImplCopyWith(_$RefetchInventoryImpl value,
          $Res Function(_$RefetchInventoryImpl) then) =
      __$$RefetchInventoryImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<FaItem> rawItems});
}

/// @nodoc
class __$$RefetchInventoryImplCopyWithImpl<$Res>
    extends _$InventoryEventCopyWithImpl<$Res, _$RefetchInventoryImpl>
    implements _$$RefetchInventoryImplCopyWith<$Res> {
  __$$RefetchInventoryImplCopyWithImpl(_$RefetchInventoryImpl _value,
      $Res Function(_$RefetchInventoryImpl) _then)
      : super(_value, _then);

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rawItems = null,
  }) {
    return _then(_$RefetchInventoryImpl(
      null == rawItems
          ? _value._rawItems
          : rawItems // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
    ));
  }
}

/// @nodoc

class _$RefetchInventoryImpl implements _RefetchInventory {
  const _$RefetchInventoryImpl(final List<FaItem> rawItems)
      : _rawItems = rawItems;

  final List<FaItem> _rawItems;
  @override
  List<FaItem> get rawItems {
    if (_rawItems is EqualUnmodifiableListView) return _rawItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rawItems);
  }

  @override
  String toString() {
    return 'InventoryEvent.refetchInventory(rawItems: $rawItems)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RefetchInventoryImpl &&
            const DeepCollectionEquality().equals(other._rawItems, _rawItems));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_rawItems));

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RefetchInventoryImplCopyWith<_$RefetchInventoryImpl> get copyWith =>
      __$$RefetchInventoryImplCopyWithImpl<_$RefetchInventoryImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaItem> rawItems) init,
    required TResult Function(FaItem? item) selectItem,
    required TResult Function(InventorySort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaItem> rawItems) refetchInventory,
    required TResult Function(FaItem egg, int userLimit, FaItem? incubator)
        hatchEgg,
    required TResult Function(FaItem blueprint) learnBlueprint,
    required TResult Function(
            BuildContext context, FaItem mission, int userLimit)
        discoverMission,
    required TResult Function(
            FaItem potion, FaLoadout loadout, FaCreature creature)
        addPotionToCreature,
    required TResult Function(
            FaItem equipment, FaLoadout loadout, FaCreature creature)
        addEquipmentToCreature,
  }) {
    return refetchInventory(rawItems);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaItem> rawItems)? init,
    TResult? Function(FaItem? item)? selectItem,
    TResult? Function(InventorySort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaItem> rawItems)? refetchInventory,
    TResult? Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult? Function(FaItem blueprint)? learnBlueprint,
    TResult? Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult? Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult? Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
  }) {
    return refetchInventory?.call(rawItems);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaItem> rawItems)? init,
    TResult Function(FaItem? item)? selectItem,
    TResult Function(InventorySort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaItem> rawItems)? refetchInventory,
    TResult Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult Function(FaItem blueprint)? learnBlueprint,
    TResult Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (refetchInventory != null) {
      return refetchInventory(rawItems);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchInventory value) refetchInventory,
    required TResult Function(_HatchEgg value) hatchEgg,
    required TResult Function(_LearnBlueprint value) learnBlueprint,
    required TResult Function(_DiscoverMission value) discoverMission,
    required TResult Function(_AddPotionToCreature value) addPotionToCreature,
    required TResult Function(_AddEquipmentToCreature value)
        addEquipmentToCreature,
  }) {
    return refetchInventory(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchInventory value)? refetchInventory,
    TResult? Function(_HatchEgg value)? hatchEgg,
    TResult? Function(_LearnBlueprint value)? learnBlueprint,
    TResult? Function(_DiscoverMission value)? discoverMission,
    TResult? Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult? Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
  }) {
    return refetchInventory?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchInventory value)? refetchInventory,
    TResult Function(_HatchEgg value)? hatchEgg,
    TResult Function(_LearnBlueprint value)? learnBlueprint,
    TResult Function(_DiscoverMission value)? discoverMission,
    TResult Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (refetchInventory != null) {
      return refetchInventory(this);
    }
    return orElse();
  }
}

abstract class _RefetchInventory implements InventoryEvent {
  const factory _RefetchInventory(final List<FaItem> rawItems) =
      _$RefetchInventoryImpl;

  List<FaItem> get rawItems;

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RefetchInventoryImplCopyWith<_$RefetchInventoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$HatchEggImplCopyWith<$Res> {
  factory _$$HatchEggImplCopyWith(
          _$HatchEggImpl value, $Res Function(_$HatchEggImpl) then) =
      __$$HatchEggImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaItem egg, int userLimit, FaItem? incubator});

  $FaItemCopyWith<$Res> get egg;
  $FaItemCopyWith<$Res>? get incubator;
}

/// @nodoc
class __$$HatchEggImplCopyWithImpl<$Res>
    extends _$InventoryEventCopyWithImpl<$Res, _$HatchEggImpl>
    implements _$$HatchEggImplCopyWith<$Res> {
  __$$HatchEggImplCopyWithImpl(
      _$HatchEggImpl _value, $Res Function(_$HatchEggImpl) _then)
      : super(_value, _then);

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? egg = null,
    Object? userLimit = null,
    Object? incubator = freezed,
  }) {
    return _then(_$HatchEggImpl(
      null == egg
          ? _value.egg
          : egg // ignore: cast_nullable_to_non_nullable
              as FaItem,
      null == userLimit
          ? _value.userLimit
          : userLimit // ignore: cast_nullable_to_non_nullable
              as int,
      freezed == incubator
          ? _value.incubator
          : incubator // ignore: cast_nullable_to_non_nullable
              as FaItem?,
    ));
  }

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaItemCopyWith<$Res> get egg {
    return $FaItemCopyWith<$Res>(_value.egg, (value) {
      return _then(_value.copyWith(egg: value));
    });
  }

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaItemCopyWith<$Res>? get incubator {
    if (_value.incubator == null) {
      return null;
    }

    return $FaItemCopyWith<$Res>(_value.incubator!, (value) {
      return _then(_value.copyWith(incubator: value));
    });
  }
}

/// @nodoc

class _$HatchEggImpl implements _HatchEgg {
  const _$HatchEggImpl(this.egg, this.userLimit, this.incubator);

  @override
  final FaItem egg;
  @override
  final int userLimit;
  @override
  final FaItem? incubator;

  @override
  String toString() {
    return 'InventoryEvent.hatchEgg(egg: $egg, userLimit: $userLimit, incubator: $incubator)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HatchEggImpl &&
            (identical(other.egg, egg) || other.egg == egg) &&
            (identical(other.userLimit, userLimit) ||
                other.userLimit == userLimit) &&
            (identical(other.incubator, incubator) ||
                other.incubator == incubator));
  }

  @override
  int get hashCode => Object.hash(runtimeType, egg, userLimit, incubator);

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HatchEggImplCopyWith<_$HatchEggImpl> get copyWith =>
      __$$HatchEggImplCopyWithImpl<_$HatchEggImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaItem> rawItems) init,
    required TResult Function(FaItem? item) selectItem,
    required TResult Function(InventorySort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaItem> rawItems) refetchInventory,
    required TResult Function(FaItem egg, int userLimit, FaItem? incubator)
        hatchEgg,
    required TResult Function(FaItem blueprint) learnBlueprint,
    required TResult Function(
            BuildContext context, FaItem mission, int userLimit)
        discoverMission,
    required TResult Function(
            FaItem potion, FaLoadout loadout, FaCreature creature)
        addPotionToCreature,
    required TResult Function(
            FaItem equipment, FaLoadout loadout, FaCreature creature)
        addEquipmentToCreature,
  }) {
    return hatchEgg(egg, userLimit, incubator);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaItem> rawItems)? init,
    TResult? Function(FaItem? item)? selectItem,
    TResult? Function(InventorySort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaItem> rawItems)? refetchInventory,
    TResult? Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult? Function(FaItem blueprint)? learnBlueprint,
    TResult? Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult? Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult? Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
  }) {
    return hatchEgg?.call(egg, userLimit, incubator);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaItem> rawItems)? init,
    TResult Function(FaItem? item)? selectItem,
    TResult Function(InventorySort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaItem> rawItems)? refetchInventory,
    TResult Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult Function(FaItem blueprint)? learnBlueprint,
    TResult Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (hatchEgg != null) {
      return hatchEgg(egg, userLimit, incubator);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchInventory value) refetchInventory,
    required TResult Function(_HatchEgg value) hatchEgg,
    required TResult Function(_LearnBlueprint value) learnBlueprint,
    required TResult Function(_DiscoverMission value) discoverMission,
    required TResult Function(_AddPotionToCreature value) addPotionToCreature,
    required TResult Function(_AddEquipmentToCreature value)
        addEquipmentToCreature,
  }) {
    return hatchEgg(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchInventory value)? refetchInventory,
    TResult? Function(_HatchEgg value)? hatchEgg,
    TResult? Function(_LearnBlueprint value)? learnBlueprint,
    TResult? Function(_DiscoverMission value)? discoverMission,
    TResult? Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult? Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
  }) {
    return hatchEgg?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchInventory value)? refetchInventory,
    TResult Function(_HatchEgg value)? hatchEgg,
    TResult Function(_LearnBlueprint value)? learnBlueprint,
    TResult Function(_DiscoverMission value)? discoverMission,
    TResult Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (hatchEgg != null) {
      return hatchEgg(this);
    }
    return orElse();
  }
}

abstract class _HatchEgg implements InventoryEvent {
  const factory _HatchEgg(
          final FaItem egg, final int userLimit, final FaItem? incubator) =
      _$HatchEggImpl;

  FaItem get egg;
  int get userLimit;
  FaItem? get incubator;

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HatchEggImplCopyWith<_$HatchEggImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LearnBlueprintImplCopyWith<$Res> {
  factory _$$LearnBlueprintImplCopyWith(_$LearnBlueprintImpl value,
          $Res Function(_$LearnBlueprintImpl) then) =
      __$$LearnBlueprintImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaItem blueprint});

  $FaItemCopyWith<$Res> get blueprint;
}

/// @nodoc
class __$$LearnBlueprintImplCopyWithImpl<$Res>
    extends _$InventoryEventCopyWithImpl<$Res, _$LearnBlueprintImpl>
    implements _$$LearnBlueprintImplCopyWith<$Res> {
  __$$LearnBlueprintImplCopyWithImpl(
      _$LearnBlueprintImpl _value, $Res Function(_$LearnBlueprintImpl) _then)
      : super(_value, _then);

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? blueprint = null,
  }) {
    return _then(_$LearnBlueprintImpl(
      null == blueprint
          ? _value.blueprint
          : blueprint // ignore: cast_nullable_to_non_nullable
              as FaItem,
    ));
  }

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaItemCopyWith<$Res> get blueprint {
    return $FaItemCopyWith<$Res>(_value.blueprint, (value) {
      return _then(_value.copyWith(blueprint: value));
    });
  }
}

/// @nodoc

class _$LearnBlueprintImpl implements _LearnBlueprint {
  const _$LearnBlueprintImpl(this.blueprint);

  @override
  final FaItem blueprint;

  @override
  String toString() {
    return 'InventoryEvent.learnBlueprint(blueprint: $blueprint)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LearnBlueprintImpl &&
            (identical(other.blueprint, blueprint) ||
                other.blueprint == blueprint));
  }

  @override
  int get hashCode => Object.hash(runtimeType, blueprint);

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LearnBlueprintImplCopyWith<_$LearnBlueprintImpl> get copyWith =>
      __$$LearnBlueprintImplCopyWithImpl<_$LearnBlueprintImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaItem> rawItems) init,
    required TResult Function(FaItem? item) selectItem,
    required TResult Function(InventorySort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaItem> rawItems) refetchInventory,
    required TResult Function(FaItem egg, int userLimit, FaItem? incubator)
        hatchEgg,
    required TResult Function(FaItem blueprint) learnBlueprint,
    required TResult Function(
            BuildContext context, FaItem mission, int userLimit)
        discoverMission,
    required TResult Function(
            FaItem potion, FaLoadout loadout, FaCreature creature)
        addPotionToCreature,
    required TResult Function(
            FaItem equipment, FaLoadout loadout, FaCreature creature)
        addEquipmentToCreature,
  }) {
    return learnBlueprint(blueprint);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaItem> rawItems)? init,
    TResult? Function(FaItem? item)? selectItem,
    TResult? Function(InventorySort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaItem> rawItems)? refetchInventory,
    TResult? Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult? Function(FaItem blueprint)? learnBlueprint,
    TResult? Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult? Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult? Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
  }) {
    return learnBlueprint?.call(blueprint);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaItem> rawItems)? init,
    TResult Function(FaItem? item)? selectItem,
    TResult Function(InventorySort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaItem> rawItems)? refetchInventory,
    TResult Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult Function(FaItem blueprint)? learnBlueprint,
    TResult Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (learnBlueprint != null) {
      return learnBlueprint(blueprint);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchInventory value) refetchInventory,
    required TResult Function(_HatchEgg value) hatchEgg,
    required TResult Function(_LearnBlueprint value) learnBlueprint,
    required TResult Function(_DiscoverMission value) discoverMission,
    required TResult Function(_AddPotionToCreature value) addPotionToCreature,
    required TResult Function(_AddEquipmentToCreature value)
        addEquipmentToCreature,
  }) {
    return learnBlueprint(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchInventory value)? refetchInventory,
    TResult? Function(_HatchEgg value)? hatchEgg,
    TResult? Function(_LearnBlueprint value)? learnBlueprint,
    TResult? Function(_DiscoverMission value)? discoverMission,
    TResult? Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult? Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
  }) {
    return learnBlueprint?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchInventory value)? refetchInventory,
    TResult Function(_HatchEgg value)? hatchEgg,
    TResult Function(_LearnBlueprint value)? learnBlueprint,
    TResult Function(_DiscoverMission value)? discoverMission,
    TResult Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (learnBlueprint != null) {
      return learnBlueprint(this);
    }
    return orElse();
  }
}

abstract class _LearnBlueprint implements InventoryEvent {
  const factory _LearnBlueprint(final FaItem blueprint) = _$LearnBlueprintImpl;

  FaItem get blueprint;

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LearnBlueprintImplCopyWith<_$LearnBlueprintImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DiscoverMissionImplCopyWith<$Res> {
  factory _$$DiscoverMissionImplCopyWith(_$DiscoverMissionImpl value,
          $Res Function(_$DiscoverMissionImpl) then) =
      __$$DiscoverMissionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({BuildContext context, FaItem mission, int userLimit});

  $FaItemCopyWith<$Res> get mission;
}

/// @nodoc
class __$$DiscoverMissionImplCopyWithImpl<$Res>
    extends _$InventoryEventCopyWithImpl<$Res, _$DiscoverMissionImpl>
    implements _$$DiscoverMissionImplCopyWith<$Res> {
  __$$DiscoverMissionImplCopyWithImpl(
      _$DiscoverMissionImpl _value, $Res Function(_$DiscoverMissionImpl) _then)
      : super(_value, _then);

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? context = null,
    Object? mission = null,
    Object? userLimit = null,
  }) {
    return _then(_$DiscoverMissionImpl(
      null == context
          ? _value.context
          : context // ignore: cast_nullable_to_non_nullable
              as BuildContext,
      null == mission
          ? _value.mission
          : mission // ignore: cast_nullable_to_non_nullable
              as FaItem,
      null == userLimit
          ? _value.userLimit
          : userLimit // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaItemCopyWith<$Res> get mission {
    return $FaItemCopyWith<$Res>(_value.mission, (value) {
      return _then(_value.copyWith(mission: value));
    });
  }
}

/// @nodoc

class _$DiscoverMissionImpl implements _DiscoverMission {
  const _$DiscoverMissionImpl(this.context, this.mission, this.userLimit);

  @override
  final BuildContext context;
  @override
  final FaItem mission;
  @override
  final int userLimit;

  @override
  String toString() {
    return 'InventoryEvent.discoverMission(context: $context, mission: $mission, userLimit: $userLimit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiscoverMissionImpl &&
            (identical(other.context, context) || other.context == context) &&
            (identical(other.mission, mission) || other.mission == mission) &&
            (identical(other.userLimit, userLimit) ||
                other.userLimit == userLimit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, context, mission, userLimit);

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DiscoverMissionImplCopyWith<_$DiscoverMissionImpl> get copyWith =>
      __$$DiscoverMissionImplCopyWithImpl<_$DiscoverMissionImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaItem> rawItems) init,
    required TResult Function(FaItem? item) selectItem,
    required TResult Function(InventorySort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaItem> rawItems) refetchInventory,
    required TResult Function(FaItem egg, int userLimit, FaItem? incubator)
        hatchEgg,
    required TResult Function(FaItem blueprint) learnBlueprint,
    required TResult Function(
            BuildContext context, FaItem mission, int userLimit)
        discoverMission,
    required TResult Function(
            FaItem potion, FaLoadout loadout, FaCreature creature)
        addPotionToCreature,
    required TResult Function(
            FaItem equipment, FaLoadout loadout, FaCreature creature)
        addEquipmentToCreature,
  }) {
    return discoverMission(context, mission, userLimit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaItem> rawItems)? init,
    TResult? Function(FaItem? item)? selectItem,
    TResult? Function(InventorySort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaItem> rawItems)? refetchInventory,
    TResult? Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult? Function(FaItem blueprint)? learnBlueprint,
    TResult? Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult? Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult? Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
  }) {
    return discoverMission?.call(context, mission, userLimit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaItem> rawItems)? init,
    TResult Function(FaItem? item)? selectItem,
    TResult Function(InventorySort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaItem> rawItems)? refetchInventory,
    TResult Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult Function(FaItem blueprint)? learnBlueprint,
    TResult Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (discoverMission != null) {
      return discoverMission(context, mission, userLimit);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchInventory value) refetchInventory,
    required TResult Function(_HatchEgg value) hatchEgg,
    required TResult Function(_LearnBlueprint value) learnBlueprint,
    required TResult Function(_DiscoverMission value) discoverMission,
    required TResult Function(_AddPotionToCreature value) addPotionToCreature,
    required TResult Function(_AddEquipmentToCreature value)
        addEquipmentToCreature,
  }) {
    return discoverMission(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchInventory value)? refetchInventory,
    TResult? Function(_HatchEgg value)? hatchEgg,
    TResult? Function(_LearnBlueprint value)? learnBlueprint,
    TResult? Function(_DiscoverMission value)? discoverMission,
    TResult? Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult? Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
  }) {
    return discoverMission?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchInventory value)? refetchInventory,
    TResult Function(_HatchEgg value)? hatchEgg,
    TResult Function(_LearnBlueprint value)? learnBlueprint,
    TResult Function(_DiscoverMission value)? discoverMission,
    TResult Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (discoverMission != null) {
      return discoverMission(this);
    }
    return orElse();
  }
}

abstract class _DiscoverMission implements InventoryEvent {
  const factory _DiscoverMission(final BuildContext context,
      final FaItem mission, final int userLimit) = _$DiscoverMissionImpl;

  BuildContext get context;
  FaItem get mission;
  int get userLimit;

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DiscoverMissionImplCopyWith<_$DiscoverMissionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AddPotionToCreatureImplCopyWith<$Res> {
  factory _$$AddPotionToCreatureImplCopyWith(_$AddPotionToCreatureImpl value,
          $Res Function(_$AddPotionToCreatureImpl) then) =
      __$$AddPotionToCreatureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaItem potion, FaLoadout loadout, FaCreature creature});

  $FaItemCopyWith<$Res> get potion;
  $FaLoadoutCopyWith<$Res> get loadout;
  $FaCreatureCopyWith<$Res> get creature;
}

/// @nodoc
class __$$AddPotionToCreatureImplCopyWithImpl<$Res>
    extends _$InventoryEventCopyWithImpl<$Res, _$AddPotionToCreatureImpl>
    implements _$$AddPotionToCreatureImplCopyWith<$Res> {
  __$$AddPotionToCreatureImplCopyWithImpl(_$AddPotionToCreatureImpl _value,
      $Res Function(_$AddPotionToCreatureImpl) _then)
      : super(_value, _then);

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? potion = null,
    Object? loadout = null,
    Object? creature = null,
  }) {
    return _then(_$AddPotionToCreatureImpl(
      null == potion
          ? _value.potion
          : potion // ignore: cast_nullable_to_non_nullable
              as FaItem,
      null == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout,
      null == creature
          ? _value.creature
          : creature // ignore: cast_nullable_to_non_nullable
              as FaCreature,
    ));
  }

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaItemCopyWith<$Res> get potion {
    return $FaItemCopyWith<$Res>(_value.potion, (value) {
      return _then(_value.copyWith(potion: value));
    });
  }

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaLoadoutCopyWith<$Res> get loadout {
    return $FaLoadoutCopyWith<$Res>(_value.loadout, (value) {
      return _then(_value.copyWith(loadout: value));
    });
  }

  /// Create a copy of InventoryEvent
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

class _$AddPotionToCreatureImpl implements _AddPotionToCreature {
  const _$AddPotionToCreatureImpl(this.potion, this.loadout, this.creature);

  @override
  final FaItem potion;
  @override
  final FaLoadout loadout;
  @override
  final FaCreature creature;

  @override
  String toString() {
    return 'InventoryEvent.addPotionToCreature(potion: $potion, loadout: $loadout, creature: $creature)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddPotionToCreatureImpl &&
            (identical(other.potion, potion) || other.potion == potion) &&
            (identical(other.loadout, loadout) || other.loadout == loadout) &&
            (identical(other.creature, creature) ||
                other.creature == creature));
  }

  @override
  int get hashCode => Object.hash(runtimeType, potion, loadout, creature);

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddPotionToCreatureImplCopyWith<_$AddPotionToCreatureImpl> get copyWith =>
      __$$AddPotionToCreatureImplCopyWithImpl<_$AddPotionToCreatureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaItem> rawItems) init,
    required TResult Function(FaItem? item) selectItem,
    required TResult Function(InventorySort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaItem> rawItems) refetchInventory,
    required TResult Function(FaItem egg, int userLimit, FaItem? incubator)
        hatchEgg,
    required TResult Function(FaItem blueprint) learnBlueprint,
    required TResult Function(
            BuildContext context, FaItem mission, int userLimit)
        discoverMission,
    required TResult Function(
            FaItem potion, FaLoadout loadout, FaCreature creature)
        addPotionToCreature,
    required TResult Function(
            FaItem equipment, FaLoadout loadout, FaCreature creature)
        addEquipmentToCreature,
  }) {
    return addPotionToCreature(potion, loadout, creature);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaItem> rawItems)? init,
    TResult? Function(FaItem? item)? selectItem,
    TResult? Function(InventorySort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaItem> rawItems)? refetchInventory,
    TResult? Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult? Function(FaItem blueprint)? learnBlueprint,
    TResult? Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult? Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult? Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
  }) {
    return addPotionToCreature?.call(potion, loadout, creature);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaItem> rawItems)? init,
    TResult Function(FaItem? item)? selectItem,
    TResult Function(InventorySort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaItem> rawItems)? refetchInventory,
    TResult Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult Function(FaItem blueprint)? learnBlueprint,
    TResult Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (addPotionToCreature != null) {
      return addPotionToCreature(potion, loadout, creature);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchInventory value) refetchInventory,
    required TResult Function(_HatchEgg value) hatchEgg,
    required TResult Function(_LearnBlueprint value) learnBlueprint,
    required TResult Function(_DiscoverMission value) discoverMission,
    required TResult Function(_AddPotionToCreature value) addPotionToCreature,
    required TResult Function(_AddEquipmentToCreature value)
        addEquipmentToCreature,
  }) {
    return addPotionToCreature(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchInventory value)? refetchInventory,
    TResult? Function(_HatchEgg value)? hatchEgg,
    TResult? Function(_LearnBlueprint value)? learnBlueprint,
    TResult? Function(_DiscoverMission value)? discoverMission,
    TResult? Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult? Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
  }) {
    return addPotionToCreature?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchInventory value)? refetchInventory,
    TResult Function(_HatchEgg value)? hatchEgg,
    TResult Function(_LearnBlueprint value)? learnBlueprint,
    TResult Function(_DiscoverMission value)? discoverMission,
    TResult Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (addPotionToCreature != null) {
      return addPotionToCreature(this);
    }
    return orElse();
  }
}

abstract class _AddPotionToCreature implements InventoryEvent {
  const factory _AddPotionToCreature(
      final FaItem potion,
      final FaLoadout loadout,
      final FaCreature creature) = _$AddPotionToCreatureImpl;

  FaItem get potion;
  FaLoadout get loadout;
  FaCreature get creature;

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddPotionToCreatureImplCopyWith<_$AddPotionToCreatureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AddEquipmentToCreatureImplCopyWith<$Res> {
  factory _$$AddEquipmentToCreatureImplCopyWith(
          _$AddEquipmentToCreatureImpl value,
          $Res Function(_$AddEquipmentToCreatureImpl) then) =
      __$$AddEquipmentToCreatureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaItem equipment, FaLoadout loadout, FaCreature creature});

  $FaItemCopyWith<$Res> get equipment;
  $FaLoadoutCopyWith<$Res> get loadout;
  $FaCreatureCopyWith<$Res> get creature;
}

/// @nodoc
class __$$AddEquipmentToCreatureImplCopyWithImpl<$Res>
    extends _$InventoryEventCopyWithImpl<$Res, _$AddEquipmentToCreatureImpl>
    implements _$$AddEquipmentToCreatureImplCopyWith<$Res> {
  __$$AddEquipmentToCreatureImplCopyWithImpl(
      _$AddEquipmentToCreatureImpl _value,
      $Res Function(_$AddEquipmentToCreatureImpl) _then)
      : super(_value, _then);

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? equipment = null,
    Object? loadout = null,
    Object? creature = null,
  }) {
    return _then(_$AddEquipmentToCreatureImpl(
      null == equipment
          ? _value.equipment
          : equipment // ignore: cast_nullable_to_non_nullable
              as FaItem,
      null == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout,
      null == creature
          ? _value.creature
          : creature // ignore: cast_nullable_to_non_nullable
              as FaCreature,
    ));
  }

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaItemCopyWith<$Res> get equipment {
    return $FaItemCopyWith<$Res>(_value.equipment, (value) {
      return _then(_value.copyWith(equipment: value));
    });
  }

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaLoadoutCopyWith<$Res> get loadout {
    return $FaLoadoutCopyWith<$Res>(_value.loadout, (value) {
      return _then(_value.copyWith(loadout: value));
    });
  }

  /// Create a copy of InventoryEvent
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

class _$AddEquipmentToCreatureImpl implements _AddEquipmentToCreature {
  const _$AddEquipmentToCreatureImpl(
      this.equipment, this.loadout, this.creature);

  @override
  final FaItem equipment;
  @override
  final FaLoadout loadout;
  @override
  final FaCreature creature;

  @override
  String toString() {
    return 'InventoryEvent.addEquipmentToCreature(equipment: $equipment, loadout: $loadout, creature: $creature)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddEquipmentToCreatureImpl &&
            (identical(other.equipment, equipment) ||
                other.equipment == equipment) &&
            (identical(other.loadout, loadout) || other.loadout == loadout) &&
            (identical(other.creature, creature) ||
                other.creature == creature));
  }

  @override
  int get hashCode => Object.hash(runtimeType, equipment, loadout, creature);

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddEquipmentToCreatureImplCopyWith<_$AddEquipmentToCreatureImpl>
      get copyWith => __$$AddEquipmentToCreatureImplCopyWithImpl<
          _$AddEquipmentToCreatureImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaItem> rawItems) init,
    required TResult Function(FaItem? item) selectItem,
    required TResult Function(InventorySort sortType) changeSortType,
    required TResult Function(String text) filterByText,
    required TResult Function(List<FaItem> rawItems) refetchInventory,
    required TResult Function(FaItem egg, int userLimit, FaItem? incubator)
        hatchEgg,
    required TResult Function(FaItem blueprint) learnBlueprint,
    required TResult Function(
            BuildContext context, FaItem mission, int userLimit)
        discoverMission,
    required TResult Function(
            FaItem potion, FaLoadout loadout, FaCreature creature)
        addPotionToCreature,
    required TResult Function(
            FaItem equipment, FaLoadout loadout, FaCreature creature)
        addEquipmentToCreature,
  }) {
    return addEquipmentToCreature(equipment, loadout, creature);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaItem> rawItems)? init,
    TResult? Function(FaItem? item)? selectItem,
    TResult? Function(InventorySort sortType)? changeSortType,
    TResult? Function(String text)? filterByText,
    TResult? Function(List<FaItem> rawItems)? refetchInventory,
    TResult? Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult? Function(FaItem blueprint)? learnBlueprint,
    TResult? Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult? Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult? Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
  }) {
    return addEquipmentToCreature?.call(equipment, loadout, creature);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaItem> rawItems)? init,
    TResult Function(FaItem? item)? selectItem,
    TResult Function(InventorySort sortType)? changeSortType,
    TResult Function(String text)? filterByText,
    TResult Function(List<FaItem> rawItems)? refetchInventory,
    TResult Function(FaItem egg, int userLimit, FaItem? incubator)? hatchEgg,
    TResult Function(FaItem blueprint)? learnBlueprint,
    TResult Function(BuildContext context, FaItem mission, int userLimit)?
        discoverMission,
    TResult Function(FaItem potion, FaLoadout loadout, FaCreature creature)?
        addPotionToCreature,
    TResult Function(FaItem equipment, FaLoadout loadout, FaCreature creature)?
        addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (addEquipmentToCreature != null) {
      return addEquipmentToCreature(equipment, loadout, creature);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ChangeSortType value) changeSortType,
    required TResult Function(_FilterByText value) filterByText,
    required TResult Function(_RefetchInventory value) refetchInventory,
    required TResult Function(_HatchEgg value) hatchEgg,
    required TResult Function(_LearnBlueprint value) learnBlueprint,
    required TResult Function(_DiscoverMission value) discoverMission,
    required TResult Function(_AddPotionToCreature value) addPotionToCreature,
    required TResult Function(_AddEquipmentToCreature value)
        addEquipmentToCreature,
  }) {
    return addEquipmentToCreature(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ChangeSortType value)? changeSortType,
    TResult? Function(_FilterByText value)? filterByText,
    TResult? Function(_RefetchInventory value)? refetchInventory,
    TResult? Function(_HatchEgg value)? hatchEgg,
    TResult? Function(_LearnBlueprint value)? learnBlueprint,
    TResult? Function(_DiscoverMission value)? discoverMission,
    TResult? Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult? Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
  }) {
    return addEquipmentToCreature?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ChangeSortType value)? changeSortType,
    TResult Function(_FilterByText value)? filterByText,
    TResult Function(_RefetchInventory value)? refetchInventory,
    TResult Function(_HatchEgg value)? hatchEgg,
    TResult Function(_LearnBlueprint value)? learnBlueprint,
    TResult Function(_DiscoverMission value)? discoverMission,
    TResult Function(_AddPotionToCreature value)? addPotionToCreature,
    TResult Function(_AddEquipmentToCreature value)? addEquipmentToCreature,
    required TResult orElse(),
  }) {
    if (addEquipmentToCreature != null) {
      return addEquipmentToCreature(this);
    }
    return orElse();
  }
}

abstract class _AddEquipmentToCreature implements InventoryEvent {
  const factory _AddEquipmentToCreature(
      final FaItem equipment,
      final FaLoadout loadout,
      final FaCreature creature) = _$AddEquipmentToCreatureImpl;

  FaItem get equipment;
  FaLoadout get loadout;
  FaCreature get creature;

  /// Create a copy of InventoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddEquipmentToCreatureImplCopyWith<_$AddEquipmentToCreatureImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$InventoryState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isError => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  FaGameConfig? get gameConfig => throw _privateConstructorUsedError;
  List<FaItem> get items => throw _privateConstructorUsedError;
  List<FaItem> get rawItems => throw _privateConstructorUsedError;
  FaItem? get selectedItem => throw _privateConstructorUsedError;
  InventorySort get selectedSortType => throw _privateConstructorUsedError;
  String get filterText => throw _privateConstructorUsedError;
  int get currentlyHatching => throw _privateConstructorUsedError;
  int get currentMissions => throw _privateConstructorUsedError;
  bool get hasIncubators => throw _privateConstructorUsedError;
  bool get hasEggs => throw _privateConstructorUsedError;

  /// Create a copy of InventoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InventoryStateCopyWith<InventoryState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryStateCopyWith<$Res> {
  factory $InventoryStateCopyWith(
          InventoryState value, $Res Function(InventoryState) then) =
      _$InventoryStateCopyWithImpl<$Res, InventoryState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isError,
      String userId,
      FaGameConfig? gameConfig,
      List<FaItem> items,
      List<FaItem> rawItems,
      FaItem? selectedItem,
      InventorySort selectedSortType,
      String filterText,
      int currentlyHatching,
      int currentMissions,
      bool hasIncubators,
      bool hasEggs});

  $FaGameConfigCopyWith<$Res>? get gameConfig;
  $FaItemCopyWith<$Res>? get selectedItem;
}

/// @nodoc
class _$InventoryStateCopyWithImpl<$Res, $Val extends InventoryState>
    implements $InventoryStateCopyWith<$Res> {
  _$InventoryStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InventoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? userId = null,
    Object? gameConfig = freezed,
    Object? items = null,
    Object? rawItems = null,
    Object? selectedItem = freezed,
    Object? selectedSortType = null,
    Object? filterText = null,
    Object? currentlyHatching = null,
    Object? currentMissions = null,
    Object? hasIncubators = null,
    Object? hasEggs = null,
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
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
      rawItems: null == rawItems
          ? _value.rawItems
          : rawItems // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
      selectedItem: freezed == selectedItem
          ? _value.selectedItem
          : selectedItem // ignore: cast_nullable_to_non_nullable
              as FaItem?,
      selectedSortType: null == selectedSortType
          ? _value.selectedSortType
          : selectedSortType // ignore: cast_nullable_to_non_nullable
              as InventorySort,
      filterText: null == filterText
          ? _value.filterText
          : filterText // ignore: cast_nullable_to_non_nullable
              as String,
      currentlyHatching: null == currentlyHatching
          ? _value.currentlyHatching
          : currentlyHatching // ignore: cast_nullable_to_non_nullable
              as int,
      currentMissions: null == currentMissions
          ? _value.currentMissions
          : currentMissions // ignore: cast_nullable_to_non_nullable
              as int,
      hasIncubators: null == hasIncubators
          ? _value.hasIncubators
          : hasIncubators // ignore: cast_nullable_to_non_nullable
              as bool,
      hasEggs: null == hasEggs
          ? _value.hasEggs
          : hasEggs // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  /// Create a copy of InventoryState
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

  /// Create a copy of InventoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaItemCopyWith<$Res>? get selectedItem {
    if (_value.selectedItem == null) {
      return null;
    }

    return $FaItemCopyWith<$Res>(_value.selectedItem!, (value) {
      return _then(_value.copyWith(selectedItem: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InventoryStateImplCopyWith<$Res>
    implements $InventoryStateCopyWith<$Res> {
  factory _$$InventoryStateImplCopyWith(_$InventoryStateImpl value,
          $Res Function(_$InventoryStateImpl) then) =
      __$$InventoryStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isError,
      String userId,
      FaGameConfig? gameConfig,
      List<FaItem> items,
      List<FaItem> rawItems,
      FaItem? selectedItem,
      InventorySort selectedSortType,
      String filterText,
      int currentlyHatching,
      int currentMissions,
      bool hasIncubators,
      bool hasEggs});

  @override
  $FaGameConfigCopyWith<$Res>? get gameConfig;
  @override
  $FaItemCopyWith<$Res>? get selectedItem;
}

/// @nodoc
class __$$InventoryStateImplCopyWithImpl<$Res>
    extends _$InventoryStateCopyWithImpl<$Res, _$InventoryStateImpl>
    implements _$$InventoryStateImplCopyWith<$Res> {
  __$$InventoryStateImplCopyWithImpl(
      _$InventoryStateImpl _value, $Res Function(_$InventoryStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of InventoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? userId = null,
    Object? gameConfig = freezed,
    Object? items = null,
    Object? rawItems = null,
    Object? selectedItem = freezed,
    Object? selectedSortType = null,
    Object? filterText = null,
    Object? currentlyHatching = null,
    Object? currentMissions = null,
    Object? hasIncubators = null,
    Object? hasEggs = null,
  }) {
    return _then(_$InventoryStateImpl(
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
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
      rawItems: null == rawItems
          ? _value._rawItems
          : rawItems // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
      selectedItem: freezed == selectedItem
          ? _value.selectedItem
          : selectedItem // ignore: cast_nullable_to_non_nullable
              as FaItem?,
      selectedSortType: null == selectedSortType
          ? _value.selectedSortType
          : selectedSortType // ignore: cast_nullable_to_non_nullable
              as InventorySort,
      filterText: null == filterText
          ? _value.filterText
          : filterText // ignore: cast_nullable_to_non_nullable
              as String,
      currentlyHatching: null == currentlyHatching
          ? _value.currentlyHatching
          : currentlyHatching // ignore: cast_nullable_to_non_nullable
              as int,
      currentMissions: null == currentMissions
          ? _value.currentMissions
          : currentMissions // ignore: cast_nullable_to_non_nullable
              as int,
      hasIncubators: null == hasIncubators
          ? _value.hasIncubators
          : hasIncubators // ignore: cast_nullable_to_non_nullable
              as bool,
      hasEggs: null == hasEggs
          ? _value.hasEggs
          : hasEggs // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$InventoryStateImpl implements _InventoryState {
  const _$InventoryStateImpl(
      {this.isLoading = false,
      this.isError = false,
      this.userId = '',
      this.gameConfig = null,
      final List<FaItem> items = const <FaItem>[],
      final List<FaItem> rawItems = const <FaItem>[],
      this.selectedItem = null,
      this.selectedSortType = InventorySort.typeDsc,
      this.filterText = '',
      this.currentlyHatching = 0,
      this.currentMissions = 0,
      this.hasIncubators = false,
      this.hasEggs = false})
      : _items = items,
        _rawItems = rawItems;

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
  final List<FaItem> _items;
  @override
  @JsonKey()
  List<FaItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  final List<FaItem> _rawItems;
  @override
  @JsonKey()
  List<FaItem> get rawItems {
    if (_rawItems is EqualUnmodifiableListView) return _rawItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rawItems);
  }

  @override
  @JsonKey()
  final FaItem? selectedItem;
  @override
  @JsonKey()
  final InventorySort selectedSortType;
  @override
  @JsonKey()
  final String filterText;
  @override
  @JsonKey()
  final int currentlyHatching;
  @override
  @JsonKey()
  final int currentMissions;
  @override
  @JsonKey()
  final bool hasIncubators;
  @override
  @JsonKey()
  final bool hasEggs;

  @override
  String toString() {
    return 'InventoryState(isLoading: $isLoading, isError: $isError, userId: $userId, gameConfig: $gameConfig, items: $items, rawItems: $rawItems, selectedItem: $selectedItem, selectedSortType: $selectedSortType, filterText: $filterText, currentlyHatching: $currentlyHatching, currentMissions: $currentMissions, hasIncubators: $hasIncubators, hasEggs: $hasEggs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.gameConfig, gameConfig) ||
                other.gameConfig == gameConfig) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            const DeepCollectionEquality().equals(other._rawItems, _rawItems) &&
            (identical(other.selectedItem, selectedItem) ||
                other.selectedItem == selectedItem) &&
            (identical(other.selectedSortType, selectedSortType) ||
                other.selectedSortType == selectedSortType) &&
            (identical(other.filterText, filterText) ||
                other.filterText == filterText) &&
            (identical(other.currentlyHatching, currentlyHatching) ||
                other.currentlyHatching == currentlyHatching) &&
            (identical(other.currentMissions, currentMissions) ||
                other.currentMissions == currentMissions) &&
            (identical(other.hasIncubators, hasIncubators) ||
                other.hasIncubators == hasIncubators) &&
            (identical(other.hasEggs, hasEggs) || other.hasEggs == hasEggs));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isError,
      userId,
      gameConfig,
      const DeepCollectionEquality().hash(_items),
      const DeepCollectionEquality().hash(_rawItems),
      selectedItem,
      selectedSortType,
      filterText,
      currentlyHatching,
      currentMissions,
      hasIncubators,
      hasEggs);

  /// Create a copy of InventoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryStateImplCopyWith<_$InventoryStateImpl> get copyWith =>
      __$$InventoryStateImplCopyWithImpl<_$InventoryStateImpl>(
          this, _$identity);
}

abstract class _InventoryState implements InventoryState {
  const factory _InventoryState(
      {final bool isLoading,
      final bool isError,
      final String userId,
      final FaGameConfig? gameConfig,
      final List<FaItem> items,
      final List<FaItem> rawItems,
      final FaItem? selectedItem,
      final InventorySort selectedSortType,
      final String filterText,
      final int currentlyHatching,
      final int currentMissions,
      final bool hasIncubators,
      final bool hasEggs}) = _$InventoryStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isError;
  @override
  String get userId;
  @override
  FaGameConfig? get gameConfig;
  @override
  List<FaItem> get items;
  @override
  List<FaItem> get rawItems;
  @override
  FaItem? get selectedItem;
  @override
  InventorySort get selectedSortType;
  @override
  String get filterText;
  @override
  int get currentlyHatching;
  @override
  int get currentMissions;
  @override
  bool get hasIncubators;
  @override
  bool get hasEggs;

  /// Create a copy of InventoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InventoryStateImplCopyWith<_$InventoryStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
