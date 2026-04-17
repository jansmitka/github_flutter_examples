// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'map_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MapEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            FAUser user, FaLoadout loadout, List<FaItem> inventory)
        init,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaLoadout loadout) loadoutChanged,
    required TResult Function(List<FaItem> inventory) inventoryChanged,
    required TResult Function(FaMapNode? selectedNode) setSelectedNode,
    required TResult Function(FaMapEdge? selectedEdge) setSelectedEdge,
    required TResult Function() unselect,
    required TResult Function(FaMapNode selectedNode) travelToNode,
    required TResult Function() teleportToNode,
    required TResult Function() finishTravel,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaLoadout loadout)? loadoutChanged,
    TResult? Function(List<FaItem> inventory)? inventoryChanged,
    TResult? Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult? Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult? Function()? unselect,
    TResult? Function(FaMapNode selectedNode)? travelToNode,
    TResult? Function()? teleportToNode,
    TResult? Function()? finishTravel,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaLoadout loadout)? loadoutChanged,
    TResult Function(List<FaItem> inventory)? inventoryChanged,
    TResult Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult Function()? unselect,
    TResult Function(FaMapNode selectedNode)? travelToNode,
    TResult Function()? teleportToNode,
    TResult Function()? finishTravel,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_LoadoutChanged value) loadoutChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_SetSelectedNode value) setSelectedNode,
    required TResult Function(_SetSelectedEdge value) setSelectedEdge,
    required TResult Function(_Unselect value) unselect,
    required TResult Function(_TravelToNode value) travelToNode,
    required TResult Function(_TeleportToNode value) teleportToNode,
    required TResult Function(_FinishTravel value) finishTravel,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_LoadoutChanged value)? loadoutChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_SetSelectedNode value)? setSelectedNode,
    TResult? Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult? Function(_Unselect value)? unselect,
    TResult? Function(_TravelToNode value)? travelToNode,
    TResult? Function(_TeleportToNode value)? teleportToNode,
    TResult? Function(_FinishTravel value)? finishTravel,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_LoadoutChanged value)? loadoutChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_SetSelectedNode value)? setSelectedNode,
    TResult Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult Function(_Unselect value)? unselect,
    TResult Function(_TravelToNode value)? travelToNode,
    TResult Function(_TeleportToNode value)? teleportToNode,
    TResult Function(_FinishTravel value)? finishTravel,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MapEventCopyWith<$Res> {
  factory $MapEventCopyWith(MapEvent value, $Res Function(MapEvent) then) =
      _$MapEventCopyWithImpl<$Res, MapEvent>;
}

/// @nodoc
class _$MapEventCopyWithImpl<$Res, $Val extends MapEvent>
    implements $MapEventCopyWith<$Res> {
  _$MapEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitImplCopyWith<$Res> {
  factory _$$InitImplCopyWith(
          _$InitImpl value, $Res Function(_$InitImpl) then) =
      __$$InitImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FAUser user, FaLoadout loadout, List<FaItem> inventory});

  $FAUserCopyWith<$Res> get user;
  $FaLoadoutCopyWith<$Res> get loadout;
}

/// @nodoc
class __$$InitImplCopyWithImpl<$Res>
    extends _$MapEventCopyWithImpl<$Res, _$InitImpl>
    implements _$$InitImplCopyWith<$Res> {
  __$$InitImplCopyWithImpl(_$InitImpl _value, $Res Function(_$InitImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? loadout = null,
    Object? inventory = null,
  }) {
    return _then(_$InitImpl(
      null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as FAUser,
      null == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout,
      null == inventory
          ? _value._inventory
          : inventory // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
    ));
  }

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FAUserCopyWith<$Res> get user {
    return $FAUserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value));
    });
  }

  /// Create a copy of MapEvent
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

class _$InitImpl with DiagnosticableTreeMixin implements _Init {
  const _$InitImpl(this.user, this.loadout, final List<FaItem> inventory)
      : _inventory = inventory;

  @override
  final FAUser user;
  @override
  final FaLoadout loadout;
  final List<FaItem> _inventory;
  @override
  List<FaItem> get inventory {
    if (_inventory is EqualUnmodifiableListView) return _inventory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_inventory);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MapEvent.init(user: $user, loadout: $loadout, inventory: $inventory)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MapEvent.init'))
      ..add(DiagnosticsProperty('user', user))
      ..add(DiagnosticsProperty('loadout', loadout))
      ..add(DiagnosticsProperty('inventory', inventory));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.loadout, loadout) || other.loadout == loadout) &&
            const DeepCollectionEquality()
                .equals(other._inventory, _inventory));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user, loadout,
      const DeepCollectionEquality().hash(_inventory));

  /// Create a copy of MapEvent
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
            FAUser user, FaLoadout loadout, List<FaItem> inventory)
        init,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaLoadout loadout) loadoutChanged,
    required TResult Function(List<FaItem> inventory) inventoryChanged,
    required TResult Function(FaMapNode? selectedNode) setSelectedNode,
    required TResult Function(FaMapEdge? selectedEdge) setSelectedEdge,
    required TResult Function() unselect,
    required TResult Function(FaMapNode selectedNode) travelToNode,
    required TResult Function() teleportToNode,
    required TResult Function() finishTravel,
  }) {
    return init(user, loadout, inventory);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaLoadout loadout)? loadoutChanged,
    TResult? Function(List<FaItem> inventory)? inventoryChanged,
    TResult? Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult? Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult? Function()? unselect,
    TResult? Function(FaMapNode selectedNode)? travelToNode,
    TResult? Function()? teleportToNode,
    TResult? Function()? finishTravel,
  }) {
    return init?.call(user, loadout, inventory);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaLoadout loadout)? loadoutChanged,
    TResult Function(List<FaItem> inventory)? inventoryChanged,
    TResult Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult Function()? unselect,
    TResult Function(FaMapNode selectedNode)? travelToNode,
    TResult Function()? teleportToNode,
    TResult Function()? finishTravel,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(user, loadout, inventory);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_LoadoutChanged value) loadoutChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_SetSelectedNode value) setSelectedNode,
    required TResult Function(_SetSelectedEdge value) setSelectedEdge,
    required TResult Function(_Unselect value) unselect,
    required TResult Function(_TravelToNode value) travelToNode,
    required TResult Function(_TeleportToNode value) teleportToNode,
    required TResult Function(_FinishTravel value) finishTravel,
  }) {
    return init(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_LoadoutChanged value)? loadoutChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_SetSelectedNode value)? setSelectedNode,
    TResult? Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult? Function(_Unselect value)? unselect,
    TResult? Function(_TravelToNode value)? travelToNode,
    TResult? Function(_TeleportToNode value)? teleportToNode,
    TResult? Function(_FinishTravel value)? finishTravel,
  }) {
    return init?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_LoadoutChanged value)? loadoutChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_SetSelectedNode value)? setSelectedNode,
    TResult Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult Function(_Unselect value)? unselect,
    TResult Function(_TravelToNode value)? travelToNode,
    TResult Function(_TeleportToNode value)? teleportToNode,
    TResult Function(_FinishTravel value)? finishTravel,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(this);
    }
    return orElse();
  }
}

abstract class _Init implements MapEvent {
  const factory _Init(final FAUser user, final FaLoadout loadout,
      final List<FaItem> inventory) = _$InitImpl;

