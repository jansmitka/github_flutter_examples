// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crafting_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CraftingEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<CreatureTrait> activeTraits)
        init,
    required TResult Function(List<FaBlueprint> blueprints) blueprintsChanged,
    required TResult Function(List<FaItem> items) inventoryChanged,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaBlueprint blueprint) craftItem,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<CreatureTrait> activeTraits)? init,
    TResult? Function(List<FaBlueprint> blueprints)? blueprintsChanged,
    TResult? Function(List<FaItem> items)? inventoryChanged,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaBlueprint blueprint)? craftItem,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<CreatureTrait> activeTraits)? init,
    TResult Function(List<FaBlueprint> blueprints)? blueprintsChanged,
    TResult Function(List<FaItem> items)? inventoryChanged,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaBlueprint blueprint)? craftItem,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_BlueprintsChanged value) blueprintsChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_CraftItem value) craftItem,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_BlueprintsChanged value)? blueprintsChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_CraftItem value)? craftItem,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_BlueprintsChanged value)? blueprintsChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_CraftItem value)? craftItem,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CraftingEventCopyWith<$Res> {
  factory $CraftingEventCopyWith(
          CraftingEvent value, $Res Function(CraftingEvent) then) =
      _$CraftingEventCopyWithImpl<$Res, CraftingEvent>;
}

/// @nodoc
class _$CraftingEventCopyWithImpl<$Res, $Val extends CraftingEvent>
    implements $CraftingEventCopyWith<$Res> {
  _$CraftingEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitImplCopyWith<$Res> {
  factory _$$InitImplCopyWith(
          _$InitImpl value, $Res Function(_$InitImpl) then) =
      __$$InitImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String userId, List<CreatureTrait> activeTraits});
}

/// @nodoc
class __$$InitImplCopyWithImpl<$Res>
    extends _$CraftingEventCopyWithImpl<$Res, _$InitImpl>
    implements _$$InitImplCopyWith<$Res> {
  __$$InitImplCopyWithImpl(_$InitImpl _value, $Res Function(_$InitImpl) _then)
      : super(_value, _then);

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? activeTraits = null,
  }) {
    return _then(_$InitImpl(
      null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      null == activeTraits
          ? _value._activeTraits
          : activeTraits // ignore: cast_nullable_to_non_nullable
              as List<CreatureTrait>,
    ));
  }
}

/// @nodoc

class _$InitImpl implements _Init {
  const _$InitImpl(this.userId, final List<CreatureTrait> activeTraits)
      : _activeTraits = activeTraits;

  @override
  final String userId;
  final List<CreatureTrait> _activeTraits;
  @override
  List<CreatureTrait> get activeTraits {
    if (_activeTraits is EqualUnmodifiableListView) return _activeTraits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activeTraits);
  }

  @override
  String toString() {
    return 'CraftingEvent.init(userId: $userId, activeTraits: $activeTraits)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            const DeepCollectionEquality()
                .equals(other._activeTraits, _activeTraits));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, userId, const DeepCollectionEquality().hash(_activeTraits));

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
      __$$InitImplCopyWithImpl<_$InitImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<CreatureTrait> activeTraits)
        init,
    required TResult Function(List<FaBlueprint> blueprints) blueprintsChanged,
    required TResult Function(List<FaItem> items) inventoryChanged,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaBlueprint blueprint) craftItem,
  }) {
    return init(userId, activeTraits);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<CreatureTrait> activeTraits)? init,
    TResult? Function(List<FaBlueprint> blueprints)? blueprintsChanged,
    TResult? Function(List<FaItem> items)? inventoryChanged,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaBlueprint blueprint)? craftItem,
  }) {
    return init?.call(userId, activeTraits);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<CreatureTrait> activeTraits)? init,
    TResult Function(List<FaBlueprint> blueprints)? blueprintsChanged,
    TResult Function(List<FaItem> items)? inventoryChanged,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaBlueprint blueprint)? craftItem,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(userId, activeTraits);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_BlueprintsChanged value) blueprintsChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_CraftItem value) craftItem,
  }) {
    return init(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_BlueprintsChanged value)? blueprintsChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_CraftItem value)? craftItem,
  }) {
    return init?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_BlueprintsChanged value)? blueprintsChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_CraftItem value)? craftItem,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(this);
    }
    return orElse();
  }
}

