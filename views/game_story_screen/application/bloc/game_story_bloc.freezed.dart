// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_story_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$GameStoryEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() init,
    required TResult Function(String storyId) playStoryDialog,
    required TResult Function(String storyId) alwaysPlayStoryDialo,
    required TResult Function() proggressToNextPhase,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? init,
    TResult? Function(String storyId)? playStoryDialog,
    TResult? Function(String storyId)? alwaysPlayStoryDialo,
    TResult? Function()? proggressToNextPhase,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? init,
    TResult Function(String storyId)? playStoryDialog,
    TResult Function(String storyId)? alwaysPlayStoryDialo,
    TResult Function()? proggressToNextPhase,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_PlayStoryDialog value) playStoryDialog,
    required TResult Function(_AlwaysPlayStoryDialo value) alwaysPlayStoryDialo,
    required TResult Function(_ProggressToNextPhase value) proggressToNextPhase,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_PlayStoryDialog value)? playStoryDialog,
    TResult? Function(_AlwaysPlayStoryDialo value)? alwaysPlayStoryDialo,
    TResult? Function(_ProggressToNextPhase value)? proggressToNextPhase,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_PlayStoryDialog value)? playStoryDialog,
    TResult Function(_AlwaysPlayStoryDialo value)? alwaysPlayStoryDialo,
    TResult Function(_ProggressToNextPhase value)? proggressToNextPhase,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameStoryEventCopyWith<$Res> {
  factory $GameStoryEventCopyWith(
          GameStoryEvent value, $Res Function(GameStoryEvent) then) =
      _$GameStoryEventCopyWithImpl<$Res, GameStoryEvent>;
}

/// @nodoc
class _$GameStoryEventCopyWithImpl<$Res, $Val extends GameStoryEvent>
    implements $GameStoryEventCopyWith<$Res> {
  _$GameStoryEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GameStoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitImplCopyWith<$Res> {
  factory _$$InitImplCopyWith(
          _$InitImpl value, $Res Function(_$InitImpl) then) =
      __$$InitImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitImplCopyWithImpl<$Res>
    extends _$GameStoryEventCopyWithImpl<$Res, _$InitImpl>
    implements _$$InitImplCopyWith<$Res> {
  __$$InitImplCopyWithImpl(_$InitImpl _value, $Res Function(_$InitImpl) _then)
      : super(_value, _then);

  /// Create a copy of GameStoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitImpl implements _Init {
  const _$InitImpl();

  @override
  String toString() {
    return 'GameStoryEvent.init()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() init,
    required TResult Function(String storyId) playStoryDialog,
    required TResult Function(String storyId) alwaysPlayStoryDialo,
    required TResult Function() proggressToNextPhase,
  }) {
    return init();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? init,
    TResult? Function(String storyId)? playStoryDialog,
    TResult? Function(String storyId)? alwaysPlayStoryDialo,
    TResult? Function()? proggressToNextPhase,
  }) {
    return init?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? init,
    TResult Function(String storyId)? playStoryDialog,
    TResult Function(String storyId)? alwaysPlayStoryDialo,
    TResult Function()? proggressToNextPhase,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_PlayStoryDialog value) playStoryDialog,
    required TResult Function(_AlwaysPlayStoryDialo value) alwaysPlayStoryDialo,
    required TResult Function(_ProggressToNextPhase value) proggressToNextPhase,
  }) {
    return init(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_PlayStoryDialog value)? playStoryDialog,
    TResult? Function(_AlwaysPlayStoryDialo value)? alwaysPlayStoryDialo,
    TResult? Function(_ProggressToNextPhase value)? proggressToNextPhase,
  }) {
    return init?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_PlayStoryDialog value)? playStoryDialog,
    TResult Function(_AlwaysPlayStoryDialo value)? alwaysPlayStoryDialo,
    TResult Function(_ProggressToNextPhase value)? proggressToNextPhase,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(this);
    }
    return orElse();
  }
}

