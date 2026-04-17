import 'package:fantarise/src/domain/models/fa_map_graph.dart';
import 'package:fantarise/src/domain/database/firebase_collections.dart';
import 'package:fantarise/src/settings/clock_service.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/map_screen/application/bloc/map_bloc.dart';
import 'package:fantarise/src/views/map_screen/presentation/widgets/node_map_detail_container.dart';
import 'package:fantarise/src/widgetbook/images/network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const double _mapUiScale = 5.0;

class MapLayoutComponent extends StatefulWidget {
  final ValueChanged<FaMapNode>? onNodeTap;
  final double zoomScale;
  final double labelZoomThreshold;

  const MapLayoutComponent({
    super.key,
    this.onNodeTap,
    this.zoomScale = 1.0,
    this.labelZoomThreshold = 2.0,
  });

  @override
  State<MapLayoutComponent> createState() => _MapLayoutComponentState();
}

class _MapLayoutComponentState extends State<MapLayoutComponent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseScale;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _pulseScale = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapBloc, MapState>(
      builder: (context, state) {
        final mapGraph = state.mapGraph;
        final currentLocation = state.user?.currentMapLocation;
        final selectedNodeId = state.selectedNode?.id;
        if (mapGraph == null) {
          return const SizedBox.shrink();
        }
        return LayoutBuilder(
          builder: (context, constraints) {
            return AnimatedBuilder(
              animation: _pulseController,
              builder: (context, _) {
                final width = constraints.maxWidth;
                final height = constraints.maxHeight;
                if (width <= 0 || height <= 0) {
                  return const SizedBox.shrink();
                }
                const baseNodeSize = 20.0 * _mapUiScale;
                const baseBorderWidth = 2.0 * _mapUiScale;
                const baseLabelFontSize = 11.0 * _mapUiScale;
                const baseLabelPaddingX = 12.0 * _mapUiScale;
                const baseLabelPaddingY = 6.0 * _mapUiScale;
                const baseLabelGap = 10.0 * _mapUiScale;
                const baseLabelRadius = 8.0 * _mapUiScale;
                const baseLabelBorderWidth = 2.0 * _mapUiScale;
                final safeZoom = widget.zoomScale <= 0 ? 1.0 : widget.zoomScale;
                final nodeSize = baseNodeSize / safeZoom;
                final nodeRadius = nodeSize / 2;
                final borderWidth = baseBorderWidth / safeZoom;
                final activeScale =
                    currentLocation == null ? 1.0 : _pulseScale.value;
                final baseActiveSize = nodeSize * 2;
                final nodeSizeById = <String, double>{
                  for (final node in mapGraph.nodes)
                    node.id:
                        currentLocation == node.id ? baseActiveSize : nodeSize,
                };
                final labelNodeRadiusById = <String, double>{
                  for (final node in mapGraph.nodes)
                    node.id: (currentLocation == node.id
                            ? baseActiveSize
                            : nodeSize) /
                        2,
                };
                final nodeRadiusById = <String, double>{
                  for (final node in mapGraph.nodes)
                    node.id: (currentLocation == node.id
                            ? baseActiveSize * activeScale
                            : nodeSize) /
                        2,
                };
                final showLabels = safeZoom >= widget.labelZoomThreshold;
                final labelFontSize = baseLabelFontSize / safeZoom;
                final labelPadding = EdgeInsets.symmetric(
                  horizontal: baseLabelPaddingX / safeZoom,
                  vertical: baseLabelPaddingY / safeZoom,
                );
                final labelGap = baseLabelGap / safeZoom;
                final labelRadius = baseLabelRadius / safeZoom;
                final labelBorderWidth = baseLabelBorderWidth / safeZoom;
                final labelOffsetY =
                    (baseLabelFontSize + baseLabelPaddingY * 2) / 2 / safeZoom;
                final viewportSize = Size(width, height);
                final travelEdgeIds =
                    state.edgesToTravel.map((edge) => edge.id).toSet();
                final remainingTravelEdgeIds = <String>{};
                final travelSchedule = state.user?.travel;
                if (state.isTraveling &&
                    travelSchedule != null &&
                    travelSchedule.isNotEmpty &&
                    currentLocation != null) {
                  final now = getIt<FAClock>().nowUtc();
                  final sortedSchedule = travelSchedule.entries.toList()
                    ..sort((a, b) {
                      final aDepart = a.value[UserField.depart];
                      final bDepart = b.value[UserField.depart];
                      if (aDepart == null && bDepart == null) {
                        return 0;
                      }
                      if (aDepart == null) {
                        return -1;
                      }
                      if (bDepart == null) {
                        return 1;
                      }
                      return aDepart.compareTo(bDepart);
                    });
                  final edgesFromNode = mapGraph.edgesFromNode;
                  var fromNodeId = currentLocation;
                  for (final entry in sortedSchedule) {
                    final toNodeId = entry.key;
                    final arriveAt = entry.value[UserField.arrive];
                    if (arriveAt == null || !arriveAt.isAfter(now)) {
                      fromNodeId = toNodeId;
                      continue;
                    }
                    final edges = edgesFromNode[fromNodeId];
                    if (edges == null) {
                      fromNodeId = toNodeId;
                      continue;
                    }
                    FaMapEdge? matchingEdge;
                    for (final edge in edges) {
                      if (edge.toNodeId == toNodeId) {
                        matchingEdge = edge;
                        break;
                      }
                    }
                    if (matchingEdge != null) {
                      remainingTravelEdgeIds.add(matchingEdge.id);
                    }
                    fromNodeId = toNodeId;
                  }
                }
                final edgesPainter = MapEdgesPainter(
                  graph: mapGraph,
                  nodeRadius: nodeRadius,
                  nodeRadiusById: nodeRadiusById,
                  zoomScale: safeZoom,
                  viewportSize: viewportSize,
                  hitSlop: 12.0 / safeZoom,
                  travelEdgeIds: travelEdgeIds,
                  remainingTravelEdgeIds: remainingTravelEdgeIds,
                );
                return Stack(
                  fit: StackFit.expand,
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(
                      child: GestureDetector(
                        onTapDown: (details) {
                          final edge =
                              edgesPainter.edgeAt(details.localPosition);
                          if (edge == null) {
                            return;
                          }
                          context
                              .read<MapBloc>()
                              .add(MapEvent.setSelectedEdge(edge));
                        },
                        child: CustomPaint(
                          painter: edgesPainter,
                        ),
                      ),
                    ),
                    for (final node in mapGraph.nodes)
                      Positioned(
                        left: node.x * width -
                            (nodeSizeById[node.id] ?? nodeSize) / 2,
                        top: node.y * height -
                            (nodeSizeById[node.id] ?? nodeSize) / 2,
                        child: Transform.scale(
                          scale:
                              (currentLocation == node.id && !state.isTraveling)
                                  ? activeScale
                                  : 1.0,
                          child: _MapNodeMarker(
                            node: node,
                            size: nodeSizeById[node.id] ?? nodeSize,
                            borderWidth: borderWidth,
                            showProfile: currentLocation == node.id,
                            profileImgUrl: state.user?.profileImgURL,
                            isSelected: selectedNodeId == node.id,
                            onTap: () => context
                                .read<MapBloc>()
                                .add(MapEvent.setSelectedNode(node)),
                          ),
                        ),
                      ),
                    for (final node in mapGraph.nodes)
                      Positioned(
                        left: node.x * width +
                            (labelNodeRadiusById[node.id] ?? nodeRadius) +
                            labelGap,
                        top: node.y * height - labelOffsetY,
                        child: AnimatedOpacity(
                          opacity: showLabels ? 1.0 : 0.0,
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeOut,
                          child: NodeMapDetailContainer(
                            node: node,
                            labelPadding: labelPadding,
                            labelRadius: labelRadius,
                            labelBorderWidth: labelBorderWidth,
                            labelFontSize: labelFontSize,
                            isSelected: node == state.selectedNode,
                            isVisible: showLabels,
                          ),
                        ),
                      ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }
}

class _MapNodeMarker extends StatelessWidget {
  final FaMapNode node;
  final double size;
  final double borderWidth;
  final bool showProfile;
  final String? profileImgUrl;
  final bool isSelected;
  final VoidCallback? onTap;

  const _MapNodeMarker({
    required this.node,
    required this.size,
    required this.borderWidth,
    required this.showProfile,
    required this.profileImgUrl,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final innerSize = (size - borderWidth * 2).clamp(0.0, size).toDouble();
    final dotSize = ((size - borderWidth) * 0.65).clamp(4.0, size).toDouble();
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(
            width: borderWidth,
            color: Colors.black,
          ),
        ),
        child: (showProfile || isSelected)
            ? Stack(
                alignment: Alignment.center,
                children: [
                  if (showProfile)
                    Padding(
                      padding: EdgeInsets.all(borderWidth),
                      child: ClipOval(
                        child: FANetworkImage(
                          imageUrl: profileImgUrl,
                          height: innerSize,
                          width: innerSize,
                        ),
                      ),
                    ),
                  if (isSelected)
                    Container(
                      width: dotSize,
                      height: dotSize,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: FAColors.primaryColor,
                      ),
                    ),
                ],
              )
            : null,
      ),
    );
  }
}

class MapEdgesPainter extends CustomPainter {
  final FaMapGraph graph;
  final double nodeRadius;
  final Map<String, double> nodeRadiusById;
  final double zoomScale;
  final Size viewportSize;
  final double hitSlop;
  final Set<String> travelEdgeIds;
  final Set<String> remainingTravelEdgeIds;

  MapEdgesPainter({
    required this.graph,
    required this.nodeRadius,
    required this.nodeRadiusById,
    required this.zoomScale,
    required this.viewportSize,
    required this.hitSlop,
    required this.travelEdgeIds,
    required this.remainingTravelEdgeIds,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) {
      return;
    }
    for (final segment in _segments(size)) {
      final baseWidth = segment.baseWidth;
      final borderColor =
          segment.edge.isLocked ? FAColors.alertColor : Colors.black;
      final borderPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = baseWidth + 4
        ..color = borderColor
        ..strokeCap = StrokeCap.round;
      final lineColor = travelEdgeIds.contains(segment.edge.id)
          ? FAColors.primaryColor
          : remainingTravelEdgeIds.contains(segment.edge.id)
              ? FAColors.travel
              : Colors.white;
      final linePaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = baseWidth
        ..color = lineColor
        ..strokeCap = StrokeCap.round;

      canvas.drawLine(segment.start, segment.end, borderPaint);
      canvas.drawLine(segment.start, segment.end, linePaint);

      if (segment.edge.isDirected) {
        _drawArrow(canvas, segment.start, segment.end, borderPaint);
        _drawArrow(canvas, segment.start, segment.end, linePaint);
      }

      if (segment.edge.isLocked) {
        final lockSize = (baseWidth * 3) / zoomScale;
        _drawLock(canvas, segment.start, segment.end, lockSize);
      }
    }
  }

  FaMapEdge? edgeAt(Offset position) {
    final size = viewportSize;
    if (size.isEmpty) {
      return null;
    }
    for (final segment in _segments(size)) {
      final hitRadius = segment.baseWidth + hitSlop;
      final distance = _distanceToSegment(position, segment.start, segment.end);
      if (distance <= hitRadius) {
        return segment.edge;
      }
    }
    return null;
  }

  Iterable<_EdgeSegment> _segments(Size size) sync* {
    final nodeById = graph.nodeById;
    for (final edge in graph.edges) {
      final from = nodeById[edge.fromNodeId];
      final to = nodeById[edge.toNodeId];
      if (from == null || to == null) {
        continue;
      }
      final start = Offset(from.x * size.width, from.y * size.height);
      final end = Offset(to.x * size.width, to.y * size.height);
      final startRadius = nodeRadiusById[from.id] ?? nodeRadius;
      final endRadius = nodeRadiusById[to.id] ?? nodeRadius;
      final direction = end - start;
      final length = direction.distance;
      if (length == 0) {
        continue;
      }
      final unit = direction / length;
      final adjustedStart =
          length > startRadius + endRadius ? start + unit * startRadius : start;
      final adjustedEnd =
          length > startRadius + endRadius ? end - unit * endRadius : end;
      final baseWidth = edge.isLocked ? 4.0 : 6.0;
      yield _EdgeSegment(
        edge: edge,
        start: adjustedStart,
        end: adjustedEnd,
        baseWidth: baseWidth,
      );
    }
  }

  double _distanceToSegment(Offset p, Offset a, Offset b) {
    final ab = b - a;
    final abLength2 = ab.dx * ab.dx + ab.dy * ab.dy;
    if (abLength2 == 0) {
      return (p - a).distance;
    }
    final ap = p - a;
    final t = (ap.dx * ab.dx + ap.dy * ab.dy) / abLength2;
    final clampedT = t.clamp(0.0, 1.0);
    final closest = Offset(
      a.dx + ab.dx * clampedT,
      a.dy + ab.dy * clampedT,
    );
    return (p - closest).distance;
  }

  void _drawArrow(Canvas canvas, Offset start, Offset end, Paint paint) {
    final direction = end - start;
    final length = direction.distance;
    if (length == 0) {
      return;
    }
    final unit = direction / length;
    const arrowSize = 8.0;
    final arrowBase = end - unit * arrowSize;
    final perp = Offset(-unit.dy, unit.dx);
    final left = arrowBase + perp * (arrowSize * 0.6);
    final right = arrowBase - perp * (arrowSize * 0.6);

    canvas.drawLine(end, left, paint);
    canvas.drawLine(end, right, paint);
  }

  void _drawLock(Canvas canvas, Offset start, Offset end, double size) {
    final center = Offset.lerp(start, end, 0.5);
    if (center == null) {
      return;
    }
    final textPainter = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(Icons.lock.codePoint),
        style: TextStyle(
            fontSize: size * 7,
            fontFamily: Icons.lock.fontFamily,
            package: Icons.lock.fontPackage,
            color: FAColors.alertColor,
            background: Paint()
              ..color = FAColors.textPrimary.withValues(
                alpha: 0.6,
              )),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final offset =
        center - Offset(textPainter.width / 2, textPainter.height / 2);
    textPainter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant MapEdgesPainter oldDelegate) {
    return oldDelegate.graph != graph ||
        oldDelegate.nodeRadius != nodeRadius ||
        oldDelegate.nodeRadiusById != nodeRadiusById ||
        oldDelegate.zoomScale != zoomScale ||
        oldDelegate.viewportSize != viewportSize ||
        oldDelegate.hitSlop != hitSlop ||
        oldDelegate.travelEdgeIds != travelEdgeIds ||
        oldDelegate.remainingTravelEdgeIds != remainingTravelEdgeIds;
  }

  @override
  bool? hitTest(Offset position) {
    return edgeAt(position) != null;
  }
}

class _EdgeSegment {
  final FaMapEdge edge;
  final Offset start;
  final Offset end;
  final double baseWidth;

  const _EdgeSegment({
    required this.edge,
    required this.start,
    required this.end,
    required this.baseWidth,
  });
}