abstract class _Init implements CraftingEvent {
  const factory _Init(
      final String userId, final List<CreatureTrait> activeTraits) = _$InitImpl;

  String get userId;
  List<CreatureTrait> get activeTraits;

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$BlueprintsChangedImplCopyWith<$Res> {
  factory _$$BlueprintsChangedImplCopyWith(_$BlueprintsChangedImpl value,
          $Res Function(_$BlueprintsChangedImpl) then) =
      __$$BlueprintsChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<FaBlueprint> blueprints});
}

/// @nodoc
class __$$BlueprintsChangedImplCopyWithImpl<$Res>
    extends _$CraftingEventCopyWithImpl<$Res, _$BlueprintsChangedImpl>
    implements _$$BlueprintsChangedImplCopyWith<$Res> {
  __$$BlueprintsChangedImplCopyWithImpl(_$BlueprintsChangedImpl _value,
      $Res Function(_$BlueprintsChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? blueprints = null,
  }) {
    return _then(_$BlueprintsChangedImpl(
      null == blueprints
          ? _value._blueprints
          : blueprints // ignore: cast_nullable_to_non_nullable
              as List<FaBlueprint>,
    ));
  }
}

/// @nodoc

class _$BlueprintsChangedImpl implements _BlueprintsChanged {
  const _$BlueprintsChangedImpl(final List<FaBlueprint> blueprints)
      : _blueprints = blueprints;

  final List<FaBlueprint> _blueprints;
  @override
  List<FaBlueprint> get blueprints {
    if (_blueprints is EqualUnmodifiableListView) return _blueprints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_blueprints);
  }

  @override
  String toString() {
    return 'CraftingEvent.blueprintsChanged(blueprints: $blueprints)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BlueprintsChangedImpl &&
            const DeepCollectionEquality()
                .equals(other._blueprints, _blueprints));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_blueprints));

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BlueprintsChangedImplCopyWith<_$BlueprintsChangedImpl> get copyWith =>
      __$$BlueprintsChangedImplCopyWithImpl<_$BlueprintsChangedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<CreatureTrait> activeTraits)
        init,
    required TResult Function(List<FaBlueprint> blueprints) blueprintsChanged,
    required TResult Function(List<FaItem> items) inventoryChanged,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaBlueprint blueprint) craftItem,
  }) {
    return blueprintsChanged(blueprints);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<CreatureTrait> activeTraits)? init,
    TResult? Function(List<FaBlueprint> blueprints)? blueprintsChanged,
    TResult? Function(List<FaItem> items)? inventoryChanged,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaBlueprint blueprint)? craftItem,
  }) {
    return blueprintsChanged?.call(blueprints);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<CreatureTrait> activeTraits)? init,
    TResult Function(List<FaBlueprint> blueprints)? blueprintsChanged,
    TResult Function(List<FaItem> items)? inventoryChanged,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaBlueprint blueprint)? craftItem,
    required TResult orElse(),
  }) {
    if (blueprintsChanged != null) {
      return blueprintsChanged(blueprints);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_BlueprintsChanged value) blueprintsChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_CraftItem value) craftItem,
  }) {
    return blueprintsChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_BlueprintsChanged value)? blueprintsChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_CraftItem value)? craftItem,
  }) {
    return blueprintsChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_BlueprintsChanged value)? blueprintsChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_CraftItem value)? craftItem,
    required TResult orElse(),
  }) {
    if (blueprintsChanged != null) {
      return blueprintsChanged(this);
    }
    return orElse();
  }
}

abstract class _BlueprintsChanged implements CraftingEvent {
  const factory _BlueprintsChanged(final List<FaBlueprint> blueprints) =
      _$BlueprintsChangedImpl;

  List<FaBlueprint> get blueprints;

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BlueprintsChangedImplCopyWith<_$BlueprintsChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$InventoryChangedImplCopyWith<$Res> {
  factory _$$InventoryChangedImplCopyWith(_$InventoryChangedImpl value,
          $Res Function(_$InventoryChangedImpl) then) =
      __$$InventoryChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<FaItem> items});
}

/// @nodoc
class __$$InventoryChangedImplCopyWithImpl<$Res>
    extends _$CraftingEventCopyWithImpl<$Res, _$InventoryChangedImpl>
    implements _$$InventoryChangedImplCopyWith<$Res> {
  __$$InventoryChangedImplCopyWithImpl(_$InventoryChangedImpl _value,
      $Res Function(_$InventoryChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
  }) {
    return _then(_$InventoryChangedImpl(
      null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
    ));
  }
}