  FAUser get user;
  FaLoadout get loadout;
  List<FaItem> get inventory;

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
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
    extends _$MapEventCopyWithImpl<$Res, _$UserChangedImpl>
    implements _$$UserChangedImplCopyWith<$Res> {
  __$$UserChangedImplCopyWithImpl(
      _$UserChangedImpl _value, $Res Function(_$UserChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapEvent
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

  /// Create a copy of MapEvent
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

class _$UserChangedImpl with DiagnosticableTreeMixin implements _UserChanged {
  const _$UserChangedImpl(this.user);

  @override
  final FAUser user;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MapEvent.userChanged(user: $user)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MapEvent.userChanged'))
      ..add(DiagnosticsProperty('user', user));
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

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserChangedImplCopyWith<_$UserChangedImpl> get copyWith =>
      __$$UserChangedImplCopyWithImpl<_$UserChangedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            FAUser user, FaLoadout loadout, List<FaItem> inventory)
        init,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaLoadout loadout) loadoutChanged,
    required TResult Function(List<FaItem> inventory) inventoryChanged,
    required TResult Function(FaMapNode? selectedNode) setSelectedNode,
    required TResult Function(FaMapEdge? selectedEdge) setSelectedEdge,
    required TResult Function() unselect,
    required TResult Function(FaMapNode selectedNode) travelToNode,
    required TResult Function() teleportToNode,
    required TResult Function() finishTravel,
  }) {
    return userChanged(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaLoadout loadout)? loadoutChanged,
    TResult? Function(List<FaItem> inventory)? inventoryChanged,
    TResult? Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult? Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult? Function()? unselect,
    TResult? Function(FaMapNode selectedNode)? travelToNode,
    TResult? Function()? teleportToNode,
    TResult? Function()? finishTravel,
  }) {
    return userChanged?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaLoadout loadout)? loadoutChanged,
    TResult Function(List<FaItem> inventory)? inventoryChanged,
    TResult Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult Function()? unselect,
    TResult Function(FaMapNode selectedNode)? travelToNode,
    TResult Function()? teleportToNode,
    TResult Function()? finishTravel,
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
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_LoadoutChanged value) loadoutChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_SetSelectedNode value) setSelectedNode,
    required TResult Function(_SetSelectedEdge value) setSelectedEdge,
    required TResult Function(_Unselect value) unselect,
    required TResult Function(_TravelToNode value) travelToNode,
    required TResult Function(_TeleportToNode value) teleportToNode,
    required TResult Function(_FinishTravel value) finishTravel,
  }) {
    return userChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_LoadoutChanged value)? loadoutChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_SetSelectedNode value)? setSelectedNode,
    TResult? Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult? Function(_Unselect value)? unselect,
    TResult? Function(_TravelToNode value)? travelToNode,
    TResult? Function(_TeleportToNode value)? teleportToNode,
    TResult? Function(_FinishTravel value)? finishTravel,
  }) {
    return userChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_LoadoutChanged value)? loadoutChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_SetSelectedNode value)? setSelectedNode,
    TResult Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult Function(_Unselect value)? unselect,
    TResult Function(_TravelToNode value)? travelToNode,
    TResult Function(_TeleportToNode value)? teleportToNode,
    TResult Function(_FinishTravel value)? finishTravel,
    required TResult orElse(),
  }) {
    if (userChanged != null) {
      return userChanged(this);
    }
    return orElse();
  }
}

abstract class _UserChanged implements MapEvent {
  const factory _UserChanged(final FAUser user) = _$UserChangedImpl;

  FAUser get user;

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserChangedImplCopyWith<_$UserChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadoutChangedImplCopyWith<$Res> {
  factory _$$LoadoutChangedImplCopyWith(_$LoadoutChangedImpl value,
          $Res Function(_$LoadoutChangedImpl) then) =
      __$$LoadoutChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaLoadout loadout});

  $FaLoadoutCopyWith<$Res> get loadout;
}

/// @nodoc
class __$$LoadoutChangedImplCopyWithImpl<$Res>
    extends _$MapEventCopyWithImpl<$Res, _$LoadoutChangedImpl>
    implements _$$LoadoutChangedImplCopyWith<$Res> {
  __$$LoadoutChangedImplCopyWithImpl(
      _$LoadoutChangedImpl _value, $Res Function(_$LoadoutChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loadout = null,
  }) {
    return _then(_$LoadoutChangedImpl(
      null == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout,
    ));
  }

  /// Create a copy of MapEvent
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

class _$LoadoutChangedImpl
    with DiagnosticableTreeMixin
    implements _LoadoutChanged {
  const _$LoadoutChangedImpl(this.loadout);

  @override
  final FaLoadout loadout;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MapEvent.loadoutChanged(loadout: $loadout)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MapEvent.loadoutChanged'))
      ..add(DiagnosticsProperty('loadout', loadout));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadoutChangedImpl &&
            (identical(other.loadout, loadout) || other.loadout == loadout));
  }

  @override
  int get hashCode => Object.hash(runtimeType, loadout);

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadoutChangedImplCopyWith<_$LoadoutChangedImpl> get copyWith =>
      __$$LoadoutChangedImplCopyWithImpl<_$LoadoutChangedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            FAUser user, FaLoadout loadout, List<FaItem> inventory)
        init,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaLoadout loadout) loadoutChanged,
    required TResult Function(List<FaItem> inventory) inventoryChanged,
    required TResult Function(FaMapNode? selectedNode) setSelectedNode,
    required TResult Function(FaMapEdge? selectedEdge) setSelectedEdge,
    required TResult Function() unselect,
    required TResult Function(FaMapNode selectedNode) travelToNode,
    required TResult Function() teleportToNode,
    required TResult Function() finishTravel,
  }) {
    return loadoutChanged(loadout);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaLoadout loadout)? loadoutChanged,
    TResult? Function(List<FaItem> inventory)? inventoryChanged,
    TResult? Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult? Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult? Function()? unselect,
    TResult? Function(FaMapNode selectedNode)? travelToNode,
    TResult? Function()? teleportToNode,
    TResult? Function()? finishTravel,
  }) {
    return loadoutChanged?.call(loadout);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaLoadout loadout)? loadoutChanged,
    TResult Function(List<FaItem> inventory)? inventoryChanged,
    TResult Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult Function()? unselect,
    TResult Function(FaMapNode selectedNode)? travelToNode,
    TResult Function()? teleportToNode,
    TResult Function()? finishTravel,
    required TResult orElse(),
  }) {
    if (loadoutChanged != null) {
      return loadoutChanged(loadout);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_LoadoutChanged value) loadoutChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_SetSelectedNode value) setSelectedNode,
    required TResult Function(_SetSelectedEdge value) setSelectedEdge,
    required TResult Function(_Unselect value) unselect,
    required TResult Function(_TravelToNode value) travelToNode,
    required TResult Function(_TeleportToNode value) teleportToNode,
    required TResult Function(_FinishTravel value) finishTravel,
  }) {
    return loadoutChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_LoadoutChanged value)? loadoutChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_SetSelectedNode value)? setSelectedNode,
    TResult? Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult? Function(_Unselect value)? unselect,
    TResult? Function(_TravelToNode value)? travelToNode,
    TResult? Function(_TeleportToNode value)? teleportToNode,
    TResult? Function(_FinishTravel value)? finishTravel,
  }) {
    return loadoutChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_LoadoutChanged value)? loadoutChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_SetSelectedNode value)? setSelectedNode,
    TResult Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult Function(_Unselect value)? unselect,
    TResult Function(_TravelToNode value)? travelToNode,
    TResult Function(_TeleportToNode value)? teleportToNode,
    TResult Function(_FinishTravel value)? finishTravel,
    required TResult orElse(),
  }) {
    if (loadoutChanged != null) {
      return loadoutChanged(this);
    }
    return orElse();
  }
}

abstract class _LoadoutChanged implements MapEvent {
  const factory _LoadoutChanged(final FaLoadout loadout) = _$LoadoutChangedImpl;

  FaLoadout get loadout;

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadoutChangedImplCopyWith<_$LoadoutChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$InventoryChangedImplCopyWith<$Res> {
  factory _$$InventoryChangedImplCopyWith(_$InventoryChangedImpl value,
          $Res Function(_$InventoryChangedImpl) then) =
      __$$InventoryChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<FaItem> inventory});
}

