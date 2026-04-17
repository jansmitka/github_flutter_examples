import 'dart:math';

import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/settings/constants/images.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class MissionNameGenerator {
  final BuildContext context;
  const MissionNameGenerator(this.context);

  String getRandomMissionName({
    required ItemRarity rarity,
    Random? rng,
  }) {
    final loc = Loc.of(context);
    final pool = _localizedMissionNames(loc)[rarity];
    if (pool == null || pool.isEmpty) {
      return 'Unknown Quest';
    }

    final random = rng ?? Random.secure();
    return pool[random.nextInt(pool.length)];
  }

  List<String> getRandomObjectives({
    required ItemRarity rarity,
    required String missionName,
    Random? rng,
  }) {
    final loc = Loc.of(context);
    final random = rng ?? Random.secure();

    final objectiveMap = _localizedObjectives(loc);
    final missionSpecific = objectiveMap[missionName];
    final allObjectives =
        objectiveMap.values.expand((list) => list).toSet().toList();

    final pool = (missionSpecific != null && missionSpecific.isNotEmpty)
        ? missionSpecific
        : allObjectives;

    final count = _rollObjectiveCount(rarity, random);
    if (pool.length <= count) return pool;

    final picked = <String>{};
    while (picked.length < count) {
      picked.add(pool[random.nextInt(pool.length)]);
    }
    return picked.toList();
  }

  String getMissionBackground(String missionName) {
    final loc = Loc.of(context);
    final theme = _missionThemeForName(loc, missionName);
    final backgrounds = _missionBackgrounds();

    return backgrounds[theme] ?? FAImages.bgQuestDelivery;
  }

  Map<_ObjectiveTheme, String> _missionBackgrounds() {
    return const {
      _ObjectiveTheme.patrol: FAImages.bgQuestPatrol,
      _ObjectiveTheme.delivery: FAImages.bgQuestDelivery,
      _ObjectiveTheme.hunt: FAImages.bgQuestHunt,
      _ObjectiveTheme.relic: FAImages.bgQuestRelic,
      _ObjectiveTheme.arcane: FAImages.bgQuestArcane,
      _ObjectiveTheme.defense: FAImages.bgQuestDefense,
      _ObjectiveTheme.sabotage: FAImages.bgQuestSabotage,
      _ObjectiveTheme.rift: FAImages.bgQuestRift,
      _ObjectiveTheme.forge: FAImages.bgQuestForge,
      _ObjectiveTheme.diplomacy: FAImages.bgQuestDiplomacy,
    };
  }

  _ObjectiveTheme? _missionThemeForName(Loc loc, String missionName) {
    final missionsByTheme = _missionsByTheme(loc);

    for (final entry in missionsByTheme.entries) {
      if (entry.value.contains(missionName)) {
        return entry.key;
      }
    }

    return null;
  }

  int _rollObjectiveCount(ItemRarity rarity, Random rng) {
    switch (rarity) {
      case ItemRarity.common:
        return 1 + rng.nextInt(2); // 1-2
      case ItemRarity.rare:
        return 1 + rng.nextInt(3); // 1-3
      case ItemRarity.epic:
        return 2 + rng.nextInt(3); // 2-4
      case ItemRarity.legendary:
      case ItemRarity.mythical:
      case ItemRarity.secret:
        return 3 + rng.nextInt(4); // 3-6
    }
  }

  Map<ItemRarity, List<String>> _localizedMissionNames(Loc loc) {
    return {
      ItemRarity.common: [
        loc.missionNameLanternErrand,
        loc.missionNameVillageWatch,
        loc.missionNameHerbGathering,
        loc.missionNameCreekPatrol,
        loc.missionNameLooseHorses,
        loc.missionNameBrokenCart,
        loc.missionNameQuietEscort,
        loc.missionNameMissingTools,
        loc.missionNameCreakyBridge,
        loc.missionNameLanternDelivery,
        loc.missionNameMarketPatrol,
        loc.missionNameFallenBranches,
        loc.missionNameWanderingDog,
        loc.missionNameRainyRoad,
        loc.missionNameCandleRun,
        loc.missionNameDustyLedger,
        loc.missionNameLostScarf,
        loc.missionNameFadedMap,
        loc.missionNameWaywardMail,
        loc.missionNameEveningSweep,
      ],
      ItemRarity.rare: [
        loc.missionNameSapphireTrail,
        loc.missionNameEmberEscort,
        loc.missionNameStormRunner,
        loc.missionNameHiddenCache,
        loc.missionNameFrostfirePath,
        loc.missionNameMoonlitHunt,
        loc.missionNameGleamingRelic,
        loc.missionNameWhisperingVale,
        loc.missionNameStarOrchard,
        loc.missionNameSkywardRelay,
        loc.missionNameAmberCourier,
        loc.missionNameRiverbladeErrand,
        loc.missionNameSilverDrums,
        loc.missionNameTwilightRelay,
        loc.missionNameGlimmeringDrift,
        loc.missionNameAzureOutpost,
        loc.missionNameWildheartEscort,
        loc.missionNameCrystalGrove,
        loc.missionNameFalconRelay,
        loc.missionNameThornLantern,
      ],
      ItemRarity.epic: [
        loc.missionNameDragonwakePatrol,
        loc.missionNameArcaneSiege,
        loc.missionNameObsidianWhisper,
        loc.missionNameThunderCitadel,
        loc.missionNameEmberCrownRun,
        loc.missionNameRadiantVanguard,
        loc.missionNameEclipseCaravan,
        loc.missionNameStarlitDescent,
        loc.missionNameTempestAccord,
        loc.missionNamePhantomBastion,
        loc.missionNameWyrmBounty,
        loc.missionNameMoonforgeMarch,
        loc.missionNameRiftbornRescue,
        loc.missionNameCelestialRelay,
        loc.missionNameVeilbreakerRaid,
        loc.missionNameIronAurora,
        loc.missionNameRunicVanguard,
        loc.missionNameHowlingSummit,
        loc.missionNameCrownedTempest,
        loc.missionNameShatteredOath,
      ],
      ItemRarity.legendary: [
        loc.missionNameCrownOfEmbers,
        loc.missionNamePhoenixVanguard,
        loc.missionNameSunforgedCovenant,
        loc.missionNameLeviathanWake,
        loc.missionNameRoyalSkyfall,
        loc.missionNameDragonstarTreaty,
        loc.missionNameTitanfallMarch,
        loc.missionNameKinglessThrone,
        loc.missionNameStormkingRite,
        loc.missionNameAegisAscension,
        loc.missionNameGoldenCataclysm,
        loc.missionNameSovereignHunt,
        loc.missionNameRadiantDominion,
        loc.missionNameThunderspirePact,
        loc.missionNameMonarchGambit,
        loc.missionNameEternalBulwark,
        loc.missionNameLuminousCrusade,
        loc.missionNameDawnforgedCharge,
        loc.missionNameWarcryEternal,
        loc.missionNameSkybreakerLegacy,
      ],
      ItemRarity.mythical: [
        loc.missionNameVoidheartOath,
        loc.missionNameStarfallOracle,
        loc.missionNameWorldsongEcho,
        loc.missionNameCelestineRequiem,
        loc.missionNamePrimordialRoar,
        loc.missionNameSeraphimDescent,
        loc.missionNameEmpyreanHunt,
        loc.missionNameRealityFracture,
        loc.missionNameInfiniteBloom,
        loc.missionNameAstralSovereign,
        loc.missionNameElderSigil,
        loc.missionNameNetherCrown,
        loc.missionNameChronoBloom,
        loc.missionNameDawnOfTitans,
        loc.missionNameEtherforgePilgrimage,
        loc.missionNameCosmicLeviathan,
        loc.missionNameSpiralDawn,
        loc.missionNameDreamingNexus,
        loc.missionNameEternumTide,
        loc.missionNameAncestorCall,
      ],
      ItemRarity.secret: [
        loc.missionNameQuietApocalypse,
        loc.missionNameBlackVault,
        loc.missionNameForbiddenAsterism,
        loc.missionNameHiddenSixthSun,
        loc.missionNameRedactedProphecy,
        loc.missionNameSilentEclipse,
        loc.missionNameCipherChoir,
        loc.missionNameVaultOfNone,
        loc.missionNameNullCrown,
        loc.missionNameGhostAlgorithm,
        loc.missionNameLastArchive,
        loc.missionNameParadoxGarden,
        loc.missionNameShroudedKeystone,
        loc.missionNameEmptyThrone,
        loc.missionNameSecretChord,
        loc.missionNameWhisperedZero,
        loc.missionNameObscuraPact,
        loc.missionNameUnknownVector,
        loc.missionNamePaleLattice,
        loc.missionNameVeiledGenesis,
      ],
    };
  }

  Map<_ObjectiveTheme, List<String>> _missionsByTheme(Loc loc) {
    final map = <_ObjectiveTheme, List<String>>{};

    void add(_ObjectiveTheme theme, List<String> missions) {
      map.putIfAbsent(theme, () => []).addAll(missions);
    }

    // Common
    add(_ObjectiveTheme.delivery, [
      loc.missionNameLanternErrand,
      loc.missionNameBrokenCart,
      loc.missionNameQuietEscort,
      loc.missionNameMissingTools,
      loc.missionNameLanternDelivery,
      loc.missionNameCandleRun,
      loc.missionNameWaywardMail,
    ]);
    add(_ObjectiveTheme.patrol, [
      loc.missionNameVillageWatch,
      loc.missionNameCreekPatrol,
      loc.missionNameMarketPatrol,
      loc.missionNameFallenBranches,
      loc.missionNameRainyRoad,
      loc.missionNameEveningSweep,
    ]);
    add(_ObjectiveTheme.defense, [
      loc.missionNameCreakyBridge,
    ]);
    add(_ObjectiveTheme.relic, [
      loc.missionNameHerbGathering,
      loc.missionNameDustyLedger,
      loc.missionNameFadedMap,
    ]);
    add(_ObjectiveTheme.hunt, [
      loc.missionNameLooseHorses,
      loc.missionNameWanderingDog,
      loc.missionNameLostScarf,
    ]);

    // Rare
    add(_ObjectiveTheme.patrol, [
      loc.missionNameSapphireTrail,
      loc.missionNameRiverbladeErrand,
    ]);
    add(_ObjectiveTheme.delivery, [
      loc.missionNameEmberEscort,
      loc.missionNameSkywardRelay,
      loc.missionNameAmberCourier,
      loc.missionNameWildheartEscort,
      loc.missionNameTwilightRelay,
      loc.missionNameFalconRelay,
    ]);
    add(_ObjectiveTheme.defense, [
      loc.missionNameStormRunner,
      loc.missionNameAzureOutpost,
    ]);
    add(_ObjectiveTheme.rift, [
      loc.missionNameFrostfirePath,
    ]);
    add(_ObjectiveTheme.hunt, [
      loc.missionNameMoonlitHunt,
    ]);
    add(_ObjectiveTheme.relic, [
      loc.missionNameHiddenCache,
      loc.missionNameGleamingRelic,
      loc.missionNameStarOrchard,
      loc.missionNameCrystalGrove,
    ]);
    add(_ObjectiveTheme.arcane, [
      loc.missionNameWhisperingVale,
      loc.missionNameGlimmeringDrift,
      loc.missionNameThornLantern,
    ]);
    add(_ObjectiveTheme.diplomacy, [
      loc.missionNameSilverDrums,
    ]);

    // Epic
    add(_ObjectiveTheme.hunt, [
      loc.missionNameDragonwakePatrol,
      loc.missionNameWyrmBounty,
      loc.missionNameHowlingSummit,
    ]);
    add(_ObjectiveTheme.arcane, [
      loc.missionNameArcaneSiege,
      loc.missionNameStarlitDescent,
      loc.missionNameRunicVanguard,
    ]);
    add(_ObjectiveTheme.sabotage, [
      loc.missionNameObsidianWhisper,
    ]);
    add(_ObjectiveTheme.defense, [
      loc.missionNameThunderCitadel,
      loc.missionNameRadiantVanguard,
      loc.missionNamePhantomBastion,
    ]);
    add(_ObjectiveTheme.delivery, [
      loc.missionNameEmberCrownRun,
      loc.missionNameEclipseCaravan,
      loc.missionNameCelestialRelay,
    ]);
    add(_ObjectiveTheme.diplomacy, [
      loc.missionNameTempestAccord,
      loc.missionNameCrownedTempest,
    ]);
    add(_ObjectiveTheme.rift, [
      loc.missionNameRiftbornRescue,
      loc.missionNameVeilbreakerRaid,
      loc.missionNameShatteredOath,
    ]);
    add(_ObjectiveTheme.forge, [
      loc.missionNameMoonforgeMarch,
      loc.missionNameIronAurora,
    ]);

    // Legendary
    add(_ObjectiveTheme.defense, [
      loc.missionNameCrownOfEmbers,
      loc.missionNameRoyalSkyfall,
      loc.missionNameTitanfallMarch,
      loc.missionNameAegisAscension,
      loc.missionNameEternalBulwark,
      loc.missionNameWarcryEternal,
    ]);
    add(_ObjectiveTheme.arcane, [
      loc.missionNamePhoenixVanguard,
      loc.missionNameStormkingRite,
      loc.missionNameRadiantDominion,
      loc.missionNameLuminousCrusade,
    ]);
    add(_ObjectiveTheme.diplomacy, [
      loc.missionNameSunforgedCovenant,
      loc.missionNameDragonstarTreaty,
      loc.missionNameKinglessThrone,
      loc.missionNameThunderspirePact,
      loc.missionNameMonarchGambit,
    ]);
    add(_ObjectiveTheme.hunt, [
      loc.missionNameLeviathanWake,
      loc.missionNameSovereignHunt,
    ]);
    add(_ObjectiveTheme.rift, [
      loc.missionNameGoldenCataclysm,
      loc.missionNameSkybreakerLegacy,
    ]);
    add(_ObjectiveTheme.forge, [
      loc.missionNameDawnforgedCharge,
    ]);

    // Mythical
    add(_ObjectiveTheme.rift, [
      loc.missionNameVoidheartOath,
      loc.missionNameRealityFracture,
      loc.missionNameNetherCrown,
      loc.missionNameCosmicLeviathan,
      loc.missionNameSpiralDawn,
      loc.missionNameEternumTide,
    ]);
    add(_ObjectiveTheme.arcane, [
      loc.missionNameStarfallOracle,
      loc.missionNameWorldsongEcho,
      loc.missionNameCelestineRequiem,
      loc.missionNameSeraphimDescent,
      loc.missionNameInfiniteBloom,
      loc.missionNameAstralSovereign,
      loc.missionNameElderSigil,
      loc.missionNameDreamingNexus,
    ]);
    add(_ObjectiveTheme.hunt, [
      loc.missionNamePrimordialRoar,
      loc.missionNameEmpyreanHunt,
    ]);
    add(_ObjectiveTheme.forge, [
      loc.missionNameChronoBloom,
      loc.missionNameEtherforgePilgrimage,
    ]);
    add(_ObjectiveTheme.defense, [
      loc.missionNameDawnOfTitans,
    ]);
    add(_ObjectiveTheme.diplomacy, [
      loc.missionNameAncestorCall,
    ]);

    // Secret
    add(_ObjectiveTheme.rift, [
      loc.missionNameQuietApocalypse,
      loc.missionNameVeiledGenesis,
    ]);
    add(_ObjectiveTheme.relic, [
      loc.missionNameBlackVault,
      loc.missionNameVaultOfNone,
      loc.missionNameLastArchive,
      loc.missionNameShroudedKeystone,
    ]);
    add(_ObjectiveTheme.arcane, [
      loc.missionNameForbiddenAsterism,
      loc.missionNameHiddenSixthSun,
      loc.missionNameRedactedProphecy,
      loc.missionNameCipherChoir,
      loc.missionNameNullCrown,
      loc.missionNameParadoxGarden,
      loc.missionNameSecretChord,
      loc.missionNamePaleLattice,
    ]);
    add(_ObjectiveTheme.sabotage, [
      loc.missionNameSilentEclipse,
      loc.missionNameWhisperedZero,
    ]);
    add(_ObjectiveTheme.diplomacy, [
      loc.missionNameEmptyThrone,
      loc.missionNameObscuraPact,
    ]);
    add(_ObjectiveTheme.forge, [
      loc.missionNameGhostAlgorithm,
      loc.missionNameUnknownVector,
    ]);

    return map;
  }

  Map<String, List<String>> _localizedObjectives(Loc loc) {
    final o = _objectiveStrings(loc);
    final themes = _objectiveThemes(o);
    final missionThemes = _missionsByTheme(loc);

    final map = <String, List<String>>{};

    for (final entry in missionThemes.entries) {
      final themeList = themes[entry.key];
      if (themeList == null) continue;
      for (final mission in entry.value) {
        map[mission] = themeList;
      }
    }

    return map;
  }

  Map<_ObjectiveTheme, List<String>> _objectiveThemes(_ObjectiveStrings o) {
    return {
      _ObjectiveTheme.patrol: [
        o.scoutPerimeter,
        o.trackFootprints,
        o.mapCaverns,
        o.securePassage,
        o.silenceLookout,
        o.setAmbush,
        o.patrolRamparts,
        o.chartStorm,
        o.scoutSky,
        o.markTargets,
      ],
      _ObjectiveTheme.delivery: [
        o.deliverMessage,
        o.escortCaravan,
        o.escortRefugees,
        o.escortScholars,
        o.shieldConvoy,
        o.salvageCargo,
        o.retrieveSupplies,
        o.clearDebris,
        o.securePassage,
        o.rallyVillagers,
      ],
      _ObjectiveTheme.hunt: [
        o.huntAlpha,
        o.calmBeast,
        o.captureOutlaw,
        o.cageBeasts,
        o.huntShadows,
        o.chaseSmugglers,
        o.setAmbush,
        o.trackFootprints,
        o.rescueSurvivor,
        o.secureSummit,
      ],
      _ObjectiveTheme.relic: [
        o.recoverRelic,
        o.investigateRuins,
        o.collectSpecimens,
        o.gatherHerbs,
        o.decodeRunes,
        o.protectArtifact,
        o.dismantleTotems,
        o.retrieveBlueprints,
        o.harvestCrystals,
        o.documentFindings,
      ],
      _ObjectiveTheme.arcane: [
        o.guardRitual,
        o.cleanseShrine,
        o.purgeCorruption,
        o.bindSpirit,
        o.dispelHex,
        o.rechargeWards,
        o.stabilizeWard,
        o.anchorLeyline,
        o.cleanseWell,
        o.rebuildShrine,
      ],
      _ObjectiveTheme.defense: [
        o.repairDefenses,
        o.reinforceGate,
        o.fortifyWalls,
        o.extinguishFires,
        o.trainMilitia,
        o.brewRemedy,
        o.patrolRamparts,
        o.defuseTrap,
        o.fortifyCamp,
        o.bolsterMorale,
      ],
      _ObjectiveTheme.sabotage: [
        o.sabotageForge,
        o.defuseTrap,
        o.silenceLookout,
        o.silenceBells,
        o.dismantleBeacon,
        o.setAmbush,
        o.chaseSmugglers,
        o.stealPlans,
        o.plantDecoys,
        o.markTargets,
      ],
      _ObjectiveTheme.rift: [
        o.sealRift,
        o.stabilizeWard,
        o.purgeCorruption,
        o.anchorLeyline,
        o.plugFissure,
        o.purgeSpores,
        o.bindSpirit,
        o.cleanseWell,
        o.traceLeylines,
        o.collectEssence,
      ],
      _ObjectiveTheme.forge: [
        o.testPrototype,
        o.retrieveBlueprints,
        o.salvageCargo,
        o.rechargeWards,
        o.repairDefenses,
        o.quenchForges,
        o.collectEssence,
        o.calibrateRunes,
        o.craftFocus,
        o.refineOre,
      ],
      _ObjectiveTheme.diplomacy: [
        o.negotiateTruce,
        o.rallyVillagers,
        o.calmCrowd,
        o.trainMilitia,
        o.bolsterMorale,
        o.guardArchives,
        o.protectArtifact,
        o.escortRefugees,
        o.escortScholars,
        o.deliverMessage,
      ],
    };
  }

  _ObjectiveStrings _objectiveStrings(Loc loc) {
    return _ObjectiveStrings(
      scoutPerimeter: loc.missionObjScoutPerimeter,
      retrieveSupplies: loc.missionObjRetrieveSupplies,
      calmBeast: loc.missionObjCalmBeast,
      escortCaravan: loc.missionObjEscortCaravan,
      recoverRelic: loc.missionObjRecoverRelic,
      repairDefenses: loc.missionObjRepairDefenses,
      deliverMessage: loc.missionObjDeliverMessage,
      cleanseShrine: loc.missionObjCleanseShrine,
      extinguishFires: loc.missionObjExtinguishFires,
      gatherHerbs: loc.missionObjGatherHerbs,
      investigateRuins: loc.missionObjInvestigateRuins,
      securePassage: loc.missionObjSecurePassage,
      rescueSurvivor: loc.missionObjRescueSurvivor,
      trackFootprints: loc.missionObjTrackFootprints,
      defuseTrap: loc.missionObjDefuseTrap,
      reinforceGate: loc.missionObjReinforceGate,
      silenceLookout: loc.missionObjSilenceLookout,
      sabotageForge: loc.missionObjSabotageForge,
      sealRift: loc.missionObjSealRift,
      mapCaverns: loc.missionObjMapCaverns,
      harvestCrystals: loc.missionObjHarvestCrystals,
      stabilizeWard: loc.missionObjStabilizeWard,
      rallyVillagers: loc.missionObjRallyVillagers,
      huntAlpha: loc.missionObjHuntAlpha,
      captureOutlaw: loc.missionObjCaptureOutlaw,
      guardRitual: loc.missionObjGuardRitual,
      purgeCorruption: loc.missionObjPurgeCorruption,
      collectSpecimens: loc.missionObjCollectSpecimens,
      negotiateTruce: loc.missionObjNegotiateTruce,
      testPrototype: loc.missionObjTestPrototype,
      fortifyWalls: loc.missionObjFortifyWalls,
      setAmbush: loc.missionObjSetAmbush,
      brewRemedy: loc.missionObjBrewRemedy,
      trainMilitia: loc.missionObjTrainMilitia,
      dispelHex: loc.missionObjDispelHex,
      decodeRunes: loc.missionObjDecodeRunes,
      cleanseWell: loc.missionObjCleanseWell,
      protectArtifact: loc.missionObjProtectArtifact,
      chaseSmugglers: loc.missionObjChaseSmugglers,
      bindSpirit: loc.missionObjBindSpirit,
      shieldConvoy: loc.missionObjShieldConvoy,
      patrolRamparts: loc.missionObjPatrolRamparts,
      silenceBells: loc.missionObjSilenceBells,
      cageBeasts: loc.missionObjCageBeasts,
      escortScholars: loc.missionObjEscortScholars,
      clearDebris: loc.missionObjClearDebris,
      retrieveBlueprints: loc.missionObjRetrieveBlueprints,
      chartStorm: loc.missionObjChartStorm,
      anchorLeyline: loc.missionObjAnchorLeyline,
      salvageCargo: loc.missionObjSalvageCargo,
      secureSummit: loc.missionObjSecureSummit,
      purgeSpores: loc.missionObjPurgeSpores,
      huntShadows: loc.missionObjHuntShadows,
      bolsterMorale: loc.missionObjBolsterMorale,
      rechargeWards: loc.missionObjRechargeWards,
      dismantleTotems: loc.missionObjDismantleTotems,
      escortRefugees: loc.missionObjEscortRefugees,
      scoutSky: loc.missionObjScoutSky,
      plugFissure: loc.missionObjPlugFissure,
      dismantleBeacon: loc.missionObjDismantleBeacon,
      rebuildShrine: loc.missionObjRebuildShrine,
      calmCrowd: loc.missionObjCalmCrowd,
      markTargets: loc.missionObjMarkTargets,
      collectEssence: loc.missionObjCollectEssence,
      quenchForges: loc.missionObjQuenchForges,
      fortifyCamp: loc.missionObjFortifyCamp,
      traceLeylines: loc.missionObjTraceLeylines,
      calibrateRunes: loc.missionObjCalibrateRunes,
      guardArchives: loc.missionObjGuardArchives,
      documentFindings: loc.missionObjDocumentFindings,
      craftFocus: loc.missionObjCraftFocus,
      refineOre: loc.missionObjRefineOre,
      stealPlans: loc.missionObjStealPlans,
      plantDecoys: loc.missionObjPlantDecoys,
    );
  }
}

