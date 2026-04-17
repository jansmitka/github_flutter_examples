// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trait_extraction_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TraitExtractionEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)
        init,
    required TResult Function() selectCreature,
    required TResult Function() goBack,
    required TResult Function() confirmCreature,
    required TResult Function(CreatureTrait? trait) selectTrait,
    required TResult Function(FaCreature? creature) tapOnCreature,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)?
        init,
    TResult? Function()? selectCreature,
    TResult? Function()? goBack,
    TResult? Function()? confirmCreature,
    TResult? Function(CreatureTrait? trait)? selectTrait,
    TResult? Function(FaCreature? creature)? tapOnCreature,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)?
        init,
    TResult Function()? selectCreature,
    TResult Function()? goBack,
    TResult Function()? confirmCreature,
    TResult Function(CreatureTrait? trait)? selectTrait,
    TResult Function(FaCreature? creature)? tapOnCreature,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_GoBack value) goBack,
    required TResult Function(_ConfirmCreature value) confirmCreature,
    required TResult Function(_SelectTrait value) selectTrait,
    required TResult Function(_TapOnCreature value) tapOnCreature,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_GoBack value)? goBack,
    TResult? Function(_ConfirmCreature value)? confirmCreature,
    TResult? Function(_SelectTrait value)? selectTrait,
    TResult? Function(_TapOnCreature value)? tapOnCreature,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_GoBack value)? goBack,
    TResult Function(_ConfirmCreature value)? confirmCreature,
    TResult Function(_SelectTrait value)? selectTrait,
    TResult Function(_TapOnCreature value)? tapOnCreature,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TraitExtractionEventCopyWith<$Res> {
  factory $TraitExtractionEventCopyWith(TraitExtractionEvent value,
          $Res Function(TraitExtractionEvent) then) =
      _$TraitExtractionEventCopyWithImpl<$Res, TraitExtractionEvent>;
}

/// @nodoc
class _$TraitExtractionEventCopyWithImpl<$Res,
        $Val extends TraitExtractionEvent>
    implements $TraitExtractionEventCopyWith<$Res> {
  _$TraitExtractionEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TraitExtractionEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitImplCopyWith<$Res> {
  factory _$$InitImplCopyWith(
          _$InitImpl value, $Res Function(_$InitImpl) then) =
      __$$InitImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {String userId,
      List<FaCreature> rawCreatures,
      FaItem extractor,
      TraitExtractuionScreenState state});

  $FaItemCopyWith<$Res> get extractor;
}

/// @nodoc
class __$$InitImplCopyWithImpl<$Res>
    extends _$TraitExtractionEventCopyWithImpl<$Res, _$InitImpl>
    implements _$$InitImplCopyWith<$Res> {
  __$$InitImplCopyWithImpl(_$InitImpl _value, $Res Function(_$InitImpl) _then)
      : super(_value, _then);

  /// Create a copy of TraitExtractionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? rawCreatures = null,
    Object? extractor = null,
    Object? state = null,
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
      null == extractor
          ? _value.extractor
          : extractor // ignore: cast_nullable_to_non_nullable
              as FaItem,
      null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as TraitExtractuionScreenState,
    ));
  }

  /// Create a copy of TraitExtractionEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaItemCopyWith<$Res> get extractor {
    return $FaItemCopyWith<$Res>(_value.extractor, (value) {
      return _then(_value.copyWith(extractor: value));
    });
  }
}

/// @nodoc

class _$InitImpl implements _Init {
  const _$InitImpl(this.userId, final List<FaCreature> rawCreatures,
      this.extractor, this.state)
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
  final FaItem extractor;
  @override
  final TraitExtractuionScreenState state;