/// @nodoc
class __$$InventoryChangedImplCopyWithImpl<$Res>
    extends _$MapEventCopyWithImpl<$Res, _$InventoryChangedImpl>
    implements _$$InventoryChangedImplCopyWith<$Res> {
  __$$InventoryChangedImplCopyWithImpl(_$InventoryChangedImpl _value,
      $Res Function(_$InventoryChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inventory = null,
  }) {
    return _then(_$InventoryChangedImpl(
      null == inventory
          ? _value._inventory
          : inventory // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
    ));
  }
}

/// @nodoc

class _$InventoryChangedImpl
    with DiagnosticableTreeMixin
    implements _InventoryChanged {
  const _$InventoryChangedImpl(final List<FaItem> inventory)
      : _inventory = inventory;

  final List<FaItem> _inventory;
  @override
  List<FaItem> get inventory {
    if (_inventory is EqualUnmodifiableListView) return _inventory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_inventory);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MapEvent.inventoryChanged(inventory: $inventory)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MapEvent.inventoryChanged'))
      ..add(DiagnosticsProperty('inventory', inventory));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryChangedImpl &&
            const DeepCollectionEquality()
                .equals(other._inventory, _inventory));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_inventory));

  /// Create a copy of MapEvent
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
    required TResult Function(
            FAUser user, FaLoadout loadout, List<FaItem> inventory)
        init,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaLoadout loadout) loadoutChanged,
    required TResult Function(List<FaItem> inventory) inventoryChanged,
    required TResult Function(FaMapNode? selectedNode) setSelectedNode,
    required TResult Function(FaMapEdge? selectedEdge) setSelectedEdge,
    required TResult Function() unselect,
    required TResult Function(FaMapNode selectedNode) travelToNode,
    required TResult Function() teleportToNode,
    required TResult Function() finishTravel,
  }) {
    return inventoryChanged(inventory);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaLoadout loadout)? loadoutChanged,
    TResult? Function(List<FaItem> inventory)? inventoryChanged,
    TResult? Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult? Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult? Function()? unselect,
    TResult? Function(FaMapNode selectedNode)? travelToNode,
    TResult? Function()? teleportToNode,
    TResult? Function()? finishTravel,
  }) {
    return inventoryChanged?.call(inventory);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaLoadout loadout)? loadoutChanged,
    TResult Function(List<FaItem> inventory)? inventoryChanged,
    TResult Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult Function()? unselect,
    TResult Function(FaMapNode selectedNode)? travelToNode,
    TResult Function()? teleportToNode,
    TResult Function()? finishTravel,
    required TResult orElse(),
  }) {
    if (inventoryChanged != null) {
      return inventoryChanged(inventory);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_LoadoutChanged value) loadoutChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_SetSelectedNode value) setSelectedNode,
    required TResult Function(_SetSelectedEdge value) setSelectedEdge,
    required TResult Function(_Unselect value) unselect,
    required TResult Function(_TravelToNode value) travelToNode,
    required TResult Function(_TeleportToNode value) teleportToNode,
    required TResult Function(_FinishTravel value) finishTravel,
  }) {
    return inventoryChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_LoadoutChanged value)? loadoutChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_SetSelectedNode value)? setSelectedNode,
    TResult? Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult? Function(_Unselect value)? unselect,
    TResult? Function(_TravelToNode value)? travelToNode,
    TResult? Function(_TeleportToNode value)? teleportToNode,
    TResult? Function(_FinishTravel value)? finishTravel,
  }) {
    return inventoryChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_LoadoutChanged value)? loadoutChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_SetSelectedNode value)? setSelectedNode,
    TResult Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult Function(_Unselect value)? unselect,
    TResult Function(_TravelToNode value)? travelToNode,
    TResult Function(_TeleportToNode value)? teleportToNode,
    TResult Function(_FinishTravel value)? finishTravel,
    required TResult orElse(),
  }) {
    if (inventoryChanged != null) {
      return inventoryChanged(this);
    }
    return orElse();
  }
}

abstract class _InventoryChanged implements MapEvent {
  const factory _InventoryChanged(final List<FaItem> inventory) =
      _$InventoryChangedImpl;

  List<FaItem> get inventory;

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InventoryChangedImplCopyWith<_$InventoryChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SetSelectedNodeImplCopyWith<$Res> {
  factory _$$SetSelectedNodeImplCopyWith(_$SetSelectedNodeImpl value,
          $Res Function(_$SetSelectedNodeImpl) then) =
      __$$SetSelectedNodeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaMapNode? selectedNode});

  $FaMapNodeCopyWith<$Res>? get selectedNode;
}

/// @nodoc
class __$$SetSelectedNodeImplCopyWithImpl<$Res>
    extends _$MapEventCopyWithImpl<$Res, _$SetSelectedNodeImpl>
    implements _$$SetSelectedNodeImplCopyWith<$Res> {
  __$$SetSelectedNodeImplCopyWithImpl(
      _$SetSelectedNodeImpl _value, $Res Function(_$SetSelectedNodeImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedNode = freezed,
  }) {
    return _then(_$SetSelectedNodeImpl(
      freezed == selectedNode
          ? _value.selectedNode
          : selectedNode // ignore: cast_nullable_to_non_nullable
              as FaMapNode?,
    ));
  }

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaMapNodeCopyWith<$Res>? get selectedNode {
    if (_value.selectedNode == null) {
      return null;
    }

    return $FaMapNodeCopyWith<$Res>(_value.selectedNode!, (value) {
      return _then(_value.copyWith(selectedNode: value));
    });
  }
}

/// @nodoc

class _$SetSelectedNodeImpl
    with DiagnosticableTreeMixin
    implements _SetSelectedNode {
  const _$SetSelectedNodeImpl(this.selectedNode);

  @override
  final FaMapNode? selectedNode;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MapEvent.setSelectedNode(selectedNode: $selectedNode)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MapEvent.setSelectedNode'))
      ..add(DiagnosticsProperty('selectedNode', selectedNode));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetSelectedNodeImpl &&
            (identical(other.selectedNode, selectedNode) ||
                other.selectedNode == selectedNode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, selectedNode);

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetSelectedNodeImplCopyWith<_$SetSelectedNodeImpl> get copyWith =>
      __$$SetSelectedNodeImplCopyWithImpl<_$SetSelectedNodeImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            FAUser user, FaLoadout loadout, List<FaItem> inventory)
        init,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaLoadout loadout) loadoutChanged,
    required TResult Function(List<FaItem> inventory) inventoryChanged,
    required TResult Function(FaMapNode? selectedNode) setSelectedNode,
    required TResult Function(FaMapEdge? selectedEdge) setSelectedEdge,
    required TResult Function() unselect,
    required TResult Function(FaMapNode selectedNode) travelToNode,
    required TResult Function() teleportToNode,
    required TResult Function() finishTravel,
  }) {
    return setSelectedNode(selectedNode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaLoadout loadout)? loadoutChanged,
    TResult? Function(List<FaItem> inventory)? inventoryChanged,
    TResult? Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult? Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult? Function()? unselect,
    TResult? Function(FaMapNode selectedNode)? travelToNode,
    TResult? Function()? teleportToNode,
    TResult? Function()? finishTravel,
  }) {
    return setSelectedNode?.call(selectedNode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaLoadout loadout)? loadoutChanged,
    TResult Function(List<FaItem> inventory)? inventoryChanged,
    TResult Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult Function()? unselect,
    TResult Function(FaMapNode selectedNode)? travelToNode,
    TResult Function()? teleportToNode,
    TResult Function()? finishTravel,
    required TResult orElse(),
  }) {
    if (setSelectedNode != null) {
      return setSelectedNode(selectedNode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_LoadoutChanged value) loadoutChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_SetSelectedNode value) setSelectedNode,
    required TResult Function(_SetSelectedEdge value) setSelectedEdge,
    required TResult Function(_Unselect value) unselect,
    required TResult Function(_TravelToNode value) travelToNode,
    required TResult Function(_TeleportToNode value) teleportToNode,
    required TResult Function(_FinishTravel value) finishTravel,
  }) {
    return setSelectedNode(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_LoadoutChanged value)? loadoutChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_SetSelectedNode value)? setSelectedNode,
    TResult? Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult? Function(_Unselect value)? unselect,
    TResult? Function(_TravelToNode value)? travelToNode,
    TResult? Function(_TeleportToNode value)? teleportToNode,
    TResult? Function(_FinishTravel value)? finishTravel,
  }) {
    return setSelectedNode?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_LoadoutChanged value)? loadoutChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_SetSelectedNode value)? setSelectedNode,
    TResult Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult Function(_Unselect value)? unselect,
    TResult Function(_TravelToNode value)? travelToNode,
    TResult Function(_TeleportToNode value)? teleportToNode,
    TResult Function(_FinishTravel value)? finishTravel,
    required TResult orElse(),
  }) {
    if (setSelectedNode != null) {
      return setSelectedNode(this);
    }
    return orElse();
  }
}