class _ObjectiveStrings {
  final String scoutPerimeter;
  final String retrieveSupplies;
  final String calmBeast;
  final String escortCaravan;
  final String recoverRelic;
  final String repairDefenses;
  final String deliverMessage;
  final String cleanseShrine;
  final String extinguishFires;
  final String gatherHerbs;
  final String investigateRuins;
  final String securePassage;
  final String rescueSurvivor;
  final String trackFootprints;
  final String defuseTrap;
  final String reinforceGate;
  final String silenceLookout;
  final String sabotageForge;
  final String sealRift;
  final String mapCaverns;
  final String harvestCrystals;
  final String stabilizeWard;
  final String rallyVillagers;
  final String huntAlpha;
  final String captureOutlaw;
  final String guardRitual;
  final String purgeCorruption;
  final String collectSpecimens;
  final String negotiateTruce;
  final String testPrototype;
  final String fortifyWalls;
  final String setAmbush;
  final String brewRemedy;
  final String trainMilitia;
  final String dispelHex;
  final String decodeRunes;
  final String cleanseWell;
  final String protectArtifact;
  final String chaseSmugglers;
  final String bindSpirit;
  final String shieldConvoy;
  final String patrolRamparts;
  final String silenceBells;
  final String cageBeasts;
  final String escortScholars;
  final String clearDebris;
  final String retrieveBlueprints;
  final String chartStorm;
  final String anchorLeyline;
  final String salvageCargo;
  final String secureSummit;
  final String purgeSpores;
  final String huntShadows;
  final String bolsterMorale;
  final String rechargeWards;
  final String dismantleTotems;
  final String escortRefugees;
  final String scoutSky;
  final String plugFissure;
  final String dismantleBeacon;
  final String rebuildShrine;
  final String calmCrowd;
  final String markTargets;
  final String collectEssence;
  final String quenchForges;
  final String fortifyCamp;
  final String traceLeylines;
  final String calibrateRunes;
  final String guardArchives;
  final String documentFindings;
  final String craftFocus;
  final String refineOre;
  final String stealPlans;
  final String plantDecoys;