  @override
  String toString() {
    return 'TraitExtractionEvent.init(userId: $userId, rawCreatures: $rawCreatures, extractor: $extractor, state: $state)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            const DeepCollectionEquality()
                .equals(other._rawCreatures, _rawCreatures) &&
            (identical(other.extractor, extractor) ||
                other.extractor == extractor) &&
            (identical(other.state, state) || other.state == state));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId,
      const DeepCollectionEquality().hash(_rawCreatures), extractor, state);

  /// Create a copy of TraitExtractionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InitImplCopyWith<_$InitImpl> get copyWith =>
      __$$InitImplCopyWithImpl<_$InitImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)
        init,
    required TResult Function() selectCreature,
    required TResult Function() goBack,
    required TResult Function() confirmCreature,
    required TResult Function(CreatureTrait? trait) selectTrait,
    required TResult Function(FaCreature? creature) tapOnCreature,
  }) {
    return init(userId, rawCreatures, extractor, state);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)?
        init,
    TResult? Function()? selectCreature,
    TResult? Function()? goBack,
    TResult? Function()? confirmCreature,
    TResult? Function(CreatureTrait? trait)? selectTrait,
    TResult? Function(FaCreature? creature)? tapOnCreature,
  }) {
    return init?.call(userId, rawCreatures, extractor, state);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)?
        init,
    TResult Function()? selectCreature,
    TResult Function()? goBack,
    TResult Function()? confirmCreature,
    TResult Function(CreatureTrait? trait)? selectTrait,
    TResult Function(FaCreature? creature)? tapOnCreature,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(userId, rawCreatures, extractor, state);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_GoBack value) goBack,
    required TResult Function(_ConfirmCreature value) confirmCreature,
    required TResult Function(_SelectTrait value) selectTrait,
    required TResult Function(_TapOnCreature value) tapOnCreature,
  }) {
    return init(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_GoBack value)? goBack,
    TResult? Function(_ConfirmCreature value)? confirmCreature,
    TResult? Function(_SelectTrait value)? selectTrait,
    TResult? Function(_TapOnCreature value)? tapOnCreature,
  }) {
    return init?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_GoBack value)? goBack,
    TResult Function(_ConfirmCreature value)? confirmCreature,
    TResult Function(_SelectTrait value)? selectTrait,
    TResult Function(_TapOnCreature value)? tapOnCreature,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(this);
    }
    return orElse();
  }
}

abstract class _Init implements TraitExtractionEvent {
  const factory _Init(
      final String userId,
      final List<FaCreature> rawCreatures,
      final FaItem extractor,
      final TraitExtractuionScreenState state) = _$InitImpl;

  String get userId;
  List<FaCreature> get rawCreatures;
  FaItem get extractor;
  TraitExtractuionScreenState get state;

  /// Create a copy of TraitExtractionEvent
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
}

/// @nodoc
class __$$SelectCreatureImplCopyWithImpl<$Res>
    extends _$TraitExtractionEventCopyWithImpl<$Res, _$SelectCreatureImpl>
    implements _$$SelectCreatureImplCopyWith<$Res> {
  __$$SelectCreatureImplCopyWithImpl(
      _$SelectCreatureImpl _value, $Res Function(_$SelectCreatureImpl) _then)
      : super(_value, _then);

  /// Create a copy of TraitExtractionEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SelectCreatureImpl implements _SelectCreature {
  const _$SelectCreatureImpl();

  @override
  String toString() {
    return 'TraitExtractionEvent.selectCreature()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SelectCreatureImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)
        init,
    required TResult Function() selectCreature,
    required TResult Function() goBack,
    required TResult Function() confirmCreature,
    required TResult Function(CreatureTrait? trait) selectTrait,
    required TResult Function(FaCreature? creature) tapOnCreature,
  }) {
    return selectCreature();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)?
        init,
    TResult? Function()? selectCreature,
    TResult? Function()? goBack,
    TResult? Function()? confirmCreature,
    TResult? Function(CreatureTrait? trait)? selectTrait,
    TResult? Function(FaCreature? creature)? tapOnCreature,
  }) {
    return selectCreature?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)?
        init,
    TResult Function()? selectCreature,
    TResult Function()? goBack,
    TResult Function()? confirmCreature,
    TResult Function(CreatureTrait? trait)? selectTrait,
    TResult Function(FaCreature? creature)? tapOnCreature,
    required TResult orElse(),
  }) {
    if (selectCreature != null) {
      return selectCreature();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_GoBack value) goBack,
    required TResult Function(_ConfirmCreature value) confirmCreature,
    required TResult Function(_SelectTrait value) selectTrait,
    required TResult Function(_TapOnCreature value) tapOnCreature,
  }) {
    return selectCreature(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_GoBack value)? goBack,
    TResult? Function(_ConfirmCreature value)? confirmCreature,
    TResult? Function(_SelectTrait value)? selectTrait,
    TResult? Function(_TapOnCreature value)? tapOnCreature,
  }) {
    return selectCreature?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_GoBack value)? goBack,
    TResult Function(_ConfirmCreature value)? confirmCreature,
    TResult Function(_SelectTrait value)? selectTrait,
    TResult Function(_TapOnCreature value)? tapOnCreature,
    required TResult orElse(),
  }) {
    if (selectCreature != null) {
      return selectCreature(this);
    }
    return orElse();
  }
}

abstract class _SelectCreature implements TraitExtractionEvent {
  const factory _SelectCreature() = _$SelectCreatureImpl;
}