abstract class _SetSelectedNode implements MapEvent {
  const factory _SetSelectedNode(final FaMapNode? selectedNode) =
      _$SetSelectedNodeImpl;

  FaMapNode? get selectedNode;

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetSelectedNodeImplCopyWith<_$SetSelectedNodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SetSelectedEdgeImplCopyWith<$Res> {
  factory _$$SetSelectedEdgeImplCopyWith(_$SetSelectedEdgeImpl value,
          $Res Function(_$SetSelectedEdgeImpl) then) =
      __$$SetSelectedEdgeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaMapEdge? selectedEdge});

  $FaMapEdgeCopyWith<$Res>? get selectedEdge;
}

/// @nodoc
class __$$SetSelectedEdgeImplCopyWithImpl<$Res>
    extends _$MapEventCopyWithImpl<$Res, _$SetSelectedEdgeImpl>
    implements _$$SetSelectedEdgeImplCopyWith<$Res> {
  __$$SetSelectedEdgeImplCopyWithImpl(
      _$SetSelectedEdgeImpl _value, $Res Function(_$SetSelectedEdgeImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedEdge = freezed,
  }) {
    return _then(_$SetSelectedEdgeImpl(
      freezed == selectedEdge
          ? _value.selectedEdge
          : selectedEdge // ignore: cast_nullable_to_non_nullable
              as FaMapEdge?,
    ));
  }

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaMapEdgeCopyWith<$Res>? get selectedEdge {
    if (_value.selectedEdge == null) {
      return null;
    }

    return $FaMapEdgeCopyWith<$Res>(_value.selectedEdge!, (value) {
      return _then(_value.copyWith(selectedEdge: value));
    });
  }
}

/// @nodoc

class _$SetSelectedEdgeImpl
    with DiagnosticableTreeMixin
    implements _SetSelectedEdge {
  const _$SetSelectedEdgeImpl(this.selectedEdge);

  @override
  final FaMapEdge? selectedEdge;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MapEvent.setSelectedEdge(selectedEdge: $selectedEdge)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MapEvent.setSelectedEdge'))
      ..add(DiagnosticsProperty('selectedEdge', selectedEdge));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetSelectedEdgeImpl &&
            (identical(other.selectedEdge, selectedEdge) ||
                other.selectedEdge == selectedEdge));
  }

  @override
  int get hashCode => Object.hash(runtimeType, selectedEdge);

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetSelectedEdgeImplCopyWith<_$SetSelectedEdgeImpl> get copyWith =>
      __$$SetSelectedEdgeImplCopyWithImpl<_$SetSelectedEdgeImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            FAUser user, FaLoadout loadout, List<FaItem> inventory)
        init,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaLoadout loadout) loadoutChanged,
    required TResult Function(List<FaItem> inventory) inventoryChanged,
    required TResult Function(FaMapNode? selectedNode) setSelectedNode,
    required TResult Function(FaMapEdge? selectedEdge) setSelectedEdge,
    required TResult Function() unselect,
    required TResult Function(FaMapNode selectedNode) travelToNode,
    required TResult Function() teleportToNode,
    required TResult Function() finishTravel,
  }) {
    return setSelectedEdge(selectedEdge);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaLoadout loadout)? loadoutChanged,
    TResult? Function(List<FaItem> inventory)? inventoryChanged,
    TResult? Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult? Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult? Function()? unselect,
    TResult? Function(FaMapNode selectedNode)? travelToNode,
    TResult? Function()? teleportToNode,
    TResult? Function()? finishTravel,
  }) {
    return setSelectedEdge?.call(selectedEdge);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaLoadout loadout)? loadoutChanged,
    TResult Function(List<FaItem> inventory)? inventoryChanged,
    TResult Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult Function()? unselect,
    TResult Function(FaMapNode selectedNode)? travelToNode,
    TResult Function()? teleportToNode,
    TResult Function()? finishTravel,
    required TResult orElse(),
  }) {
    if (setSelectedEdge != null) {
      return setSelectedEdge(selectedEdge);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_LoadoutChanged value) loadoutChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_SetSelectedNode value) setSelectedNode,
    required TResult Function(_SetSelectedEdge value) setSelectedEdge,
    required TResult Function(_Unselect value) unselect,
    required TResult Function(_TravelToNode value) travelToNode,
    required TResult Function(_TeleportToNode value) teleportToNode,
    required TResult Function(_FinishTravel value) finishTravel,
  }) {
    return setSelectedEdge(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_LoadoutChanged value)? loadoutChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_SetSelectedNode value)? setSelectedNode,
    TResult? Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult? Function(_Unselect value)? unselect,
    TResult? Function(_TravelToNode value)? travelToNode,
    TResult? Function(_TeleportToNode value)? teleportToNode,
    TResult? Function(_FinishTravel value)? finishTravel,
  }) {
    return setSelectedEdge?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_LoadoutChanged value)? loadoutChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_SetSelectedNode value)? setSelectedNode,
    TResult Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult Function(_Unselect value)? unselect,
    TResult Function(_TravelToNode value)? travelToNode,
    TResult Function(_TeleportToNode value)? teleportToNode,
    TResult Function(_FinishTravel value)? finishTravel,
    required TResult orElse(),
  }) {
    if (setSelectedEdge != null) {
      return setSelectedEdge(this);
    }
    return orElse();
  }
}

abstract class _SetSelectedEdge implements MapEvent {
  const factory _SetSelectedEdge(final FaMapEdge? selectedEdge) =
      _$SetSelectedEdgeImpl;