  const _ObjectiveStrings({
    required this.scoutPerimeter,
    required this.retrieveSupplies,
    required this.calmBeast,
    required this.escortCaravan,
    required this.recoverRelic,
    required this.repairDefenses,
    required this.deliverMessage,
    required this.cleanseShrine,
    required this.extinguishFires,
    required this.gatherHerbs,
    required this.investigateRuins,
    required this.securePassage,
    required this.rescueSurvivor,
    required this.trackFootprints,
    required this.defuseTrap,
    required this.reinforceGate,
    required this.silenceLookout,
    required this.sabotageForge,
    required this.sealRift,
    required this.mapCaverns,
    required this.harvestCrystals,
    required this.stabilizeWard,
    required this.rallyVillagers,
    required this.huntAlpha,
    required this.captureOutlaw,
    required this.guardRitual,
    required this.purgeCorruption,
    required this.collectSpecimens,
    required this.negotiateTruce,
    required this.testPrototype,
    required this.fortifyWalls,
    required this.setAmbush,
    required this.brewRemedy,
    required this.trainMilitia,
    required this.dispelHex,
    required this.decodeRunes,
    required this.cleanseWell,
    required this.protectArtifact,
    required this.chaseSmugglers,
    required this.bindSpirit,
    required this.shieldConvoy,
    required this.patrolRamparts,
    required this.silenceBells,
    required this.cageBeasts,
    required this.escortScholars,
    required this.clearDebris,
    required this.retrieveBlueprints,
    required this.chartStorm,
    required this.anchorLeyline,
    required this.salvageCargo,
    required this.secureSummit,
    required this.purgeSpores,
    required this.huntShadows,
    required this.bolsterMorale,
    required this.rechargeWards,
    required this.dismantleTotems,
    required this.escortRefugees,
    required this.scoutSky,
    required this.plugFissure,
    required this.dismantleBeacon,
    required this.rebuildShrine,
    required this.calmCrowd,
    required this.markTargets,
    required this.collectEssence,
    required this.quenchForges,
    required this.fortifyCamp,
    required this.traceLeylines,
    required this.calibrateRunes,
    required this.guardArchives,
    required this.documentFindings,
    required this.craftFocus,
    required this.refineOre,
    required this.stealPlans,
    required this.plantDecoys,
  });
}

enum _ObjectiveTheme {
  patrol,
  delivery,
  hunt,
  relic,
  arcane,
  defense,
  sabotage,
  rift,
  forge,
  diplomacy,
}