/// @nodoc
abstract class _$$GoBackImplCopyWith<$Res> {
  factory _$$GoBackImplCopyWith(
          _$GoBackImpl value, $Res Function(_$GoBackImpl) then) =
      __$$GoBackImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GoBackImplCopyWithImpl<$Res>
    extends _$TraitExtractionEventCopyWithImpl<$Res, _$GoBackImpl>
    implements _$$GoBackImplCopyWith<$Res> {
  __$$GoBackImplCopyWithImpl(
      _$GoBackImpl _value, $Res Function(_$GoBackImpl) _then)
      : super(_value, _then);

  /// Create a copy of TraitExtractionEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GoBackImpl implements _GoBack {
  const _$GoBackImpl();

  @override
  String toString() {
    return 'TraitExtractionEvent.goBack()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GoBackImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)
        init,
    required TResult Function() selectCreature,
    required TResult Function() goBack,
    required TResult Function() confirmCreature,
    required TResult Function(CreatureTrait? trait) selectTrait,
    required TResult Function(FaCreature? creature) tapOnCreature,
  }) {
    return goBack();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)?
        init,
    TResult? Function()? selectCreature,
    TResult? Function()? goBack,
    TResult? Function()? confirmCreature,
    TResult? Function(CreatureTrait? trait)? selectTrait,
    TResult? Function(FaCreature? creature)? tapOnCreature,
  }) {
    return goBack?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)?
        init,
    TResult Function()? selectCreature,
    TResult Function()? goBack,
    TResult Function()? confirmCreature,
    TResult Function(CreatureTrait? trait)? selectTrait,
    TResult Function(FaCreature? creature)? tapOnCreature,
    required TResult orElse(),
  }) {
    if (goBack != null) {
      return goBack();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_GoBack value) goBack,
    required TResult Function(_ConfirmCreature value) confirmCreature,
    required TResult Function(_SelectTrait value) selectTrait,
    required TResult Function(_TapOnCreature value) tapOnCreature,
  }) {
    return goBack(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_GoBack value)? goBack,
    TResult? Function(_ConfirmCreature value)? confirmCreature,
    TResult? Function(_SelectTrait value)? selectTrait,
    TResult? Function(_TapOnCreature value)? tapOnCreature,
  }) {
    return goBack?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_GoBack value)? goBack,
    TResult Function(_ConfirmCreature value)? confirmCreature,
    TResult Function(_SelectTrait value)? selectTrait,
    TResult Function(_TapOnCreature value)? tapOnCreature,
    required TResult orElse(),
  }) {
    if (goBack != null) {
      return goBack(this);
    }
    return orElse();
  }
}

abstract class _GoBack implements TraitExtractionEvent {
  const factory _GoBack() = _$GoBackImpl;
}

/// @nodoc
abstract class _$$ConfirmCreatureImplCopyWith<$Res> {
  factory _$$ConfirmCreatureImplCopyWith(_$ConfirmCreatureImpl value,
          $Res Function(_$ConfirmCreatureImpl) then) =
      __$$ConfirmCreatureImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConfirmCreatureImplCopyWithImpl<$Res>
    extends _$TraitExtractionEventCopyWithImpl<$Res, _$ConfirmCreatureImpl>
    implements _$$ConfirmCreatureImplCopyWith<$Res> {
  __$$ConfirmCreatureImplCopyWithImpl(
      _$ConfirmCreatureImpl _value, $Res Function(_$ConfirmCreatureImpl) _then)
      : super(_value, _then);

  /// Create a copy of TraitExtractionEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ConfirmCreatureImpl implements _ConfirmCreature {
  const _$ConfirmCreatureImpl();

  @override
  String toString() {
    return 'TraitExtractionEvent.confirmCreature()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ConfirmCreatureImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)
        init,
    required TResult Function() selectCreature,
    required TResult Function() goBack,
    required TResult Function() confirmCreature,
    required TResult Function(CreatureTrait? trait) selectTrait,
    required TResult Function(FaCreature? creature) tapOnCreature,
  }) {
    return confirmCreature();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)?
        init,
    TResult? Function()? selectCreature,
    TResult? Function()? goBack,
    TResult? Function()? confirmCreature,
    TResult? Function(CreatureTrait? trait)? selectTrait,
    TResult? Function(FaCreature? creature)? tapOnCreature,
  }) {
    return confirmCreature?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)?
        init,
    TResult Function()? selectCreature,
    TResult Function()? goBack,
    TResult Function()? confirmCreature,
    TResult Function(CreatureTrait? trait)? selectTrait,
    TResult Function(FaCreature? creature)? tapOnCreature,
    required TResult orElse(),
  }) {
    if (confirmCreature != null) {
      return confirmCreature();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_GoBack value) goBack,
    required TResult Function(_ConfirmCreature value) confirmCreature,
    required TResult Function(_SelectTrait value) selectTrait,
    required TResult Function(_TapOnCreature value) tapOnCreature,
  }) {
    return confirmCreature(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_GoBack value)? goBack,
    TResult? Function(_ConfirmCreature value)? confirmCreature,
    TResult? Function(_SelectTrait value)? selectTrait,
    TResult? Function(_TapOnCreature value)? tapOnCreature,
  }) {
    return confirmCreature?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_GoBack value)? goBack,
    TResult Function(_ConfirmCreature value)? confirmCreature,
    TResult Function(_SelectTrait value)? selectTrait,
    TResult Function(_TapOnCreature value)? tapOnCreature,
    required TResult orElse(),
  }) {
    if (confirmCreature != null) {
      return confirmCreature(this);
    }
    return orElse();
  }
}