  FaMapEdge? get selectedEdge;

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetSelectedEdgeImplCopyWith<_$SetSelectedEdgeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnselectImplCopyWith<$Res> {
  factory _$$UnselectImplCopyWith(
          _$UnselectImpl value, $Res Function(_$UnselectImpl) then) =
      __$$UnselectImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$UnselectImplCopyWithImpl<$Res>
    extends _$MapEventCopyWithImpl<$Res, _$UnselectImpl>
    implements _$$UnselectImplCopyWith<$Res> {
  __$$UnselectImplCopyWithImpl(
      _$UnselectImpl _value, $Res Function(_$UnselectImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$UnselectImpl with DiagnosticableTreeMixin implements _Unselect {
  const _$UnselectImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MapEvent.unselect()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'MapEvent.unselect'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$UnselectImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            FAUser user, FaLoadout loadout, List<FaItem> inventory)
        init,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaLoadout loadout) loadoutChanged,
    required TResult Function(List<FaItem> inventory) inventoryChanged,
    required TResult Function(FaMapNode? selectedNode) setSelectedNode,
    required TResult Function(FaMapEdge? selectedEdge) setSelectedEdge,
    required TResult Function() unselect,
    required TResult Function(FaMapNode selectedNode) travelToNode,
    required TResult Function() teleportToNode,
    required TResult Function() finishTravel,
  }) {
    return unselect();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaLoadout loadout)? loadoutChanged,
    TResult? Function(List<FaItem> inventory)? inventoryChanged,
    TResult? Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult? Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult? Function()? unselect,
    TResult? Function(FaMapNode selectedNode)? travelToNode,
    TResult? Function()? teleportToNode,
    TResult? Function()? finishTravel,
  }) {
    return unselect?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaLoadout loadout)? loadoutChanged,
    TResult Function(List<FaItem> inventory)? inventoryChanged,
    TResult Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult Function()? unselect,
    TResult Function(FaMapNode selectedNode)? travelToNode,
    TResult Function()? teleportToNode,
    TResult Function()? finishTravel,
    required TResult orElse(),
  }) {
    if (unselect != null) {
      return unselect();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_LoadoutChanged value) loadoutChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_SetSelectedNode value) setSelectedNode,
    required TResult Function(_SetSelectedEdge value) setSelectedEdge,
    required TResult Function(_Unselect value) unselect,
    required TResult Function(_TravelToNode value) travelToNode,
    required TResult Function(_TeleportToNode value) teleportToNode,
    required TResult Function(_FinishTravel value) finishTravel,
  }) {
    return unselect(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_LoadoutChanged value)? loadoutChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_SetSelectedNode value)? setSelectedNode,
    TResult? Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult? Function(_Unselect value)? unselect,
    TResult? Function(_TravelToNode value)? travelToNode,
    TResult? Function(_TeleportToNode value)? teleportToNode,
    TResult? Function(_FinishTravel value)? finishTravel,
  }) {
    return unselect?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_LoadoutChanged value)? loadoutChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_SetSelectedNode value)? setSelectedNode,
    TResult Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult Function(_Unselect value)? unselect,
    TResult Function(_TravelToNode value)? travelToNode,
    TResult Function(_TeleportToNode value)? teleportToNode,
    TResult Function(_FinishTravel value)? finishTravel,
    required TResult orElse(),
  }) {
    if (unselect != null) {
      return unselect(this);
    }
    return orElse();
  }
}

abstract class _Unselect implements MapEvent {
  const factory _Unselect() = _$UnselectImpl;
}

/// @nodoc
abstract class _$$TravelToNodeImplCopyWith<$Res> {
  factory _$$TravelToNodeImplCopyWith(
          _$TravelToNodeImpl value, $Res Function(_$TravelToNodeImpl) then) =
      __$$TravelToNodeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaMapNode selectedNode});

  $FaMapNodeCopyWith<$Res> get selectedNode;
}

/// @nodoc
class __$$TravelToNodeImplCopyWithImpl<$Res>
    extends _$MapEventCopyWithImpl<$Res, _$TravelToNodeImpl>
    implements _$$TravelToNodeImplCopyWith<$Res> {
  __$$TravelToNodeImplCopyWithImpl(
      _$TravelToNodeImpl _value, $Res Function(_$TravelToNodeImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedNode = null,
  }) {
    return _then(_$TravelToNodeImpl(
      null == selectedNode
          ? _value.selectedNode
          : selectedNode // ignore: cast_nullable_to_non_nullable
              as FaMapNode,
    ));
  }

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaMapNodeCopyWith<$Res> get selectedNode {
    return $FaMapNodeCopyWith<$Res>(_value.selectedNode, (value) {
      return _then(_value.copyWith(selectedNode: value));
    });
  }
}

/// @nodoc

class _$TravelToNodeImpl with DiagnosticableTreeMixin implements _TravelToNode {
  const _$TravelToNodeImpl(this.selectedNode);

  @override
  final FaMapNode selectedNode;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MapEvent.travelToNode(selectedNode: $selectedNode)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MapEvent.travelToNode'))
      ..add(DiagnosticsProperty('selectedNode', selectedNode));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TravelToNodeImpl &&
            (identical(other.selectedNode, selectedNode) ||
                other.selectedNode == selectedNode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, selectedNode);

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TravelToNodeImplCopyWith<_$TravelToNodeImpl> get copyWith =>
      __$$TravelToNodeImplCopyWithImpl<_$TravelToNodeImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            FAUser user, FaLoadout loadout, List<FaItem> inventory)
        init,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaLoadout loadout) loadoutChanged,
    required TResult Function(List<FaItem> inventory) inventoryChanged,
    required TResult Function(FaMapNode? selectedNode) setSelectedNode,
    required TResult Function(FaMapEdge? selectedEdge) setSelectedEdge,
    required TResult Function() unselect,
    required TResult Function(FaMapNode selectedNode) travelToNode,
    required TResult Function() teleportToNode,
    required TResult Function() finishTravel,
  }) {
    return travelToNode(selectedNode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaLoadout loadout)? loadoutChanged,
    TResult? Function(List<FaItem> inventory)? inventoryChanged,
    TResult? Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult? Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult? Function()? unselect,
    TResult? Function(FaMapNode selectedNode)? travelToNode,
    TResult? Function()? teleportToNode,
    TResult? Function()? finishTravel,
  }) {
    return travelToNode?.call(selectedNode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaLoadout loadout)? loadoutChanged,
    TResult Function(List<FaItem> inventory)? inventoryChanged,
    TResult Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult Function()? unselect,
    TResult Function(FaMapNode selectedNode)? travelToNode,
    TResult Function()? teleportToNode,
    TResult Function()? finishTravel,
    required TResult orElse(),
  }) {
    if (travelToNode != null) {
      return travelToNode(selectedNode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_LoadoutChanged value) loadoutChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_SetSelectedNode value) setSelectedNode,
    required TResult Function(_SetSelectedEdge value) setSelectedEdge,
    required TResult Function(_Unselect value) unselect,
    required TResult Function(_TravelToNode value) travelToNode,
    required TResult Function(_TeleportToNode value) teleportToNode,
    required TResult Function(_FinishTravel value) finishTravel,
  }) {
    return travelToNode(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_LoadoutChanged value)? loadoutChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_SetSelectedNode value)? setSelectedNode,
    TResult? Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult? Function(_Unselect value)? unselect,
    TResult? Function(_TravelToNode value)? travelToNode,
    TResult? Function(_TeleportToNode value)? teleportToNode,
    TResult? Function(_FinishTravel value)? finishTravel,
  }) {
    return travelToNode?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_LoadoutChanged value)? loadoutChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_SetSelectedNode value)? setSelectedNode,
    TResult Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult Function(_Unselect value)? unselect,
    TResult Function(_TravelToNode value)? travelToNode,
    TResult Function(_TeleportToNode value)? teleportToNode,
    TResult Function(_FinishTravel value)? finishTravel,
    required TResult orElse(),
  }) {
    if (travelToNode != null) {
      return travelToNode(this);
    }
    return orElse();
  }
}

abstract class _TravelToNode implements MapEvent {
  const factory _TravelToNode(final FaMapNode selectedNode) =
      _$TravelToNodeImpl;