abstract class _Init implements GameStoryEvent {
  const factory _Init() = _$InitImpl;
}

/// @nodoc
abstract class _$$PlayStoryDialogImplCopyWith<$Res> {
  factory _$$PlayStoryDialogImplCopyWith(_$PlayStoryDialogImpl value,
          $Res Function(_$PlayStoryDialogImpl) then) =
      __$$PlayStoryDialogImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String storyId});
}

/// @nodoc
class __$$PlayStoryDialogImplCopyWithImpl<$Res>
    extends _$GameStoryEventCopyWithImpl<$Res, _$PlayStoryDialogImpl>
    implements _$$PlayStoryDialogImplCopyWith<$Res> {
  __$$PlayStoryDialogImplCopyWithImpl(
      _$PlayStoryDialogImpl _value, $Res Function(_$PlayStoryDialogImpl) _then)
      : super(_value, _then);

  /// Create a copy of GameStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storyId = null,
  }) {
    return _then(_$PlayStoryDialogImpl(
      null == storyId
          ? _value.storyId
          : storyId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$PlayStoryDialogImpl implements _PlayStoryDialog {
  const _$PlayStoryDialogImpl(this.storyId);

  @override
  final String storyId;

  @override
  String toString() {
    return 'GameStoryEvent.playStoryDialog(storyId: $storyId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayStoryDialogImpl &&
            (identical(other.storyId, storyId) || other.storyId == storyId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storyId);

  /// Create a copy of GameStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayStoryDialogImplCopyWith<_$PlayStoryDialogImpl> get copyWith =>
      __$$PlayStoryDialogImplCopyWithImpl<_$PlayStoryDialogImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() init,
    required TResult Function(String storyId) playStoryDialog,
    required TResult Function(String storyId) alwaysPlayStoryDialo,
    required TResult Function() proggressToNextPhase,
  }) {
    return playStoryDialog(storyId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? init,
    TResult? Function(String storyId)? playStoryDialog,
    TResult? Function(String storyId)? alwaysPlayStoryDialo,
    TResult? Function()? proggressToNextPhase,
  }) {
    return playStoryDialog?.call(storyId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? init,
    TResult Function(String storyId)? playStoryDialog,
    TResult Function(String storyId)? alwaysPlayStoryDialo,
    TResult Function()? proggressToNextPhase,
    required TResult orElse(),
  }) {
    if (playStoryDialog != null) {
      return playStoryDialog(storyId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_PlayStoryDialog value) playStoryDialog,
    required TResult Function(_AlwaysPlayStoryDialo value) alwaysPlayStoryDialo,
    required TResult Function(_ProggressToNextPhase value) proggressToNextPhase,
  }) {
    return playStoryDialog(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_PlayStoryDialog value)? playStoryDialog,
    TResult? Function(_AlwaysPlayStoryDialo value)? alwaysPlayStoryDialo,
    TResult? Function(_ProggressToNextPhase value)? proggressToNextPhase,
  }) {
    return playStoryDialog?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_PlayStoryDialog value)? playStoryDialog,
    TResult Function(_AlwaysPlayStoryDialo value)? alwaysPlayStoryDialo,
    TResult Function(_ProggressToNextPhase value)? proggressToNextPhase,
    required TResult orElse(),
  }) {
    if (playStoryDialog != null) {
      return playStoryDialog(this);
    }
    return orElse();
  }
}

abstract class _PlayStoryDialog implements GameStoryEvent {
  const factory _PlayStoryDialog(final String storyId) = _$PlayStoryDialogImpl;

  String get storyId;

  /// Create a copy of GameStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlayStoryDialogImplCopyWith<_$PlayStoryDialogImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AlwaysPlayStoryDialoImplCopyWith<$Res> {
  factory _$$AlwaysPlayStoryDialoImplCopyWith(_$AlwaysPlayStoryDialoImpl value,
          $Res Function(_$AlwaysPlayStoryDialoImpl) then) =
      __$$AlwaysPlayStoryDialoImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String storyId});
}