abstract class _ConfirmCreature implements TraitExtractionEvent {
  const factory _ConfirmCreature() = _$ConfirmCreatureImpl;
}

/// @nodoc
abstract class _$$SelectTraitImplCopyWith<$Res> {
  factory _$$SelectTraitImplCopyWith(
          _$SelectTraitImpl value, $Res Function(_$SelectTraitImpl) then) =
      __$$SelectTraitImplCopyWithImpl<$Res>;
  @useResult
  $Res call({CreatureTrait? trait});

  $CreatureTraitCopyWith<$Res>? get trait;
}

/// @nodoc
class __$$SelectTraitImplCopyWithImpl<$Res>
    extends _$TraitExtractionEventCopyWithImpl<$Res, _$SelectTraitImpl>
    implements _$$SelectTraitImplCopyWith<$Res> {
  __$$SelectTraitImplCopyWithImpl(
      _$SelectTraitImpl _value, $Res Function(_$SelectTraitImpl) _then)
      : super(_value, _then);

  /// Create a copy of TraitExtractionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? trait = freezed,
  }) {
    return _then(_$SelectTraitImpl(
      freezed == trait
          ? _value.trait
          : trait // ignore: cast_nullable_to_non_nullable
              as CreatureTrait?,
    ));
  }

  /// Create a copy of TraitExtractionEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CreatureTraitCopyWith<$Res>? get trait {
    if (_value.trait == null) {
      return null;
    }

    return $CreatureTraitCopyWith<$Res>(_value.trait!, (value) {
      return _then(_value.copyWith(trait: value));
    });
  }
}

/// @nodoc

class _$SelectTraitImpl implements _SelectTrait {
  const _$SelectTraitImpl(this.trait);

  @override
  final CreatureTrait? trait;

  @override
  String toString() {
    return 'TraitExtractionEvent.selectTrait(trait: $trait)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectTraitImpl &&
            (identical(other.trait, trait) || other.trait == trait));
  }

  @override
  int get hashCode => Object.hash(runtimeType, trait);

  /// Create a copy of TraitExtractionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectTraitImplCopyWith<_$SelectTraitImpl> get copyWith =>
      __$$SelectTraitImplCopyWithImpl<_$SelectTraitImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)
        init,
    required TResult Function() selectCreature,
    required TResult Function() goBack,
    required TResult Function() confirmCreature,
    required TResult Function(CreatureTrait? trait) selectTrait,
    required TResult Function(FaCreature? creature) tapOnCreature,
  }) {
    return selectTrait(trait);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)?
        init,
    TResult? Function()? selectCreature,
    TResult? Function()? goBack,
    TResult? Function()? confirmCreature,
    TResult? Function(CreatureTrait? trait)? selectTrait,
    TResult? Function(FaCreature? creature)? tapOnCreature,
  }) {
    return selectTrait?.call(trait);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)?
        init,
    TResult Function()? selectCreature,
    TResult Function()? goBack,
    TResult Function()? confirmCreature,
    TResult Function(CreatureTrait? trait)? selectTrait,
    TResult Function(FaCreature? creature)? tapOnCreature,
    required TResult orElse(),
  }) {
    if (selectTrait != null) {
      return selectTrait(trait);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_GoBack value) goBack,
    required TResult Function(_ConfirmCreature value) confirmCreature,
    required TResult Function(_SelectTrait value) selectTrait,
    required TResult Function(_TapOnCreature value) tapOnCreature,
  }) {
    return selectTrait(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_GoBack value)? goBack,
    TResult? Function(_ConfirmCreature value)? confirmCreature,
    TResult? Function(_SelectTrait value)? selectTrait,
    TResult? Function(_TapOnCreature value)? tapOnCreature,
  }) {
    return selectTrait?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_GoBack value)? goBack,
    TResult Function(_ConfirmCreature value)? confirmCreature,
    TResult Function(_SelectTrait value)? selectTrait,
    TResult Function(_TapOnCreature value)? tapOnCreature,
    required TResult orElse(),
  }) {
    if (selectTrait != null) {
      return selectTrait(this);
    }
    return orElse();
  }
}