  FaMapNode get selectedNode;

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TravelToNodeImplCopyWith<_$TravelToNodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TeleportToNodeImplCopyWith<$Res> {
  factory _$$TeleportToNodeImplCopyWith(_$TeleportToNodeImpl value,
          $Res Function(_$TeleportToNodeImpl) then) =
      __$$TeleportToNodeImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TeleportToNodeImplCopyWithImpl<$Res>
    extends _$MapEventCopyWithImpl<$Res, _$TeleportToNodeImpl>
    implements _$$TeleportToNodeImplCopyWith<$Res> {
  __$$TeleportToNodeImplCopyWithImpl(
      _$TeleportToNodeImpl _value, $Res Function(_$TeleportToNodeImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TeleportToNodeImpl
    with DiagnosticableTreeMixin
    implements _TeleportToNode {
  const _$TeleportToNodeImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MapEvent.teleportToNode()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'MapEvent.teleportToNode'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$TeleportToNodeImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            FAUser user, FaLoadout loadout, List<FaItem> inventory)
        init,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaLoadout loadout) loadoutChanged,
    required TResult Function(List<FaItem> inventory) inventoryChanged,
    required TResult Function(FaMapNode? selectedNode) setSelectedNode,
    required TResult Function(FaMapEdge? selectedEdge) setSelectedEdge,
    required TResult Function() unselect,
    required TResult Function(FaMapNode selectedNode) travelToNode,
    required TResult Function() teleportToNode,
    required TResult Function() finishTravel,
  }) {
    return teleportToNode();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaLoadout loadout)? loadoutChanged,
    TResult? Function(List<FaItem> inventory)? inventoryChanged,
    TResult? Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult? Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult? Function()? unselect,
    TResult? Function(FaMapNode selectedNode)? travelToNode,
    TResult? Function()? teleportToNode,
    TResult? Function()? finishTravel,
  }) {
    return teleportToNode?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaLoadout loadout)? loadoutChanged,
    TResult Function(List<FaItem> inventory)? inventoryChanged,
    TResult Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult Function()? unselect,
    TResult Function(FaMapNode selectedNode)? travelToNode,
    TResult Function()? teleportToNode,
    TResult Function()? finishTravel,
    required TResult orElse(),
  }) {
    if (teleportToNode != null) {
      return teleportToNode();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_LoadoutChanged value) loadoutChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_SetSelectedNode value) setSelectedNode,
    required TResult Function(_SetSelectedEdge value) setSelectedEdge,
    required TResult Function(_Unselect value) unselect,
    required TResult Function(_TravelToNode value) travelToNode,
    required TResult Function(_TeleportToNode value) teleportToNode,
    required TResult Function(_FinishTravel value) finishTravel,
  }) {
    return teleportToNode(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_LoadoutChanged value)? loadoutChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_SetSelectedNode value)? setSelectedNode,
    TResult? Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult? Function(_Unselect value)? unselect,
    TResult? Function(_TravelToNode value)? travelToNode,
    TResult? Function(_TeleportToNode value)? teleportToNode,
    TResult? Function(_FinishTravel value)? finishTravel,
  }) {
    return teleportToNode?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_LoadoutChanged value)? loadoutChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_SetSelectedNode value)? setSelectedNode,
    TResult Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult Function(_Unselect value)? unselect,
    TResult Function(_TravelToNode value)? travelToNode,
    TResult Function(_TeleportToNode value)? teleportToNode,
    TResult Function(_FinishTravel value)? finishTravel,
    required TResult orElse(),
  }) {
    if (teleportToNode != null) {
      return teleportToNode(this);
    }
    return orElse();
  }
}

abstract class _TeleportToNode implements MapEvent {
  const factory _TeleportToNode() = _$TeleportToNodeImpl;
}

/// @nodoc
abstract class _$$FinishTravelImplCopyWith<$Res> {
  factory _$$FinishTravelImplCopyWith(
          _$FinishTravelImpl value, $Res Function(_$FinishTravelImpl) then) =
      __$$FinishTravelImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FinishTravelImplCopyWithImpl<$Res>
    extends _$MapEventCopyWithImpl<$Res, _$FinishTravelImpl>
    implements _$$FinishTravelImplCopyWith<$Res> {
  __$$FinishTravelImplCopyWithImpl(
      _$FinishTravelImpl _value, $Res Function(_$FinishTravelImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$FinishTravelImpl with DiagnosticableTreeMixin implements _FinishTravel {
  const _$FinishTravelImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MapEvent.finishTravel()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'MapEvent.finishTravel'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$FinishTravelImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            FAUser user, FaLoadout loadout, List<FaItem> inventory)
        init,
    required TResult Function(FAUser user) userChanged,
    required TResult Function(FaLoadout loadout) loadoutChanged,
    required TResult Function(List<FaItem> inventory) inventoryChanged,
    required TResult Function(FaMapNode? selectedNode) setSelectedNode,
    required TResult Function(FaMapEdge? selectedEdge) setSelectedEdge,
    required TResult Function() unselect,
    required TResult Function(FaMapNode selectedNode) travelToNode,
    required TResult Function() teleportToNode,
    required TResult Function() finishTravel,
  }) {
    return finishTravel();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult? Function(FAUser user)? userChanged,
    TResult? Function(FaLoadout loadout)? loadoutChanged,
    TResult? Function(List<FaItem> inventory)? inventoryChanged,
    TResult? Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult? Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult? Function()? unselect,
    TResult? Function(FaMapNode selectedNode)? travelToNode,
    TResult? Function()? teleportToNode,
    TResult? Function()? finishTravel,
  }) {
    return finishTravel?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user, FaLoadout loadout, List<FaItem> inventory)?
        init,
    TResult Function(FAUser user)? userChanged,
    TResult Function(FaLoadout loadout)? loadoutChanged,
    TResult Function(List<FaItem> inventory)? inventoryChanged,
    TResult Function(FaMapNode? selectedNode)? setSelectedNode,
    TResult Function(FaMapEdge? selectedEdge)? setSelectedEdge,
    TResult Function()? unselect,
    TResult Function(FaMapNode selectedNode)? travelToNode,
    TResult Function()? teleportToNode,
    TResult Function()? finishTravel,
    required TResult orElse(),
  }) {
    if (finishTravel != null) {
      return finishTravel();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_UserChanged value) userChanged,
    required TResult Function(_LoadoutChanged value) loadoutChanged,
    required TResult Function(_InventoryChanged value) inventoryChanged,
    required TResult Function(_SetSelectedNode value) setSelectedNode,
    required TResult Function(_SetSelectedEdge value) setSelectedEdge,
    required TResult Function(_Unselect value) unselect,
    required TResult Function(_TravelToNode value) travelToNode,
    required TResult Function(_TeleportToNode value) teleportToNode,
    required TResult Function(_FinishTravel value) finishTravel,
  }) {
    return finishTravel(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_UserChanged value)? userChanged,
    TResult? Function(_LoadoutChanged value)? loadoutChanged,
    TResult? Function(_InventoryChanged value)? inventoryChanged,
    TResult? Function(_SetSelectedNode value)? setSelectedNode,
    TResult? Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult? Function(_Unselect value)? unselect,
    TResult? Function(_TravelToNode value)? travelToNode,
    TResult? Function(_TeleportToNode value)? teleportToNode,
    TResult? Function(_FinishTravel value)? finishTravel,
  }) {
    return finishTravel?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_UserChanged value)? userChanged,
    TResult Function(_LoadoutChanged value)? loadoutChanged,
    TResult Function(_InventoryChanged value)? inventoryChanged,
    TResult Function(_SetSelectedNode value)? setSelectedNode,
    TResult Function(_SetSelectedEdge value)? setSelectedEdge,
    TResult Function(_Unselect value)? unselect,
    TResult Function(_TravelToNode value)? travelToNode,
    TResult Function(_TeleportToNode value)? teleportToNode,
    TResult Function(_FinishTravel value)? finishTravel,
    required TResult orElse(),
  }) {
    if (finishTravel != null) {
      return finishTravel(this);
    }
    return orElse();
  }
}

abstract class _FinishTravel implements MapEvent {
  const factory _FinishTravel() = _$FinishTravelImpl;
}

