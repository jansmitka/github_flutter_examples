import 'dart:math' as math;

import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/settings/constants/images.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/domain/models/fa_map_graph.dart';
import 'package:fantarise/src/views/map_screen/application/bloc/map_bloc.dart';
import 'package:fantarise/src/views/map_screen/presentation/components/map_layout.dart';
import 'package:fantarise/src/views/map_screen/presentation/components/player_map_detail/traveling_container.dart';
import 'package:fantarise/src/views/map_screen/presentation/components/player_map_detail/user_map_detail_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vector_math/vector_math_64.dart' as vector_math;

class MapScreen extends StatefulWidget {
  final FAUser user;
  final FaLoadout loadout;
  final List<FaItem> inventory;
  const MapScreen({
    super.key,
    required this.user,
    required this.loadout,
    required this.inventory,
  });

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late final MapBloc bloc = getIt<MapBloc>();
  final TransformationController _controller = TransformationController();
  Size? _imageSize;
  Size? _lastViewport;
  String? _lastCenteredLocation;
  double? _lastInitialScale;

  static const double _minZoomValue = 0.1;
  static const double _maxZoomValue = 0.7;
  static const double _defaultZoomValue = 0.3;

  @override
  void initState() {
    super.initState();
    _resolveImageSize();
    bloc.add(MapEvent.init(
      widget.user,
      widget.loadout,
      widget.inventory,
    ));
  }

  void _resolveImageSize() {
    final stream =
        const AssetImage(FAImages.mainMap).resolve(const ImageConfiguration());
    late final ImageStreamListener listener;
    listener = ImageStreamListener(
      (info, _) {
        if (!mounted) {
          stream.removeListener(listener);
          return;
        }
        setState(() {
          _imageSize = Size(
            info.image.width.toDouble(),
            info.image.height.toDouble(),
          );
        });
        stream.removeListener(listener);
      },
      onError: (_, __) {
        stream.removeListener(listener);
      },
    );
    stream.addListener(listener);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _minScaleFor(Size viewport, Size image) {
    final scaleX = viewport.width / image.width;
    final scaleY = viewport.height / image.height;
    return math.max(scaleX, scaleY);
  }

  double _scaleForZoomValue(double zoomValue, double fitScale) {
    final clamped = zoomValue.clamp(_minZoomValue, _maxZoomValue);
    return fitScale / clamped;
  }

  void _setInitialTransform(
    Size viewport,
    Size image,
    double scale,
    Offset? focusPoint,
    String? locationId,
  ) {
    if (_lastViewport == viewport &&
        _lastCenteredLocation == locationId &&
        _lastInitialScale == scale) {
      return;
    }
    _lastViewport = viewport;
    _lastCenteredLocation = locationId;
    _lastInitialScale = scale;
    final target = focusPoint ?? Offset(image.width / 2, image.height / 2);
    final dx = viewport.width / 2 - target.dx * scale;
    final dy = viewport.height / 2 - target.dy * scale;
    _controller.value = Matrix4.identity()
      ..translate(vector_math.Vector3(dx, dy, 0))
      ..scale(vector_math.Vector3(scale, scale, 1));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc,
      child: Scaffold(
          backgroundColor: FAColors.generalBg,
          floatingActionButton: const UserMapDetailContainer(),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          body: BlocBuilder<MapBloc, MapState>(
            builder: (context, state) {
              return LayoutBuilder(
                builder: (context, constraints) {
                  final viewport =
                      Size(constraints.maxWidth, constraints.maxHeight);
                  _lastViewport = viewport;
                  if (_imageSize == null) {
                    return SizedBox.expand(
                      child: Image.asset(
                        FAImages.mainMap,
                        fit: BoxFit.cover,
                      ),
                    );
                  }
                  final fitScale = _minScaleFor(viewport, _imageSize!);
                  final minScale = _scaleForZoomValue(_maxZoomValue, fitScale);
                  final focusNode =
                      state.mapGraph?.nodeById[state.user?.currentMapLocation];
                  final focusPoint = focusNode == null
                      ? null
                      : Offset(
                          focusNode.x * _imageSize!.width,
                          focusNode.y * _imageSize!.height,
                        );
                  final effectiveMinScale = minScale;
                  final rawMaxScale =
                      _scaleForZoomValue(_minZoomValue, fitScale);
                  final maxScale = math.max(effectiveMinScale, rawMaxScale);
                  final initialScale = math.max(
                    effectiveMinScale,
                    _scaleForZoomValue(_defaultZoomValue, fitScale),
                  );
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted && _imageSize != null) {
                      _setInitialTransform(
                        viewport,
                        _imageSize!,
                        initialScale,
                        focusPoint,
                        state.user?.currentMapLocation,
                      );
                    }
                  });
                  return Stack(
                    children: [
                      InteractiveViewer(
                        transformationController: _controller,
                        minScale: effectiveMinScale,
                        maxScale: maxScale,
                        boundaryMargin: EdgeInsets.zero,
                        clipBehavior: Clip.hardEdge,
                        constrained: false,
                        child: SizedBox(
                          width: _imageSize!.width,
                          height: _imageSize!.height,
                          child: Stack(
                            children: [
                              GestureDetector(
                                onTap: () => context
                                    .read<MapBloc>()
                                    .add(const MapEvent.unselect()),
                                child: Image.asset(
                                  FAImages.mainMap,
                                  fit: BoxFit.fill,
                                ),
                              ),
                              Positioned.fill(
                                child: AnimatedBuilder(
                                  animation: _controller,
                                  builder: (context, _) {
                                    final rawScale =
                                        _controller.value.getMaxScaleOnAxis();
                                    final zoomScale = effectiveMinScale > 0
                                        ? rawScale / effectiveMinScale
                                        : rawScale;
                                    return MapLayoutComponent(
                                      zoomScale: zoomScale,
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // if (state.isTraveling)
                      const Positioned(
                        top: 70,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: TravelingContainer(),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          )),
    );
  }
}
