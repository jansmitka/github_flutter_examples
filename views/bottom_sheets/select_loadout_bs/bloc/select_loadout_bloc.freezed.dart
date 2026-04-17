// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'select_loadout_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SelectLoadoutEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user) init,
    required TResult Function(FaLoadout loadout) selectLoadout,
    required TResult Function(FaLoadout loadout, String name) renameLoadout,
    required TResult Function() buyLoadout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user)? init,
    TResult? Function(FaLoadout loadout)? selectLoadout,
    TResult? Function(FaLoadout loadout, String name)? renameLoadout,
    TResult? Function()? buyLoadout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user)? init,
    TResult Function(FaLoadout loadout)? selectLoadout,
    TResult Function(FaLoadout loadout, String name)? renameLoadout,
    TResult Function()? buyLoadout,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectLoadout value) selectLoadout,
    required TResult Function(_RenameLoadout value) renameLoadout,
    required TResult Function(_BuyLoadout value) buyLoadout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectLoadout value)? selectLoadout,
    TResult? Function(_RenameLoadout value)? renameLoadout,
    TResult? Function(_BuyLoadout value)? buyLoadout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectLoadout value)? selectLoadout,
    TResult Function(_RenameLoadout value)? renameLoadout,
    TResult Function(_BuyLoadout value)? buyLoadout,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SelectLoadoutEventCopyWith<$Res> {
  factory $SelectLoadoutEventCopyWith(
          SelectLoadoutEvent value, $Res Function(SelectLoadoutEvent) then) =
      _$SelectLoadoutEventCopyWithImpl<$Res, SelectLoadoutEvent>;
}

/// @nodoc
class _$SelectLoadoutEventCopyWithImpl<$Res, $Val extends SelectLoadoutEvent>
    implements $SelectLoadoutEventCopyWith<$Res> {
  _$SelectLoadoutEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SelectLoadoutEvent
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
    extends _$SelectLoadoutEventCopyWithImpl<$Res, _$InitImpl>
    implements _$$InitImplCopyWith<$Res> {
  __$$InitImplCopyWithImpl(_$InitImpl _value, $Res Function(_$InitImpl) _then)
      : super(_value, _then);

  /// Create a copy of SelectLoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
  }) {
    return _then(_$InitImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as FAUser,
    ));
  }

  /// Create a copy of SelectLoadoutEvent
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
  const _$InitImpl({required this.user});

  @override
  final FAUser user;

  @override
  String toString() {
    return 'SelectLoadoutEvent.init(user: $user)';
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

  /// Create a copy of SelectLoadoutEvent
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
    required TResult Function(FaLoadout loadout) selectLoadout,
    required TResult Function(FaLoadout loadout, String name) renameLoadout,
    required TResult Function() buyLoadout,
  }) {
    return init(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user)? init,
    TResult? Function(FaLoadout loadout)? selectLoadout,
    TResult? Function(FaLoadout loadout, String name)? renameLoadout,
    TResult? Function()? buyLoadout,
  }) {
    return init?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user)? init,
    TResult Function(FaLoadout loadout)? selectLoadout,
    TResult Function(FaLoadout loadout, String name)? renameLoadout,
    TResult Function()? buyLoadout,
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
    required TResult Function(_SelectLoadout value) selectLoadout,
    required TResult Function(_RenameLoadout value) renameLoadout,
    required TResult Function(_BuyLoadout value) buyLoadout,
  }) {
    return init(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectLoadout value)? selectLoadout,
    TResult? Function(_RenameLoadout value)? renameLoadout,
    TResult? Function(_BuyLoadout value)? buyLoadout,
  }) {
    return init?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectLoadout value)? selectLoadout,
    TResult Function(_RenameLoadout value)? renameLoadout,
    TResult Function(_BuyLoadout value)? buyLoadout,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(this);
    }
    return orElse();
  }
}

abstract class _Init implements SelectLoadoutEvent {
  const factory _Init({required final FAUser user}) = _$InitImpl;

  FAUser get user;

  /// Create a copy of SelectLoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectLoadoutImplCopyWith<$Res> {
  factory _$$SelectLoadoutImplCopyWith(
          _$SelectLoadoutImpl value, $Res Function(_$SelectLoadoutImpl) then) =
      __$$SelectLoadoutImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaLoadout loadout});

  $FaLoadoutCopyWith<$Res> get loadout;
}