/// @nodoc
class __$$AlwaysPlayStoryDialoImplCopyWithImpl<$Res>
    extends _$GameStoryEventCopyWithImpl<$Res, _$AlwaysPlayStoryDialoImpl>
    implements _$$AlwaysPlayStoryDialoImplCopyWith<$Res> {
  __$$AlwaysPlayStoryDialoImplCopyWithImpl(_$AlwaysPlayStoryDialoImpl _value,
      $Res Function(_$AlwaysPlayStoryDialoImpl) _then)
      : super(_value, _then);

  /// Create a copy of GameStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storyId = null,
  }) {
    return _then(_$AlwaysPlayStoryDialoImpl(
      null == storyId
          ? _value.storyId
          : storyId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$AlwaysPlayStoryDialoImpl implements _AlwaysPlayStoryDialo {
  const _$AlwaysPlayStoryDialoImpl(this.storyId);

  @override
  final String storyId;

  @override
  String toString() {
    return 'GameStoryEvent.alwaysPlayStoryDialo(storyId: $storyId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AlwaysPlayStoryDialoImpl &&
            (identical(other.storyId, storyId) || other.storyId == storyId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storyId);

  /// Create a copy of GameStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AlwaysPlayStoryDialoImplCopyWith<_$AlwaysPlayStoryDialoImpl>
      get copyWith =>
          __$$AlwaysPlayStoryDialoImplCopyWithImpl<_$AlwaysPlayStoryDialoImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() init,
    required TResult Function(String storyId) playStoryDialog,
    required TResult Function(String storyId) alwaysPlayStoryDialo,
    required TResult Function() proggressToNextPhase,
  }) {
    return alwaysPlayStoryDialo(storyId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? init,
    TResult? Function(String storyId)? playStoryDialog,
    TResult? Function(String storyId)? alwaysPlayStoryDialo,
    TResult? Function()? proggressToNextPhase,
  }) {
    return alwaysPlayStoryDialo?.call(storyId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? init,
    TResult Function(String storyId)? playStoryDialog,
    TResult Function(String storyId)? alwaysPlayStoryDialo,
    TResult Function()? proggressToNextPhase,
    required TResult orElse(),
  }) {
    if (alwaysPlayStoryDialo != null) {
      return alwaysPlayStoryDialo(storyId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_PlayStoryDialog value) playStoryDialog,
    required TResult Function(_AlwaysPlayStoryDialo value) alwaysPlayStoryDialo,
    required TResult Function(_ProggressToNextPhase value) proggressToNextPhase,
  }) {
    return alwaysPlayStoryDialo(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_PlayStoryDialog value)? playStoryDialog,
    TResult? Function(_AlwaysPlayStoryDialo value)? alwaysPlayStoryDialo,
    TResult? Function(_ProggressToNextPhase value)? proggressToNextPhase,
  }) {
    return alwaysPlayStoryDialo?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_PlayStoryDialog value)? playStoryDialog,
    TResult Function(_AlwaysPlayStoryDialo value)? alwaysPlayStoryDialo,
    TResult Function(_ProggressToNextPhase value)? proggressToNextPhase,
    required TResult orElse(),
  }) {
    if (alwaysPlayStoryDialo != null) {
      return alwaysPlayStoryDialo(this);
    }
    return orElse();
  }
}

abstract class _AlwaysPlayStoryDialo implements GameStoryEvent {
  const factory _AlwaysPlayStoryDialo(final String storyId) =
      _$AlwaysPlayStoryDialoImpl;

  String get storyId;