/// @nodoc

class _$InventoryChangedImpl implements _InventoryChanged {
  const _$InventoryChangedImpl(final List<FaItem> items) : _items = items;

  final List<FaItem> _items;
  @override
  List<FaItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'CraftingEvent.inventoryChanged(items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryChangedImpl &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryChangedImplCopyWith<_$InventoryChangedImpl> get copyWith =>
      __$$InventoryChangedImplCopyWithImpl<_$InventoryChangedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<CreatureTrait> activeTraits)
        init,
    required TResult Function(List<FaBlueprint> blueprints) blueprintsChanged,
    required TResult Function(List<FaItem> items) inventoryChanged,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaBlueprint blueprint) craftItem,
  }) {
    return inventoryChanged(items);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<CreatureTrait> activeTraits)? init,
    TResult? Function(List<FaBlueprint> blueprints)? blueprintsChanged,
    TResult? Function(List<FaItem> items)? inventoryChanged,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaBlueprint blueprint)? craftItem,
  }) {
    return inventoryChanged?.call(items);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<CreatureTrait> activeTraits)? init,
    TResult Function(List<FaBlueprint> blueprints)? blueprintsChanged,
    TResult Function(List<FaItem> items)? inventoryChanged,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaBlueprint blueprint)? craftItem,
    required TResult orElse(),
  }) {
    if (inventoryChanged != null) {
      return inventoryChanged(items);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_BlueprintsChanged value) blueprintsChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_CraftItem value) craftItem,
  }) {
    return inventoryChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_BlueprintsChanged value)? blueprintsChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_CraftItem value)? craftItem,
  }) {
    return inventoryChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_BlueprintsChanged value)? blueprintsChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_CraftItem value)? craftItem,
    required TResult orElse(),
  }) {
    if (inventoryChanged != null) {
      return inventoryChanged(this);
    }
    return orElse();
  }
}

abstract class _InventoryChanged implements CraftingEvent {
  const factory _InventoryChanged(final List<FaItem> items) =
      _$InventoryChangedImpl;

  List<FaItem> get items;

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InventoryChangedImplCopyWith<_$InventoryChangedImpl> get copyWith =>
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
    extends _$CraftingEventCopyWithImpl<$Res, _$UserChangedImpl>
    implements _$$UserChangedImplCopyWith<$Res> {
  __$$UserChangedImplCopyWithImpl(
      _$UserChangedImpl _value, $Res Function(_$UserChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of CraftingEvent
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

  /// Create a copy of CraftingEvent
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
    return 'CraftingEvent.userChanged(user: $user)';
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

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserChangedImplCopyWith<_$UserChangedImpl> get copyWith =>
      __$$UserChangedImplCopyWithImpl<_$UserChangedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<CreatureTrait> activeTraits)
        init,
    required TResult Function(List<FaBlueprint> blueprints) blueprintsChanged,
    required TResult Function(List<FaItem> items) inventoryChanged,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaBlueprint blueprint) craftItem,
  }) {
    return userChanged(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<CreatureTrait> activeTraits)? init,
    TResult? Function(List<FaBlueprint> blueprints)? blueprintsChanged,
    TResult? Function(List<FaItem> items)? inventoryChanged,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaBlueprint blueprint)? craftItem,
  }) {
    return userChanged?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<CreatureTrait> activeTraits)? init,
    TResult Function(List<FaBlueprint> blueprints)? blueprintsChanged,
    TResult Function(List<FaItem> items)? inventoryChanged,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaBlueprint blueprint)? craftItem,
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
    required TResult Function(_BlueprintsChanged value) blueprintsChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_CraftItem value) craftItem,
  }) {
    return userChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_BlueprintsChanged value)? blueprintsChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_CraftItem value)? craftItem,
  }) {
    return userChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_BlueprintsChanged value)? blueprintsChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_CraftItem value)? craftItem,
    required TResult orElse(),
  }) {
    if (userChanged != null) {
      return userChanged(this);
    }
    return orElse();
  }
}

abstract class _UserChanged implements CraftingEvent {
  const factory _UserChanged(final FAUser user) = _$UserChangedImpl;