/// @nodoc
class __$$SelectLoadoutImplCopyWithImpl<$Res>
    extends _$SelectLoadoutEventCopyWithImpl<$Res, _$SelectLoadoutImpl>
    implements _$$SelectLoadoutImplCopyWith<$Res> {
  __$$SelectLoadoutImplCopyWithImpl(
      _$SelectLoadoutImpl _value, $Res Function(_$SelectLoadoutImpl) _then)
      : super(_value, _then);

  /// Create a copy of SelectLoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loadout = null,
  }) {
    return _then(_$SelectLoadoutImpl(
      loadout: null == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout,
    ));
  }

  /// Create a copy of SelectLoadoutEvent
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

class _$SelectLoadoutImpl implements _SelectLoadout {
  const _$SelectLoadoutImpl({required this.loadout});

  @override
  final FaLoadout loadout;

  @override
  String toString() {
    return 'SelectLoadoutEvent.selectLoadout(loadout: $loadout)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectLoadoutImpl &&
            (identical(other.loadout, loadout) || other.loadout == loadout));
  }

  @override
  int get hashCode => Object.hash(runtimeType, loadout);

  /// Create a copy of SelectLoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectLoadoutImplCopyWith<_$SelectLoadoutImpl> get copyWith =>
      __$$SelectLoadoutImplCopyWithImpl<_$SelectLoadoutImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user) init,
    required TResult Function(FaLoadout loadout) selectLoadout,
    required TResult Function(FaLoadout loadout, String name) renameLoadout,
    required TResult Function() buyLoadout,
  }) {
    return selectLoadout(loadout);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user)? init,
    TResult? Function(FaLoadout loadout)? selectLoadout,
    TResult? Function(FaLoadout loadout, String name)? renameLoadout,
    TResult? Function()? buyLoadout,
  }) {
    return selectLoadout?.call(loadout);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user)? init,
    TResult Function(FaLoadout loadout)? selectLoadout,
    TResult Function(FaLoadout loadout, String name)? renameLoadout,
    TResult Function()? buyLoadout,
    required TResult orElse(),
  }) {
    if (selectLoadout != null) {
      return selectLoadout(loadout);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectLoadout value) selectLoadout,
    required TResult Function(_RenameLoadout value) renameLoadout,
    required TResult Function(_BuyLoadout value) buyLoadout,
  }) {
    return selectLoadout(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectLoadout value)? selectLoadout,
    TResult? Function(_RenameLoadout value)? renameLoadout,
    TResult? Function(_BuyLoadout value)? buyLoadout,
  }) {
    return selectLoadout?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectLoadout value)? selectLoadout,
    TResult Function(_RenameLoadout value)? renameLoadout,
    TResult Function(_BuyLoadout value)? buyLoadout,
    required TResult orElse(),
  }) {
    if (selectLoadout != null) {
      return selectLoadout(this);
    }
    return orElse();
  }
}

abstract class _SelectLoadout implements SelectLoadoutEvent {
  const factory _SelectLoadout({required final FaLoadout loadout}) =
      _$SelectLoadoutImpl;

  FaLoadout get loadout;

  /// Create a copy of SelectLoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectLoadoutImplCopyWith<_$SelectLoadoutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RenameLoadoutImplCopyWith<$Res> {
  factory _$$RenameLoadoutImplCopyWith(
          _$RenameLoadoutImpl value, $Res Function(_$RenameLoadoutImpl) then) =
      __$$RenameLoadoutImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaLoadout loadout, String name});

  $FaLoadoutCopyWith<$Res> get loadout;
}

