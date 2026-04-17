import 'package:fantarise/src/domain/models/fa_map_graph.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:flutter/material.dart';

extension FaMapNodeMetadataBiomeColor on FaMapNodeMetadata {
  Color getBiomeColor() {
    final normalized = biome?.toLowerCase();
    switch (normalized) {
      case 'snow':
        return FAColors.nodeTypeSnow;
      case 'ice':
        return FAColors.nodeTypeIce;
      case 'coastal':
        return FAColors.nodeTypeCoastal;
      case 'desert':
        return FAColors.nodeTypeDesert;
      case 'forest':
        return FAColors.nodeTypeForest;
      case 'heartland':
        return FAColors.nodeTypeHeartland;
      case 'lake':
        return FAColors.nodeTypeLake;
      case 'tropical':
        return FAColors.nodeTypeTropical;
      case 'volcanic':
        return FAColors.nodeTypeVolcanic;
      default:
        return FAColors.greyPrimary;
    }
  }
}