  /// Create a copy of GameStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AlwaysPlayStoryDialoImplCopyWith<_$AlwaysPlayStoryDialoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ProggressToNextPhaseImplCopyWith<$Res> {
  factory _$$ProggressToNextPhaseImplCopyWith(_$ProggressToNextPhaseImpl value,
          $Res Function(_$ProggressToNextPhaseImpl) then) =
      __$$ProggressToNextPhaseImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ProggressToNextPhaseImplCopyWithImpl<$Res>
    extends _$GameStoryEventCopyWithImpl<$Res, _$ProggressToNextPhaseImpl>
    implements _$$ProggressToNextPhaseImplCopyWith<$Res> {
  __$$ProggressToNextPhaseImplCopyWithImpl(_$ProggressToNextPhaseImpl _value,
      $Res Function(_$ProggressToNextPhaseImpl) _then)
      : super(_value, _then);

  /// Create a copy of GameStoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ProggressToNextPhaseImpl implements _ProggressToNextPhase {
  const _$ProggressToNextPhaseImpl();

  @override
  String toString() {
    return 'GameStoryEvent.proggressToNextPhase()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProggressToNextPhaseImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() init,
    required TResult Function(String storyId) playStoryDialog,
    required TResult Function(String storyId) alwaysPlayStoryDialo,
    required TResult Function() proggressToNextPhase,
  }) {
    return proggressToNextPhase();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? init,
    TResult? Function(String storyId)? playStoryDialog,
    TResult? Function(String storyId)? alwaysPlayStoryDialo,
    TResult? Function()? proggressToNextPhase,
  }) {
    return proggressToNextPhase?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? init,
    TResult Function(String storyId)? playStoryDialog,
    TResult Function(String storyId)? alwaysPlayStoryDialo,
    TResult Function()? proggressToNextPhase,
    required TResult orElse(),
  }) {
    if (proggressToNextPhase != null) {
      return proggressToNextPhase();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Init value) init,
    required TResult Function(_PlayStoryDialog value) playStoryDialog,
    required TResult Function(_AlwaysPlayStoryDialo value) alwaysPlayStoryDialo,
    required TResult Function(_ProggressToNextPhase value) proggressToNextPhase,
  }) {
    return proggressToNextPhase(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Init value)? init,
    TResult? Function(_PlayStoryDialog value)? playStoryDialog,
    TResult? Function(_AlwaysPlayStoryDialo value)? alwaysPlayStoryDialo,
    TResult? Function(_ProggressToNextPhase value)? proggressToNextPhase,
  }) {
    return proggressToNextPhase?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Init value)? init,
    TResult Function(_PlayStoryDialog value)? playStoryDialog,
    TResult Function(_AlwaysPlayStoryDialo value)? alwaysPlayStoryDialo,
    TResult Function(_ProggressToNextPhase value)? proggressToNextPhase,
    required TResult orElse(),
  }) {
    if (proggressToNextPhase != null) {
      return proggressToNextPhase(this);
    }
    return orElse();
  }
}

abstract class _ProggressToNextPhase implements GameStoryEvent {
  const factory _ProggressToNextPhase() = _$ProggressToNextPhaseImpl;
}

/// @nodoc
mixin _$GameStoryState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isError => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  List<FaStoryScene> get stories => throw _privateConstructorUsedError;
  FaStoryScene? get selectedStory => throw _privateConstructorUsedError;
  FaStorySceneStep? get selectedStoryStep => throw _privateConstructorUsedError;
  FaStorySceneStepPhase? get selectedStoryStepPhase =>
      throw _privateConstructorUsedError;

  /// Create a copy of GameStoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GameStoryStateCopyWith<GameStoryState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameStoryStateCopyWith<$Res> {
  factory $GameStoryStateCopyWith(
          GameStoryState value, $Res Function(GameStoryState) then) =
      _$GameStoryStateCopyWithImpl<$Res, GameStoryState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isError,
      bool isCompleted,
      String userId,
      List<FaStoryScene> stories,
      FaStoryScene? selectedStory,
      FaStorySceneStep? selectedStoryStep,
      FaStorySceneStepPhase? selectedStoryStepPhase});

  $FaStorySceneCopyWith<$Res>? get selectedStory;
  $FaStorySceneStepCopyWith<$Res>? get selectedStoryStep;
  $FaStorySceneStepPhaseCopyWith<$Res>? get selectedStoryStepPhase;
}