  FAUser get user;

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserChangedImplCopyWith<_$UserChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CraftItemImplCopyWith<$Res> {
  factory _$$CraftItemImplCopyWith(
          _$CraftItemImpl value, $Res Function(_$CraftItemImpl) then) =
      __$$CraftItemImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaBlueprint blueprint});

  $FaBlueprintCopyWith<$Res> get blueprint;
}

/// @nodoc
class __$$CraftItemImplCopyWithImpl<$Res>
    extends _$CraftingEventCopyWithImpl<$Res, _$CraftItemImpl>
    implements _$$CraftItemImplCopyWith<$Res> {
  __$$CraftItemImplCopyWithImpl(
      _$CraftItemImpl _value, $Res Function(_$CraftItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? blueprint = null,
  }) {
    return _then(_$CraftItemImpl(
      null == blueprint
          ? _value.blueprint
          : blueprint // ignore: cast_nullable_to_non_nullable
              as FaBlueprint,
    ));
  }

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaBlueprintCopyWith<$Res> get blueprint {
    return $FaBlueprintCopyWith<$Res>(_value.blueprint, (value) {
      return _then(_value.copyWith(blueprint: value));
    });
  }
}

/// @nodoc

class _$CraftItemImpl implements _CraftItem {
  const _$CraftItemImpl(this.blueprint);

  @override
  final FaBlueprint blueprint;

  @override
  String toString() {
    return 'CraftingEvent.craftItem(blueprint: $blueprint)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CraftItemImpl &&
            (identical(other.blueprint, blueprint) ||
                other.blueprint == blueprint));
  }

  @override
  int get hashCode => Object.hash(runtimeType, blueprint);

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CraftItemImplCopyWith<_$CraftItemImpl> get copyWith =>
      __$$CraftItemImplCopyWithImpl<_$CraftItemImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<CreatureTrait> activeTraits)
        init,
    required TResult Function(List<FaBlueprint> blueprints) blueprintsChanged,
    required TResult Function(List<FaItem> items) inventoryChanged,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaBlueprint blueprint) craftItem,
  }) {
    return craftItem(blueprint);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<CreatureTrait> activeTraits)? init,
    TResult? Function(List<FaBlueprint> blueprints)? blueprintsChanged,
    TResult? Function(List<FaItem> items)? inventoryChanged,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaBlueprint blueprint)? craftItem,
  }) {
    return craftItem?.call(blueprint);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<CreatureTrait> activeTraits)? init,
    TResult Function(List<FaBlueprint> blueprints)? blueprintsChanged,
    TResult Function(List<FaItem> items)? inventoryChanged,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaBlueprint blueprint)? craftItem,
    required TResult orElse(),
  }) {
    if (craftItem != null) {
      return craftItem(blueprint);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_BlueprintsChanged value) blueprintsChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_CraftItem value) craftItem,
  }) {
    return craftItem(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_BlueprintsChanged value)? blueprintsChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_CraftItem value)? craftItem,
  }) {
    return craftItem?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_BlueprintsChanged value)? blueprintsChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_CraftItem value)? craftItem,
    required TResult orElse(),
  }) {
    if (craftItem != null) {
      return craftItem(this);
    }
    return orElse();
  }
}

abstract class _CraftItem implements CraftingEvent {
  const factory _CraftItem(final FaBlueprint blueprint) = _$CraftItemImpl;

  FaBlueprint get blueprint;

  /// Create a copy of CraftingEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CraftItemImplCopyWith<_$CraftItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$CraftingState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isCraftingLoading => throw _privateConstructorUsedError;
  bool get isError => throw _privateConstructorUsedError;
  bool? get craftingSucceded => throw _privateConstructorUsedError;
  FAUser? get user => throw _privateConstructorUsedError;
  FaGameConfig? get gameConfig => throw _privateConstructorUsedError;
  List<FaBlueprint> get blueprints => throw _privateConstructorUsedError;
  List<CreatureTrait> get activeCraftingTraits =>
      throw _privateConstructorUsedError;
  List<FaItem> get inventory => throw _privateConstructorUsedError;
  double get successRateMod => throw _privateConstructorUsedError;