abstract class _SelectTrait implements TraitExtractionEvent {
  const factory _SelectTrait(final CreatureTrait? trait) = _$SelectTraitImpl;

  CreatureTrait? get trait;

  /// Create a copy of TraitExtractionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectTraitImplCopyWith<_$SelectTraitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TapOnCreatureImplCopyWith<$Res> {
  factory _$$TapOnCreatureImplCopyWith(
          _$TapOnCreatureImpl value, $Res Function(_$TapOnCreatureImpl) then) =
      __$$TapOnCreatureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({FaCreature? creature});

  $FaCreatureCopyWith<$Res>? get creature;
}

/// @nodoc
class __$$TapOnCreatureImplCopyWithImpl<$Res>
    extends _$TraitExtractionEventCopyWithImpl<$Res, _$TapOnCreatureImpl>
    implements _$$TapOnCreatureImplCopyWith<$Res> {
  __$$TapOnCreatureImplCopyWithImpl(
      _$TapOnCreatureImpl _value, $Res Function(_$TapOnCreatureImpl) _then)
      : super(_value, _then);

  /// Create a copy of TraitExtractionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? creature = freezed,
  }) {
    return _then(_$TapOnCreatureImpl(
      freezed == creature
          ? _value.creature
          : creature // ignore: cast_nullable_to_non_nullable
              as FaCreature?,
    ));
  }

  /// Create a copy of TraitExtractionEvent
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

class _$TapOnCreatureImpl implements _TapOnCreature {
  const _$TapOnCreatureImpl(this.creature);

  @override
  final FaCreature? creature;

  @override
  String toString() {
    return 'TraitExtractionEvent.tapOnCreature(creature: $creature)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TapOnCreatureImpl &&
            (identical(other.creature, creature) ||
                other.creature == creature));
  }

  @override
  int get hashCode => Object.hash(runtimeType, creature);

  /// Create a copy of TraitExtractionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TapOnCreatureImplCopyWith<_$TapOnCreatureImpl> get copyWith =>
      __$$TapOnCreatureImplCopyWithImpl<_$TapOnCreatureImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)
        init,
    required TResult Function() selectCreature,
    required TResult Function() goBack,
    required TResult Function() confirmCreature,
    required TResult Function(CreatureTrait? trait) selectTrait,
    required TResult Function(FaCreature? creature) tapOnCreature,
  }) {
    return tapOnCreature(creature);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)?
        init,
    TResult? Function()? selectCreature,
    TResult? Function()? goBack,
    TResult? Function()? confirmCreature,
    TResult? Function(CreatureTrait? trait)? selectTrait,
    TResult? Function(FaCreature? creature)? tapOnCreature,
  }) {
    return tapOnCreature?.call(creature);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String userId, List<FaCreature> rawCreatures,
            FaItem extractor, TraitExtractuionScreenState state)?
        init,
    TResult Function()? selectCreature,
    TResult Function()? goBack,
    TResult Function()? confirmCreature,
    TResult Function(CreatureTrait? trait)? selectTrait,
    TResult Function(FaCreature? creature)? tapOnCreature,
    required TResult orElse(),
  }) {
    if (tapOnCreature != null) {
      return tapOnCreature(creature);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_SelectCreature value) selectCreature,
    required TResult Function(_GoBack value) goBack,
    required TResult Function(_ConfirmCreature value) confirmCreature,
    required TResult Function(_SelectTrait value) selectTrait,
    required TResult Function(_TapOnCreature value) tapOnCreature,
  }) {
    return tapOnCreature(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_SelectCreature value)? selectCreature,
    TResult? Function(_GoBack value)? goBack,
    TResult? Function(_ConfirmCreature value)? confirmCreature,
    TResult? Function(_SelectTrait value)? selectTrait,
    TResult? Function(_TapOnCreature value)? tapOnCreature,
  }) {
    return tapOnCreature?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_SelectCreature value)? selectCreature,
    TResult Function(_GoBack value)? goBack,
    TResult Function(_ConfirmCreature value)? confirmCreature,
    TResult Function(_SelectTrait value)? selectTrait,
    TResult Function(_TapOnCreature value)? tapOnCreature,
    required TResult orElse(),
  }) {
    if (tapOnCreature != null) {
      return tapOnCreature(this);
    }
    return orElse();
  }
}