/// @nodoc
class _$GameStoryStateCopyWithImpl<$Res, $Val extends GameStoryState>
    implements $GameStoryStateCopyWith<$Res> {
  _$GameStoryStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GameStoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? isCompleted = null,
    Object? userId = null,
    Object? stories = null,
    Object? selectedStory = freezed,
    Object? selectedStoryStep = freezed,
    Object? selectedStoryStepPhase = freezed,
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
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      stories: null == stories
          ? _value.stories
          : stories // ignore: cast_nullable_to_non_nullable
              as List<FaStoryScene>,
      selectedStory: freezed == selectedStory
          ? _value.selectedStory
          : selectedStory // ignore: cast_nullable_to_non_nullable
              as FaStoryScene?,
      selectedStoryStep: freezed == selectedStoryStep
          ? _value.selectedStoryStep
          : selectedStoryStep // ignore: cast_nullable_to_non_nullable
              as FaStorySceneStep?,
      selectedStoryStepPhase: freezed == selectedStoryStepPhase
          ? _value.selectedStoryStepPhase
          : selectedStoryStepPhase // ignore: cast_nullable_to_non_nullable
              as FaStorySceneStepPhase?,
    ) as $Val);
  }

  /// Create a copy of GameStoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaStorySceneCopyWith<$Res>? get selectedStory {
    if (_value.selectedStory == null) {
      return null;
    }

    return $FaStorySceneCopyWith<$Res>(_value.selectedStory!, (value) {
      return _then(_value.copyWith(selectedStory: value) as $Val);
    });
  }

  /// Create a copy of GameStoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaStorySceneStepCopyWith<$Res>? get selectedStoryStep {
    if (_value.selectedStoryStep == null) {
      return null;
    }

    return $FaStorySceneStepCopyWith<$Res>(_value.selectedStoryStep!, (value) {
      return _then(_value.copyWith(selectedStoryStep: value) as $Val);
    });
  }

  /// Create a copy of GameStoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FaStorySceneStepPhaseCopyWith<$Res>? get selectedStoryStepPhase {
    if (_value.selectedStoryStepPhase == null) {
      return null;
    }

    return $FaStorySceneStepPhaseCopyWith<$Res>(_value.selectedStoryStepPhase!,
        (value) {
      return _then(_value.copyWith(selectedStoryStepPhase: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GameStoryStateImplCopyWith<$Res>
    implements $GameStoryStateCopyWith<$Res> {
  factory _$$GameStoryStateImplCopyWith(_$GameStoryStateImpl value,
          $Res Function(_$GameStoryStateImpl) then) =
      __$$GameStoryStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isError,
      bool isCompleted,
      String userId,
      List<FaStoryScene> stories,
      FaStoryScene? selectedStory,
      FaStorySceneStep? selectedStoryStep,
      FaStorySceneStepPhase? selectedStoryStepPhase});

  @override
  $FaStorySceneCopyWith<$Res>? get selectedStory;
  @override
  $FaStorySceneStepCopyWith<$Res>? get selectedStoryStep;
  @override
  $FaStorySceneStepPhaseCopyWith<$Res>? get selectedStoryStepPhase;
}

/// @nodoc
class __$$GameStoryStateImplCopyWithImpl<$Res>
    extends _$GameStoryStateCopyWithImpl<$Res, _$GameStoryStateImpl>
    implements _$$GameStoryStateImplCopyWith<$Res> {
  __$$GameStoryStateImplCopyWithImpl(
      _$GameStoryStateImpl _value, $Res Function(_$GameStoryStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of GameStoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = null,
    Object? isCompleted = null,
    Object? userId = null,
    Object? stories = null,
    Object? selectedStory = freezed,
    Object? selectedStoryStep = freezed,
    Object? selectedStoryStepPhase = freezed,
  }) {
    return _then(_$GameStoryStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: null == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as bool,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      stories: null == stories
          ? _value._stories
          : stories // ignore: cast_nullable_to_non_nullable
              as List<FaStoryScene>,
      selectedStory: freezed == selectedStory
          ? _value.selectedStory
          : selectedStory // ignore: cast_nullable_to_non_nullable
              as FaStoryScene?,
      selectedStoryStep: freezed == selectedStoryStep
          ? _value.selectedStoryStep
          : selectedStoryStep // ignore: cast_nullable_to_non_nullable
              as FaStorySceneStep?,
      selectedStoryStepPhase: freezed == selectedStoryStepPhase
          ? _value.selectedStoryStepPhase
          : selectedStoryStepPhase // ignore: cast_nullable_to_non_nullable
              as FaStorySceneStepPhase?,
    ));
  }
}

/// @nodoc

class _$GameStoryStateImpl implements _GameStoryState {
  const _$GameStoryStateImpl(
      {this.isLoading = false,
      this.isError = false,
      this.isCompleted = false,
      this.userId = '',
      final List<FaStoryScene> stories = const <FaStoryScene>[],
      this.selectedStory = null,
      this.selectedStoryStep = null,
      this.selectedStoryStepPhase = null})
      : _stories = stories;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isError;
  @override
  @JsonKey()
  final bool isCompleted;
  @override
  @JsonKey()
  final String userId;
  final List<FaStoryScene> _stories;
  @override
  @JsonKey()
  List<FaStoryScene> get stories {
    if (_stories is EqualUnmodifiableListView) return _stories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stories);
  }

  @override
  @JsonKey()
  final FaStoryScene? selectedStory;
  @override
  @JsonKey()
  final FaStorySceneStep? selectedStoryStep;
  @override
  @JsonKey()
  final FaStorySceneStepPhase? selectedStoryStepPhase;

  @override
  String toString() {
    return 'GameStoryState(isLoading: $isLoading, isError: $isError, isCompleted: $isCompleted, userId: $userId, stories: $stories, selectedStory: $selectedStory, selectedStoryStep: $selectedStoryStep, selectedStoryStepPhase: $selectedStoryStepPhase)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameStoryStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            const DeepCollectionEquality().equals(other._stories, _stories) &&
            (identical(other.selectedStory, selectedStory) ||
                other.selectedStory == selectedStory) &&
            (identical(other.selectedStoryStep, selectedStoryStep) ||
                other.selectedStoryStep == selectedStoryStep) &&
            (identical(other.selectedStoryStepPhase, selectedStoryStepPhase) ||
                other.selectedStoryStepPhase == selectedStoryStepPhase));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isError,
      isCompleted,
      userId,
      const DeepCollectionEquality().hash(_stories),
      selectedStory,
      selectedStoryStep,
      selectedStoryStepPhase);

  /// Create a copy of GameStoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GameStoryStateImplCopyWith<_$GameStoryStateImpl> get copyWith =>
      __$$GameStoryStateImplCopyWithImpl<_$GameStoryStateImpl>(
          this, _$identity);
}

abstract class _GameStoryState implements GameStoryState {
  const factory _GameStoryState(
          {final bool isLoading,
          final bool isError,
          final bool isCompleted,
          final String userId,
          final List<FaStoryScene> stories,
          final FaStoryScene? selectedStory,
          final FaStorySceneStep? selectedStoryStep,
          final FaStorySceneStepPhase? selectedStoryStepPhase}) =
      _$GameStoryStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isError;
  @override
  bool get isCompleted;
  @override
  String get userId;
  @override
  List<FaStoryScene> get stories;
  @override
  FaStoryScene? get selectedStory;
  @override
  FaStorySceneStep? get selectedStoryStep;
  @override
  FaStorySceneStepPhase? get selectedStoryStepPhase;

  /// Create a copy of GameStoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GameStoryStateImplCopyWith<_$GameStoryStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