  /// Create a copy of CraftingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CraftingStateCopyWith<CraftingState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CraftingStateCopyWith<$Res> {
  factory $CraftingStateCopyWith(
          CraftingState value, $Res Function(CraftingState) then) =
      _$CraftingStateCopyWithImpl<$Res, CraftingState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isCraftingLoading,
      bool isError,
      bool? craftingSucceded,
      FAUser? user,
      FaGameConfig? gameConfig,
      List<FaBlueprint> blueprints,
      List<CreatureTrait> activeCraftingTraits,
      List<FaItem> inventory,
      double successRateMod});

  $FAUserCopyWith<$Res>? get user;
  $FaGameConfigCopyWith<$Res>? get gameConfig;
}

/// @nodoc
class _$CraftingStateCopyWithImpl<$Res, $Val extends CraftingState>
    implements $CraftingStateCopyWith<$Res> {
  _$CraftingStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CraftingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isCraftingLoading = null,
    Object? isError = null,
    Object? craftingSucceded = freezed,
    Object? user = freezed,
    Object? gameConfig = freezed,
    Object? blueprints = null,
    Object? activeCraftingTraits = null,
    Object? inventory = null,
    Object? successRateMod = null,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isCraftingLoading: null == isCraftingLoading
          ? _value.isCraftingLoading
          : isCraftingLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: null == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as bool,
      craftingSucceded: freezed == craftingSucceded
          ? _value.craftingSucceded
          : craftingSucceded // ignore: cast_nullable_to_non_nullable
              as bool?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as FAUser?,
      gameConfig: freezed == gameConfig
          ? _value.gameConfig
          : gameConfig // ignore: cast_nullable_to_non_nullable
              as FaGameConfig?,
      blueprints: null == blueprints
          ? _value.blueprints
          : blueprints // ignore: cast_nullable_to_non_nullable
              as List<FaBlueprint>,
      activeCraftingTraits: null == activeCraftingTraits
          ? _value.activeCraftingTraits
          : activeCraftingTraits // ignore: cast_nullable_to_non_nullable
              as List<CreatureTrait>,
      inventory: null == inventory
          ? _value.inventory
          : inventory // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
      successRateMod: null == successRateMod
          ? _value.successRateMod
          : successRateMod // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }

  /// Create a copy of CraftingState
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

  /// Create a copy of CraftingState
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
abstract class _$$CraftingStateImplCopyWith<$Res>
    implements $CraftingStateCopyWith<$Res> {
  factory _$$CraftingStateImplCopyWith(
          _$CraftingStateImpl value, $Res Function(_$CraftingStateImpl) then) =
      __$$CraftingStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isCraftingLoading,
      bool isError,
      bool? craftingSucceded,
      FAUser? user,
      FaGameConfig? gameConfig,
      List<FaBlueprint> blueprints,
      List<CreatureTrait> activeCraftingTraits,
      List<FaItem> inventory,
      double successRateMod});

  @override
  $FAUserCopyWith<$Res>? get user;
  @override
  $FaGameConfigCopyWith<$Res>? get gameConfig;
}