abstract class _TapOnCreature implements TraitExtractionEvent {
  const factory _TapOnCreature(final FaCreature? creature) =
      _$TapOnCreatureImpl;

  FaCreature? get creature;

  /// Create a copy of TraitExtractionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TapOnCreatureImplCopyWith<_$TapOnCreatureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$TraitExtractionState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isConfirmLoading => throw _privateConstructorUsedError;
  bool get isError => throw _privateConstructorUsedError;
  bool get isDone => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  TraitExtractuionScreenState get screenType =>
      throw _privateConstructorUsedError;
  List<FaCreature> get creatures => throw _privateConstructorUsedError;
  List<FaCreature> get rawCreatures => throw _privateConstructorUsedError;
  List<CreatureTrait> get availableTraits => throw _privateConstructorUsedError;
  FaCreature? get selectedCreature => throw _privateConstructorUsedError;
  CreatureTrait? get selectedTrait => throw _privateConstructorUsedError;
  FaItem? get extractor => throw _privateConstructorUsedError;
  FaItem? get newExtractor => throw _privateConstructorUsedError;

  /// Create a copy of TraitExtractionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TraitExtractionStateCopyWith<TraitExtractionState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TraitExtractionStateCopyWith<$Res> {
  factory $TraitExtractionStateCopyWith(TraitExtractionState value,
          $Res Function(TraitExtractionState) then) =
      _$TraitExtractionStateCopyWithImpl<$Res, TraitExtractionState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isConfirmLoading,
      bool isError,
      bool isDone,
      String userId,
      TraitExtractuionScreenState screenType,
      List<FaCreature> creatures,
      List<FaCreature> rawCreatures,
      List<CreatureTrait> availableTraits,
      FaCreature? selectedCreature,
      CreatureTrait? selectedTrait,
      FaItem? extractor,
      FaItem? newExtractor});

  $FaCreatureCopyWith<$Res>? get selectedCreature;
  $CreatureTraitCopyWith<$Res>? get selectedTrait;
  $FaItemCopyWith<$Res>? get extractor;
  $FaItemCopyWith<$Res>? get newExtractor;
}