/// @nodoc
mixin _$MapState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isError => throw _privateConstructorUsedError;
  bool get isTraveling => throw _privateConstructorUsedError;
  FAUser? get user => throw _privateConstructorUsedError;
  FaLoadout? get loadout => throw _privateConstructorUsedError;
  FaGameConfig? get gameConfig => throw _privateConstructorUsedError;
  FaMapGraph? get mapGraph => throw _privateConstructorUsedError;
  FaMapNode? get selectedNode => throw _privateConstructorUsedError;
  FaMapEdge? get selectedEdge => throw _privateConstructorUsedError;
  int? get totalTimeToTravelInSeconds => throw _privateConstructorUsedError;
  List<FaMapEdge> get edgesToTravel => throw _privateConstructorUsedError;
  List<FaItem> get inventory => throw _privateConstructorUsedError;
  List<FaItem> get teleports => throw _privateConstructorUsedError;
  FaMapNode? get travelsToNode => throw _privateConstructorUsedError;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MapStateCopyWith<MapState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MapStateCopyWith<$Res> {
  factory $MapStateCopyWith(MapState value, $Res Function(MapState) then) =
      _$MapStateCopyWithImpl<$Res, MapState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isError,
      bool isTraveling,
      FAUser? user,
      FaLoadout? loadout,
      FaGameConfig? gameConfig,
      FaMapGraph? mapGraph,
      FaMapNode? selectedNode,
      FaMapEdge? selectedEdge,
      int? totalTimeToTravelInSeconds,
      List<FaMapEdge> edgesToTravel,
      List<FaItem> inventory,
      List<FaItem> teleports,
      FaMapNode? travelsToNode});

  $FAUserCopyWith<$Res>? get user;
  $FaLoadoutCopyWith<$Res>? get loadout;
  $FaGameConfigCopyWith<$Res>? get gameConfig;
  $FaMapGraphCopyWith<$Res>? get mapGraph;
  $FaMapNodeCopyWith<$Res>? get selectedNode;
  $FaMapEdgeCopyWith<$Res>? get selectedEdge;
  $FaMapNodeCopyWith<$Res>? get travelsToNode;
}