/// @nodoc
class __$$CraftingStateImplCopyWithImpl<$Res>
    extends _$CraftingStateCopyWithImpl<$Res, _$CraftingStateImpl>
    implements _$$CraftingStateImplCopyWith<$Res> {
  __$$CraftingStateImplCopyWithImpl(
      _$CraftingStateImpl _value, $Res Function(_$CraftingStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of CraftingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isCraftingLoading = null,
    Object? isError = null,
    Object? craftingSucceded = freezed,
    Object? user = freezed,
    Object? gameConfig = freezed,
    Object? blueprints = null,
    Object? activeCraftingTraits = null,
    Object? inventory = null,
    Object? successRateMod = null,
  }) {
    return _then(_$CraftingStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isCraftingLoading: null == isCraftingLoading
          ? _value.isCraftingLoading
          : isCraftingLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: null == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as bool,
      craftingSucceded: freezed == craftingSucceded
          ? _value.craftingSucceded
          : craftingSucceded // ignore: cast_nullable_to_non_nullable
              as bool?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as FAUser?,
      gameConfig: freezed == gameConfig
          ? _value.gameConfig
          : gameConfig // ignore: cast_nullable_to_non_nullable
              as FaGameConfig?,
      blueprints: null == blueprints
          ? _value._blueprints
          : blueprints // ignore: cast_nullable_to_non_nullable
              as List<FaBlueprint>,
      activeCraftingTraits: null == activeCraftingTraits
          ? _value._activeCraftingTraits
          : activeCraftingTraits // ignore: cast_nullable_to_non_nullable
              as List<CreatureTrait>,
      inventory: null == inventory
          ? _value._inventory
          : inventory // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
      successRateMod: null == successRateMod
          ? _value.successRateMod
          : successRateMod // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$CraftingStateImpl implements _CraftingState {
  const _$CraftingStateImpl(
      {this.isLoading = false,
      this.isCraftingLoading = false,
      this.isError = false,
      this.craftingSucceded = null,
      this.user = null,
      this.gameConfig = null,
      final List<FaBlueprint> blueprints = const <FaBlueprint>[],
      final List<CreatureTrait> activeCraftingTraits = const <CreatureTrait>[],
      final List<FaItem> inventory = const <FaItem>[],
      this.successRateMod = 0.0})
      : _blueprints = blueprints,
        _activeCraftingTraits = activeCraftingTraits,
        _inventory = inventory;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isCraftingLoading;
  @override
  @JsonKey()
  final bool isError;
  @override
  @JsonKey()
  final bool? craftingSucceded;
  @override
  @JsonKey()
  final FAUser? user;
  @override
  @JsonKey()
  final FaGameConfig? gameConfig;
  final List<FaBlueprint> _blueprints;
  @override
  @JsonKey()
  List<FaBlueprint> get blueprints {
    if (_blueprints is EqualUnmodifiableListView) return _blueprints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_blueprints);
  }

  final List<CreatureTrait> _activeCraftingTraits;
  @override
  @JsonKey()
  List<CreatureTrait> get activeCraftingTraits {
    if (_activeCraftingTraits is EqualUnmodifiableListView)
      return _activeCraftingTraits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activeCraftingTraits);
  }

  final List<FaItem> _inventory;
  @override
  @JsonKey()
  List<FaItem> get inventory {
    if (_inventory is EqualUnmodifiableListView) return _inventory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_inventory);
  }

  @override
  @JsonKey()
  final double successRateMod;

  @override
  String toString() {
    return 'CraftingState(isLoading: $isLoading, isCraftingLoading: $isCraftingLoading, isError: $isError, craftingSucceded: $craftingSucceded, user: $user, gameConfig: $gameConfig, blueprints: $blueprints, activeCraftingTraits: $activeCraftingTraits, inventory: $inventory, successRateMod: $successRateMod)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CraftingStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isCraftingLoading, isCraftingLoading) ||
                other.isCraftingLoading == isCraftingLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.craftingSucceded, craftingSucceded) ||
                other.craftingSucceded == craftingSucceded) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.gameConfig, gameConfig) ||
                other.gameConfig == gameConfig) &&
            const DeepCollectionEquality()
                .equals(other._blueprints, _blueprints) &&
            const DeepCollectionEquality()
                .equals(other._activeCraftingTraits, _activeCraftingTraits) &&
            const DeepCollectionEquality()
                .equals(other._inventory, _inventory) &&
            (identical(other.successRateMod, successRateMod) ||
                other.successRateMod == successRateMod));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isCraftingLoading,
      isError,
      craftingSucceded,
      user,
      gameConfig,
      const DeepCollectionEquality().hash(_blueprints),
      const DeepCollectionEquality().hash(_activeCraftingTraits),
      const DeepCollectionEquality().hash(_inventory),
      successRateMod);

  /// Create a copy of CraftingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CraftingStateImplCopyWith<_$CraftingStateImpl> get copyWith =>
      __$$CraftingStateImplCopyWithImpl<_$CraftingStateImpl>(this, _$identity);
}

abstract class _CraftingState implements CraftingState {
  const factory _CraftingState(
      {final bool isLoading,
      final bool isCraftingLoading,
      final bool isError,
      final bool? craftingSucceded,
      final FAUser? user,
      final FaGameConfig? gameConfig,
      final List<FaBlueprint> blueprints,
      final List<CreatureTrait> activeCraftingTraits,
      final List<FaItem> inventory,
      final double successRateMod}) = _$CraftingStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isCraftingLoading;
  @override
  bool get isError;
  @override
  bool? get craftingSucceded;
  @override
  FAUser? get user;
  @override
  FaGameConfig? get gameConfig;
  @override
  List<FaBlueprint> get blueprints;
  @override
  List<CreatureTrait> get activeCraftingTraits;
  @override
  List<FaItem> get inventory;
  @override
  double get successRateMod;

  /// Create a copy of CraftingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CraftingStateImplCopyWith<_$CraftingStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