/// @nodoc
class __$$RenameLoadoutImplCopyWithImpl<$Res>
    extends _$SelectLoadoutEventCopyWithImpl<$Res, _$RenameLoadoutImpl>
    implements _$$RenameLoadoutImplCopyWith<$Res> {
  __$$RenameLoadoutImplCopyWithImpl(
      _$RenameLoadoutImpl _value, $Res Function(_$RenameLoadoutImpl) _then)
      : super(_value, _then);

  /// Create a copy of SelectLoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loadout = null,
    Object? name = null,
  }) {
    return _then(_$RenameLoadoutImpl(
      loadout: null == loadout
          ? _value.loadout
          : loadout // ignore: cast_nullable_to_non_nullable
              as FaLoadout,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of SelectLoadoutEvent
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

class _$RenameLoadoutImpl implements _RenameLoadout {
  const _$RenameLoadoutImpl({required this.loadout, required this.name});

  @override
  final FaLoadout loadout;
  @override
  final String name;

  @override
  String toString() {
    return 'SelectLoadoutEvent.renameLoadout(loadout: $loadout, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RenameLoadoutImpl &&
            (identical(other.loadout, loadout) || other.loadout == loadout) &&
            (identical(other.name, name) || other.name == name));
  }

  @override
  int get hashCode => Object.hash(runtimeType, loadout, name);

  /// Create a copy of SelectLoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RenameLoadoutImplCopyWith<_$RenameLoadoutImpl> get copyWith =>
      __$$RenameLoadoutImplCopyWithImpl<_$RenameLoadoutImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user) init,
    required TResult Function(FaLoadout loadout) selectLoadout,
    required TResult Function(FaLoadout loadout, String name) renameLoadout,
    required TResult Function() buyLoadout,
  }) {
    return renameLoadout(loadout, name);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user)? init,
    TResult? Function(FaLoadout loadout)? selectLoadout,
    TResult? Function(FaLoadout loadout, String name)? renameLoadout,
    TResult? Function()? buyLoadout,
  }) {
    return renameLoadout?.call(loadout, name);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user)? init,
    TResult Function(FaLoadout loadout)? selectLoadout,
    TResult Function(FaLoadout loadout, String name)? renameLoadout,
    TResult Function()? buyLoadout,
    required TResult orElse(),
  }) {
    if (renameLoadout != null) {
      return renameLoadout(loadout, name);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectLoadout value) selectLoadout,
    required TResult Function(_RenameLoadout value) renameLoadout,
    required TResult Function(_BuyLoadout value) buyLoadout,
  }) {
    return renameLoadout(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectLoadout value)? selectLoadout,
    TResult? Function(_RenameLoadout value)? renameLoadout,
    TResult? Function(_BuyLoadout value)? buyLoadout,
  }) {
    return renameLoadout?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectLoadout value)? selectLoadout,
    TResult Function(_RenameLoadout value)? renameLoadout,
    TResult Function(_BuyLoadout value)? buyLoadout,
    required TResult orElse(),
  }) {
    if (renameLoadout != null) {
      return renameLoadout(this);
    }
    return orElse();
  }
}

abstract class _RenameLoadout implements SelectLoadoutEvent {
  const factory _RenameLoadout(
      {required final FaLoadout loadout,
      required final String name}) = _$RenameLoadoutImpl;

  FaLoadout get loadout;
  String get name;

  /// Create a copy of SelectLoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RenameLoadoutImplCopyWith<_$RenameLoadoutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$BuyLoadoutImplCopyWith<$Res> {
  factory _$$BuyLoadoutImplCopyWith(
          _$BuyLoadoutImpl value, $Res Function(_$BuyLoadoutImpl) then) =
      __$$BuyLoadoutImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$BuyLoadoutImplCopyWithImpl<$Res>
    extends _$SelectLoadoutEventCopyWithImpl<$Res, _$BuyLoadoutImpl>
    implements _$$BuyLoadoutImplCopyWith<$Res> {
  __$$BuyLoadoutImplCopyWithImpl(
      _$BuyLoadoutImpl _value, $Res Function(_$BuyLoadoutImpl) _then)
      : super(_value, _then);

  /// Create a copy of SelectLoadoutEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$BuyLoadoutImpl implements _BuyLoadout {
  const _$BuyLoadoutImpl();

  @override
  String toString() {
    return 'SelectLoadoutEvent.buyLoadout()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$BuyLoadoutImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(FAUser user) init,
    required TResult Function(FaLoadout loadout) selectLoadout,
    required TResult Function(FaLoadout loadout, String name) renameLoadout,
    required TResult Function() buyLoadout,
  }) {
    return buyLoadout();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(FAUser user)? init,
    TResult? Function(FaLoadout loadout)? selectLoadout,
    TResult? Function(FaLoadout loadout, String name)? renameLoadout,
    TResult? Function()? buyLoadout,
  }) {
    return buyLoadout?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(FAUser user)? init,
    TResult Function(FaLoadout loadout)? selectLoadout,
    TResult Function(FaLoadout loadout, String name)? renameLoadout,
    TResult Function()? buyLoadout,
    required TResult orElse(),
  }) {
    if (buyLoadout != null) {
      return buyLoadout();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectLoadout value) selectLoadout,
    required TResult Function(_RenameLoadout value) renameLoadout,
    required TResult Function(_BuyLoadout value) buyLoadout,
  }) {
    return buyLoadout(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectLoadout value)? selectLoadout,
    TResult? Function(_RenameLoadout value)? renameLoadout,
    TResult? Function(_BuyLoadout value)? buyLoadout,
  }) {
    return buyLoadout?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectLoadout value)? selectLoadout,
    TResult Function(_RenameLoadout value)? renameLoadout,
    TResult Function(_BuyLoadout value)? buyLoadout,
    required TResult orElse(),
  }) {
    if (buyLoadout != null) {
      return buyLoadout(this);
    }
    return orElse();
  }
}