/// @nodoc
class _$MapStateCopyWithImpl<$Res, $Val extends MapState>
    implements $MapStateCopyWith<$Res> {
  _$MapStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? isTraveling = null,
    Object? user = freezed,
    Object? loadout = freezed,
    Object? gameConfig = freezed,
    Object? mapGraph = freezed,
    Object? selectedNode = freezed,
    Object? selectedEdge = freezed,
    Object? totalTimeToTravelInSeconds = freezed,
    Object? edgesToTravel = null,
    Object? inventory = null,
    Object? teleports = null,
    Object? travelsToNode = freezed,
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
      isTraveling: null == isTraveling
          ? _value.isTraveling
          : isTraveling // ignore: cast_nullable_to_non_nullable
              as bool,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as FAUser?,
      loadout: freezed == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout?,
      gameConfig: freezed == gameConfig
          ? _value.gameConfig
          : gameConfig // ignore: cast_nullable_to_non_nullable
              as FaGameConfig?,
      mapGraph: freezed == mapGraph
          ? _value.mapGraph
          : mapGraph // ignore: cast_nullable_to_non_nullable
              as FaMapGraph?,
      selectedNode: freezed == selectedNode
          ? _value.selectedNode
          : selectedNode // ignore: cast_nullable_to_non_nullable
              as FaMapNode?,
      selectedEdge: freezed == selectedEdge
          ? _value.selectedEdge
          : selectedEdge // ignore: cast_nullable_to_non_nullable
              as FaMapEdge?,
      totalTimeToTravelInSeconds: freezed == totalTimeToTravelInSeconds
          ? _value.totalTimeToTravelInSeconds
          : totalTimeToTravelInSeconds // ignore: cast_nullable_to_non_nullable
              as int?,
      edgesToTravel: null == edgesToTravel
          ? _value.edgesToTravel
          : edgesToTravel // ignore: cast_nullable_to_non_nullable
              as List<FaMapEdge>,
      inventory: null == inventory
          ? _value.inventory
          : inventory // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
      teleports: null == teleports
          ? _value.teleports
          : teleports // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
      travelsToNode: freezed == travelsToNode
          ? _value.travelsToNode
          : travelsToNode // ignore: cast_nullable_to_non_nullable
              as FaMapNode?,
    ) as $Val);
  }

  /// Create a copy of MapState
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

  /// Create a copy of MapState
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

  /// Create a copy of MapState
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

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaMapGraphCopyWith<$Res>? get mapGraph {
    if (_value.mapGraph == null) {
      return null;
    }

    return $FaMapGraphCopyWith<$Res>(_value.mapGraph!, (value) {
      return _then(_value.copyWith(mapGraph: value) as $Val);
    });
  }

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaMapNodeCopyWith<$Res>? get selectedNode {
    if (_value.selectedNode == null) {
      return null;
    }

    return $FaMapNodeCopyWith<$Res>(_value.selectedNode!, (value) {
      return _then(_value.copyWith(selectedNode: value) as $Val);
    });
  }

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaMapEdgeCopyWith<$Res>? get selectedEdge {
    if (_value.selectedEdge == null) {
      return null;
    }

    return $FaMapEdgeCopyWith<$Res>(_value.selectedEdge!, (value) {
      return _then(_value.copyWith(selectedEdge: value) as $Val);
    });
  }

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaMapNodeCopyWith<$Res>? get travelsToNode {
    if (_value.travelsToNode == null) {
      return null;
    }

    return $FaMapNodeCopyWith<$Res>(_value.travelsToNode!, (value) {
      return _then(_value.copyWith(travelsToNode: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MapStateImplCopyWith<$Res>
    implements $MapStateCopyWith<$Res> {
  factory _$$MapStateImplCopyWith(
          _$MapStateImpl value, $Res Function(_$MapStateImpl) then) =
      __$$MapStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isError,
      bool isTraveling,
      FAUser? user,
      FaLoadout? loadout,
      FaGameConfig? gameConfig,
      FaMapGraph? mapGraph,
      FaMapNode? selectedNode,
      FaMapEdge? selectedEdge,
      int? totalTimeToTravelInSeconds,
      List<FaMapEdge> edgesToTravel,
      List<FaItem> inventory,
      List<FaItem> teleports,
      FaMapNode? travelsToNode});

  @override
  $FAUserCopyWith<$Res>? get user;
  @override
  $FaLoadoutCopyWith<$Res>? get loadout;
  @override
  $FaGameConfigCopyWith<$Res>? get gameConfig;
  @override
  $FaMapGraphCopyWith<$Res>? get mapGraph;
  @override
  $FaMapNodeCopyWith<$Res>? get selectedNode;
  @override
  $FaMapEdgeCopyWith<$Res>? get selectedEdge;
  @override
  $FaMapNodeCopyWith<$Res>? get travelsToNode;
}

/// @nodoc
class __$$MapStateImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$MapStateImpl>
    implements _$$MapStateImplCopyWith<$Res> {
  __$$MapStateImplCopyWithImpl(
      _$MapStateImpl _value, $Res Function(_$MapStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? isTraveling = null,
    Object? user = freezed,
    Object? loadout = freezed,
    Object? gameConfig = freezed,
    Object? mapGraph = freezed,
    Object? selectedNode = freezed,
    Object? selectedEdge = freezed,
    Object? totalTimeToTravelInSeconds = freezed,
    Object? edgesToTravel = null,
    Object? inventory = null,
    Object? teleports = null,
    Object? travelsToNode = freezed,
  }) {
    return _then(_$MapStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: null == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as bool,
      isTraveling: null == isTraveling
          ? _value.isTraveling
          : isTraveling // ignore: cast_nullable_to_non_nullable
              as bool,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as FAUser?,
      loadout: freezed == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout?,
      gameConfig: freezed == gameConfig
          ? _value.gameConfig
          : gameConfig // ignore: cast_nullable_to_non_nullable
              as FaGameConfig?,
      mapGraph: freezed == mapGraph
          ? _value.mapGraph
          : mapGraph // ignore: cast_nullable_to_non_nullable
              as FaMapGraph?,
      selectedNode: freezed == selectedNode
          ? _value.selectedNode
          : selectedNode // ignore: cast_nullable_to_non_nullable
              as FaMapNode?,
      selectedEdge: freezed == selectedEdge
          ? _value.selectedEdge
          : selectedEdge // ignore: cast_nullable_to_non_nullable
              as FaMapEdge?,
      totalTimeToTravelInSeconds: freezed == totalTimeToTravelInSeconds
          ? _value.totalTimeToTravelInSeconds
          : totalTimeToTravelInSeconds // ignore: cast_nullable_to_non_nullable
              as int?,
      edgesToTravel: null == edgesToTravel
          ? _value._edgesToTravel
          : edgesToTravel // ignore: cast_nullable_to_non_nullable
              as List<FaMapEdge>,
      inventory: null == inventory
          ? _value._inventory
          : inventory // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
      teleports: null == teleports
          ? _value._teleports
          : teleports // ignore: cast_nullable_to_non_nullable
              as List<FaItem>,
      travelsToNode: freezed == travelsToNode
          ? _value.travelsToNode
          : travelsToNode // ignore: cast_nullable_to_non_nullable
              as FaMapNode?,
    ));
  }
}

/// @nodoc

class _$MapStateImpl with DiagnosticableTreeMixin implements _MapState {
  const _$MapStateImpl(
      {this.isLoading = false,
      this.isError = false,
      this.isTraveling = false,
      this.user = null,
      this.loadout = null,
      this.gameConfig = null,
      this.mapGraph = null,
      this.selectedNode = null,
      this.selectedEdge = null,
      this.totalTimeToTravelInSeconds = null,
      final List<FaMapEdge> edgesToTravel = const <FaMapEdge>[],
      final List<FaItem> inventory = const <FaItem>[],
      final List<FaItem> teleports = const <FaItem>[],
      this.travelsToNode = null})
      : _edgesToTravel = edgesToTravel,
        _inventory = inventory,
        _teleports = teleports;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isError;
  @override
  @JsonKey()
  final bool isTraveling;
  @override
  @JsonKey()
  final FAUser? user;
  @override
  @JsonKey()
  final FaLoadout? loadout;
  @override
  @JsonKey()
  final FaGameConfig? gameConfig;
  @override
  @JsonKey()
  final FaMapGraph? mapGraph;
  @override
  @JsonKey()
  final FaMapNode? selectedNode;
  @override
  @JsonKey()
  final FaMapEdge? selectedEdge;
  @override
  @JsonKey()
  final int? totalTimeToTravelInSeconds;
  final List<FaMapEdge> _edgesToTravel;
  @override
  @JsonKey()
  List<FaMapEdge> get edgesToTravel {
    if (_edgesToTravel is EqualUnmodifiableListView) return _edgesToTravel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_edgesToTravel);
  }

  final List<FaItem> _inventory;
  @override
  @JsonKey()
  List<FaItem> get inventory {
    if (_inventory is EqualUnmodifiableListView) return _inventory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_inventory);
  }

  final List<FaItem> _teleports;
  @override
  @JsonKey()
  List<FaItem> get teleports {
    if (_teleports is EqualUnmodifiableListView) return _teleports;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_teleports);
  }

  @override
  @JsonKey()
  final FaMapNode? travelsToNode;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MapState(isLoading: $isLoading, isError: $isError, isTraveling: $isTraveling, user: $user, loadout: $loadout, gameConfig: $gameConfig, mapGraph: $mapGraph, selectedNode: $selectedNode, selectedEdge: $selectedEdge, totalTimeToTravelInSeconds: $totalTimeToTravelInSeconds, edgesToTravel: $edgesToTravel, inventory: $inventory, teleports: $teleports, travelsToNode: $travelsToNode)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MapState'))
      ..add(DiagnosticsProperty('isLoading', isLoading))
      ..add(DiagnosticsProperty('isError', isError))
      ..add(DiagnosticsProperty('isTraveling', isTraveling))
      ..add(DiagnosticsProperty('user', user))
      ..add(DiagnosticsProperty('loadout', loadout))
      ..add(DiagnosticsProperty('gameConfig', gameConfig))
      ..add(DiagnosticsProperty('mapGraph', mapGraph))
      ..add(DiagnosticsProperty('selectedNode', selectedNode))
      ..add(DiagnosticsProperty('selectedEdge', selectedEdge))
      ..add(DiagnosticsProperty(
          'totalTimeToTravelInSeconds', totalTimeToTravelInSeconds))
      ..add(DiagnosticsProperty('edgesToTravel', edgesToTravel))
      ..add(DiagnosticsProperty('inventory', inventory))
      ..add(DiagnosticsProperty('teleports', teleports))
      ..add(DiagnosticsProperty('travelsToNode', travelsToNode));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MapStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isTraveling, isTraveling) ||
                other.isTraveling == isTraveling) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.loadout, loadout) || other.loadout == loadout) &&
            (identical(other.gameConfig, gameConfig) ||
                other.gameConfig == gameConfig) &&
            (identical(other.mapGraph, mapGraph) ||
                other.mapGraph == mapGraph) &&
            (identical(other.selectedNode, selectedNode) ||
                other.selectedNode == selectedNode) &&
            (identical(other.selectedEdge, selectedEdge) ||
                other.selectedEdge == selectedEdge) &&
            (identical(other.totalTimeToTravelInSeconds,
                    totalTimeToTravelInSeconds) ||
                other.totalTimeToTravelInSeconds ==
                    totalTimeToTravelInSeconds) &&
            const DeepCollectionEquality()
                .equals(other._edgesToTravel, _edgesToTravel) &&
            const DeepCollectionEquality()
                .equals(other._inventory, _inventory) &&
            const DeepCollectionEquality()
                .equals(other._teleports, _teleports) &&
            (identical(other.travelsToNode, travelsToNode) ||
                other.travelsToNode == travelsToNode));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isError,
      isTraveling,
      user,
      loadout,
      gameConfig,
      mapGraph,
      selectedNode,
      selectedEdge,
      totalTimeToTravelInSeconds,
      const DeepCollectionEquality().hash(_edgesToTravel),
      const DeepCollectionEquality().hash(_inventory),
      const DeepCollectionEquality().hash(_teleports),
      travelsToNode);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MapStateImplCopyWith<_$MapStateImpl> get copyWith =>
      __$$MapStateImplCopyWithImpl<_$MapStateImpl>(this, _$identity);
}

abstract class _MapState implements MapState {
  const factory _MapState(
      {final bool isLoading,
      final bool isError,
      final bool isTraveling,
      final FAUser? user,
      final FaLoadout? loadout,
      final FaGameConfig? gameConfig,
      final FaMapGraph? mapGraph,
      final FaMapNode? selectedNode,
      final FaMapEdge? selectedEdge,
      final int? totalTimeToTravelInSeconds,
      final List<FaMapEdge> edgesToTravel,
      final List<FaItem> inventory,
      final List<FaItem> teleports,
      final FaMapNode? travelsToNode}) = _$MapStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isError;
  @override
  bool get isTraveling;
  @override
  FAUser? get user;
  @override
  FaLoadout? get loadout;
  @override
  FaGameConfig? get gameConfig;
  @override
  FaMapGraph? get mapGraph;
  @override
  FaMapNode? get selectedNode;
  @override
  FaMapEdge? get selectedEdge;
  @override
  int? get totalTimeToTravelInSeconds;
  @override
  List<FaMapEdge> get edgesToTravel;
  @override
  List<FaItem> get inventory;
  @override
  List<FaItem> get teleports;
  @override
  FaMapNode? get travelsToNode;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MapStateImplCopyWith<_$MapStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