/// @nodoc
class _$TraitExtractionStateCopyWithImpl<$Res,
        $Val extends TraitExtractionState>
    implements $TraitExtractionStateCopyWith<$Res> {
  _$TraitExtractionStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TraitExtractionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isConfirmLoading = null,
    Object? isError = null,
    Object? isDone = null,
    Object? userId = null,
    Object? screenType = null,
    Object? creatures = null,
    Object? rawCreatures = null,
    Object? availableTraits = null,
    Object? selectedCreature = freezed,
    Object? selectedTrait = freezed,
    Object? extractor = freezed,
    Object? newExtractor = freezed,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isConfirmLoading: null == isConfirmLoading
          ? _value.isConfirmLoading
          : isConfirmLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: null == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as bool,
      isDone: null == isDone
          ? _value.isDone
          : isDone // ignore: cast_nullable_to_non_nullable
              as bool,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      screenType: null == screenType
          ? _value.screenType
          : screenType // ignore: cast_nullable_to_non_nullable
              as TraitExtractuionScreenState,
      creatures: null == creatures
          ? _value.creatures
          : creatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      rawCreatures: null == rawCreatures
          ? _value.rawCreatures
          : rawCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      availableTraits: null == availableTraits
          ? _value.availableTraits
          : availableTraits // ignore: cast_nullable_to_non_nullable
              as List<CreatureTrait>,
      selectedCreature: freezed == selectedCreature
          ? _value.selectedCreature
          : selectedCreature // ignore: cast_nullable_to_non_nullable
              as FaCreature?,
      selectedTrait: freezed == selectedTrait
          ? _value.selectedTrait
          : selectedTrait // ignore: cast_nullable_to_non_nullable
              as CreatureTrait?,
      extractor: freezed == extractor
          ? _value.extractor
          : extractor // ignore: cast_nullable_to_non_nullable
              as FaItem?,
      newExtractor: freezed == newExtractor
          ? _value.newExtractor
          : newExtractor // ignore: cast_nullable_to_non_nullable
              as FaItem?,
    ) as $Val);
  }

  /// Create a copy of TraitExtractionState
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

  /// Create a copy of TraitExtractionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CreatureTraitCopyWith<$Res>? get selectedTrait {
    if (_value.selectedTrait == null) {
      return null;
    }

    return $CreatureTraitCopyWith<$Res>(_value.selectedTrait!, (value) {
      return _then(_value.copyWith(selectedTrait: value) as $Val);
    });
  }

  /// Create a copy of TraitExtractionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaItemCopyWith<$Res>? get extractor {
    if (_value.extractor == null) {
      return null;
    }

    return $FaItemCopyWith<$Res>(_value.extractor!, (value) {
      return _then(_value.copyWith(extractor: value) as $Val);
    });
  }

  /// Create a copy of TraitExtractionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaItemCopyWith<$Res>? get newExtractor {
    if (_value.newExtractor == null) {
      return null;
    }

    return $FaItemCopyWith<$Res>(_value.newExtractor!, (value) {
      return _then(_value.copyWith(newExtractor: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TraitExtractionStateImplCopyWith<$Res>
    implements $TraitExtractionStateCopyWith<$Res> {
  factory _$$TraitExtractionStateImplCopyWith(_$TraitExtractionStateImpl value,
          $Res Function(_$TraitExtractionStateImpl) then) =
      __$$TraitExtractionStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isConfirmLoading,
      bool isError,
      bool isDone,
      String userId,
      TraitExtractuionScreenState screenType,
      List<FaCreature> creatures,
      List<FaCreature> rawCreatures,
      List<CreatureTrait> availableTraits,
      FaCreature? selectedCreature,
      CreatureTrait? selectedTrait,
      FaItem? extractor,
      FaItem? newExtractor});

  @override
  $FaCreatureCopyWith<$Res>? get selectedCreature;
  @override
  $CreatureTraitCopyWith<$Res>? get selectedTrait;
  @override
  $FaItemCopyWith<$Res>? get extractor;
  @override
  $FaItemCopyWith<$Res>? get newExtractor;
}

/// @nodoc
class __$$TraitExtractionStateImplCopyWithImpl<$Res>
    extends _$TraitExtractionStateCopyWithImpl<$Res, _$TraitExtractionStateImpl>
    implements _$$TraitExtractionStateImplCopyWith<$Res> {
  __$$TraitExtractionStateImplCopyWithImpl(_$TraitExtractionStateImpl _value,
      $Res Function(_$TraitExtractionStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of TraitExtractionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isConfirmLoading = null,
    Object? isError = null,
    Object? isDone = null,
    Object? userId = null,
    Object? screenType = null,
    Object? creatures = null,
    Object? rawCreatures = null,
    Object? availableTraits = null,
    Object? selectedCreature = freezed,
    Object? selectedTrait = freezed,
    Object? extractor = freezed,
    Object? newExtractor = freezed,
  }) {
    return _then(_$TraitExtractionStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isConfirmLoading: null == isConfirmLoading
          ? _value.isConfirmLoading
          : isConfirmLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: null == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as bool,
      isDone: null == isDone
          ? _value.isDone
          : isDone // ignore: cast_nullable_to_non_nullable
              as bool,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      screenType: null == screenType
          ? _value.screenType
          : screenType // ignore: cast_nullable_to_non_nullable
              as TraitExtractuionScreenState,
      creatures: null == creatures
          ? _value._creatures
          : creatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      rawCreatures: null == rawCreatures
          ? _value._rawCreatures
          : rawCreatures // ignore: cast_nullable_to_non_nullable
              as List<FaCreature>,
      availableTraits: null == availableTraits
          ? _value._availableTraits
          : availableTraits // ignore: cast_nullable_to_non_nullable
              as List<CreatureTrait>,
      selectedCreature: freezed == selectedCreature
          ? _value.selectedCreature
          : selectedCreature // ignore: cast_nullable_to_non_nullable
              as FaCreature?,
      selectedTrait: freezed == selectedTrait
          ? _value.selectedTrait
          : selectedTrait // ignore: cast_nullable_to_non_nullable
              as CreatureTrait?,
      extractor: freezed == extractor
          ? _value.extractor
          : extractor // ignore: cast_nullable_to_non_nullable
              as FaItem?,
      newExtractor: freezed == newExtractor
          ? _value.newExtractor
          : newExtractor // ignore: cast_nullable_to_non_nullable
              as FaItem?,
    ));
  }
}

/// @nodoc

class _$TraitExtractionStateImpl implements _TraitExtractionState {
  const _$TraitExtractionStateImpl(
      {this.isLoading = false,
      this.isConfirmLoading = false,
      this.isError = false,
      this.isDone = false,
      this.userId = '',
      this.screenType = TraitExtractuionScreenState.traitExtractionSelection,
      final List<FaCreature> creatures = const <FaCreature>[],
      final List<FaCreature> rawCreatures = const <FaCreature>[],
      final List<CreatureTrait> availableTraits = const <CreatureTrait>[],
      this.selectedCreature = null,
      this.selectedTrait = null,
      this.extractor = null,
      this.newExtractor = null})
      : _creatures = creatures,
        _rawCreatures = rawCreatures,
        _availableTraits = availableTraits;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isConfirmLoading;
  @override
  @JsonKey()
  final bool isError;
  @override
  @JsonKey()
  final bool isDone;
  @override
  @JsonKey()
  final String userId;
  @override
  @JsonKey()
  final TraitExtractuionScreenState screenType;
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

  final List<CreatureTrait> _availableTraits;
  @override
  @JsonKey()
  List<CreatureTrait> get availableTraits {
    if (_availableTraits is EqualUnmodifiableListView) return _availableTraits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_availableTraits);
  }

  @override
  @JsonKey()
  final FaCreature? selectedCreature;
  @override
  @JsonKey()
  final CreatureTrait? selectedTrait;
  @override
  @JsonKey()
  final FaItem? extractor;
  @override
  @JsonKey()
  final FaItem? newExtractor;

  @override
  String toString() {
    return 'TraitExtractionState(isLoading: $isLoading, isConfirmLoading: $isConfirmLoading, isError: $isError, isDone: $isDone, userId: $userId, screenType: $screenType, creatures: $creatures, rawCreatures: $rawCreatures, availableTraits: $availableTraits, selectedCreature: $selectedCreature, selectedTrait: $selectedTrait, extractor: $extractor, newExtractor: $newExtractor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TraitExtractionStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isConfirmLoading, isConfirmLoading) ||
                other.isConfirmLoading == isConfirmLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isDone, isDone) || other.isDone == isDone) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.screenType, screenType) ||
                other.screenType == screenType) &&
            const DeepCollectionEquality()
                .equals(other._creatures, _creatures) &&
            const DeepCollectionEquality()
                .equals(other._rawCreatures, _rawCreatures) &&
            const DeepCollectionEquality()
                .equals(other._availableTraits, _availableTraits) &&
            (identical(other.selectedCreature, selectedCreature) ||
                other.selectedCreature == selectedCreature) &&
            (identical(other.selectedTrait, selectedTrait) ||
                other.selectedTrait == selectedTrait) &&
            (identical(other.extractor, extractor) ||
                other.extractor == extractor) &&
            (identical(other.newExtractor, newExtractor) ||
                other.newExtractor == newExtractor));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isConfirmLoading,
      isError,
      isDone,
      userId,
      screenType,
      const DeepCollectionEquality().hash(_creatures),
      const DeepCollectionEquality().hash(_rawCreatures),
      const DeepCollectionEquality().hash(_availableTraits),
      selectedCreature,
      selectedTrait,
      extractor,
      newExtractor);

  /// Create a copy of TraitExtractionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TraitExtractionStateImplCopyWith<_$TraitExtractionStateImpl>
      get copyWith =>
          __$$TraitExtractionStateImplCopyWithImpl<_$TraitExtractionStateImpl>(
              this, _$identity);
}

abstract class _TraitExtractionState implements TraitExtractionState {
  const factory _TraitExtractionState(
      {final bool isLoading,
      final bool isConfirmLoading,
      final bool isError,
      final bool isDone,
      final String userId,
      final TraitExtractuionScreenState screenType,
      final List<FaCreature> creatures,
      final List<FaCreature> rawCreatures,
      final List<CreatureTrait> availableTraits,
      final FaCreature? selectedCreature,
      final CreatureTrait? selectedTrait,
      final FaItem? extractor,
      final FaItem? newExtractor}) = _$TraitExtractionStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isConfirmLoading;
  @override
  bool get isError;
  @override
  bool get isDone;
  @override
  String get userId;
  @override
  TraitExtractuionScreenState get screenType;
  @override
  List<FaCreature> get creatures;
  @override
  List<FaCreature> get rawCreatures;
  @override
  List<CreatureTrait> get availableTraits;
  @override
  FaCreature? get selectedCreature;
  @override
  CreatureTrait? get selectedTrait;
  @override
  FaItem? get extractor;
  @override
  FaItem? get newExtractor;

  /// Create a copy of TraitExtractionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TraitExtractionStateImplCopyWith<_$TraitExtractionStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