abstract class _BuyLoadout implements SelectLoadoutEvent {
  const factory _BuyLoadout() = _$BuyLoadoutImpl;
}

/// @nodoc
mixin _$SelectLoadoutState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isError => throw _privateConstructorUsedError;
  FAUser? get user => throw _privateConstructorUsedError;
  List<FaLoadout> get loadouts => throw _privateConstructorUsedError;

  /// Create a copy of SelectLoadoutState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SelectLoadoutStateCopyWith<SelectLoadoutState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SelectLoadoutStateCopyWith<$Res> {
  factory $SelectLoadoutStateCopyWith(
          SelectLoadoutState value, $Res Function(SelectLoadoutState) then) =
      _$SelectLoadoutStateCopyWithImpl<$Res, SelectLoadoutState>;
  @useResult
  $Res call(
      {bool isLoading, bool isError, FAUser? user, List<FaLoadout> loadouts});

  $FAUserCopyWith<$Res>? get user;
}

/// @nodoc
class _$SelectLoadoutStateCopyWithImpl<$Res, $Val extends SelectLoadoutState>
    implements $SelectLoadoutStateCopyWith<$Res> {
  _$SelectLoadoutStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SelectLoadoutState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? user = freezed,
    Object? loadouts = null,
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
      loadouts: null == loadouts
          ? _value.loadouts
          : loadouts // ignore: cast_nullable_to_non_nullable
              as List<FaLoadout>,
    ) as $Val);
  }

  /// Create a copy of SelectLoadoutState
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
}

/// @nodoc
abstract class _$$SelectLoadoutStateImplCopyWith<$Res>
    implements $SelectLoadoutStateCopyWith<$Res> {
  factory _$$SelectLoadoutStateImplCopyWith(_$SelectLoadoutStateImpl value,
          $Res Function(_$SelectLoadoutStateImpl) then) =
      __$$SelectLoadoutStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading, bool isError, FAUser? user, List<FaLoadout> loadouts});

  @override
  $FAUserCopyWith<$Res>? get user;
}

/// @nodoc
class __$$SelectLoadoutStateImplCopyWithImpl<$Res>
    extends _$SelectLoadoutStateCopyWithImpl<$Res, _$SelectLoadoutStateImpl>
    implements _$$SelectLoadoutStateImplCopyWith<$Res> {
  __$$SelectLoadoutStateImplCopyWithImpl(_$SelectLoadoutStateImpl _value,
      $Res Function(_$SelectLoadoutStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of SelectLoadoutState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? user = freezed,
    Object? loadouts = null,
  }) {
    return _then(_$SelectLoadoutStateImpl(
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
      loadouts: null == loadouts
          ? _value._loadouts
          : loadouts // ignore: cast_nullable_to_non_nullable
              as List<FaLoadout>,
    ));
  }
}

/// @nodoc

class _$SelectLoadoutStateImpl implements _SelectLoadoutState {
  const _$SelectLoadoutStateImpl(
      {this.isLoading = false,
      this.isError = false,
      this.user,
      final List<FaLoadout> loadouts = const <FaLoadout>[]})
      : _loadouts = loadouts;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isError;
  @override
  final FAUser? user;
  final List<FaLoadout> _loadouts;
  @override
  @JsonKey()
  List<FaLoadout> get loadouts {
    if (_loadouts is EqualUnmodifiableListView) return _loadouts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_loadouts);
  }

  @override
  String toString() {
    return 'SelectLoadoutState(isLoading: $isLoading, isError: $isError, user: $user, loadouts: $loadouts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectLoadoutStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.user, user) || other.user == user) &&
            const DeepCollectionEquality().equals(other._loadouts, _loadouts));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, user,
      const DeepCollectionEquality().hash(_loadouts));

  /// Create a copy of SelectLoadoutState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectLoadoutStateImplCopyWith<_$SelectLoadoutStateImpl> get copyWith =>
      __$$SelectLoadoutStateImplCopyWithImpl<_$SelectLoadoutStateImpl>(
          this, _$identity);
}

abstract class _SelectLoadoutState implements SelectLoadoutState {
  const factory _SelectLoadoutState(
      {final bool isLoading,
      final bool isError,
      final FAUser? user,
      final List<FaLoadout> loadouts}) = _$SelectLoadoutStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isError;
  @override
  FAUser? get user;
  @override
  List<FaLoadout> get loadouts;

  /// Create a copy of SelectLoadoutState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectLoadoutStateImplCopyWith<_$SelectLoadoutStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
