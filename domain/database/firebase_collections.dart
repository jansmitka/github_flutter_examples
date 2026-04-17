import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';

final collectionRef = CollectionRef();
final documentRef = DocumentRef();

/*
Deleted firestore fields
*/

class CollectionRef {
  final FirebaseFirestore _firestore = getIt<FirebaseFirestore>();

  CollectionRef._privateConstructor();
  static final CollectionRef _instance = CollectionRef._privateConstructor();

  factory CollectionRef() {
    return _instance;
  }

  CollectionReference<Map<String, dynamic>> get user =>
      _firestore.collection(Collection.users);
  CollectionReference<Map<String, dynamic>> userItems(String userId) =>
      _firestore
          .collection(Collection.users)
          .doc(userId)
          .collection(Collection.items);
  CollectionReference<Map<String, dynamic>> userLoadouts(String userId) =>
      _firestore
          .collection(Collection.users)
          .doc(userId)
          .collection(Collection.loadouts);
  CollectionReference<Map<String, dynamic>> userQuests(String userId) =>
      _firestore
          .collection(Collection.users)
          .doc(userId)
          .collection(Collection.quests);
  CollectionReference<Map<String, dynamic>> userMissions(String userId) =>
      _firestore
          .collection(Collection.users)
          .doc(userId)
          .collection(Collection.missions);
  CollectionReference<Map<String, dynamic>> userBlueprints(String userId) =>
      _firestore
          .collection(Collection.users)
          .doc(userId)
          .collection(Collection.blueprints);
  CollectionReference<Map<String, dynamic>> userLoadoutCreatures(
    String userId,
    String loadoutId,
  ) => _firestore
      .collection(Collection.users)
      .doc(userId)
      .collection(Collection.loadouts)
      .doc(loadoutId)
      .collection(Collection.creatures);
  CollectionReference<Map<String, dynamic>> userLoadoutCreatureEffects(
    String userId,
    String loadoutId,
    String creatureId,
  ) => _firestore
      .collection(Collection.users)
      .doc(userId)
      .collection(Collection.loadouts)
      .doc(loadoutId)
      .collection(Collection.creatures)
      .doc(creatureId)
      .collection(Collection.battleEffects);
  CollectionReference<Map<String, dynamic>> userHatchingEggs(String userId) =>
      _firestore
          .collection(Collection.users)
          .doc(userId)
          .collection(Collection.hatchingEggs);
  CollectionReference<Map<String, dynamic>> userCreatures(String userId) =>
      _firestore
          .collection(Collection.users)
          .doc(userId)
          .collection(Collection.creatures);
  CollectionReference<Map<String, dynamic>> userCreatureEffects(
    String userId,
    String creatureId,
  ) => _firestore
      .collection(Collection.users)
      .doc(userId)
      .collection(Collection.creatures)
      .doc(creatureId)
      .collection(Collection.battleEffects);
  CollectionReference<Map<String, dynamic>> progressiveBattleEnemyCreatures(
    String userId,
    String battleId,
  ) => _firestore
      .collection(Collection.users)
      .doc(userId)
      .collection(Collection.progressiveBattles)
      .doc(battleId)
      .collection(Collection.enemyCreatures);
  CollectionReference<Map<String, dynamic>> progressiveBattleRewardCreatures(
    String userId,
    String battleId,
  ) => _firestore
      .collection(Collection.users)
      .doc(userId)
      .collection(Collection.progressiveBattles)
      .doc(battleId)
      .collection(Collection.rewardCreatures);
  CollectionReference<Map<String, dynamic>> progressiveBattleRewardItems(
    String userId,
    String battleId,
  ) => _firestore
      .collection(Collection.users)
      .doc(userId)
      .collection(Collection.progressiveBattles)
      .doc(battleId)
      .collection(Collection.rewardItems);
}

class DocumentRef {
  DocumentRef._privateConstructor();
  static final DocumentRef _instance = DocumentRef._privateConstructor();

  factory DocumentRef() {
    return _instance;
  }

  DocumentReference<Map<String, dynamic>> user(String userId) =>
      collectionRef.user.doc(userId);
  DocumentReference<Map<String, dynamic>> userLoadout(
    String userId,
    String loadoutId,
  ) => collectionRef.userLoadouts(userId).doc(loadoutId);
  DocumentReference<Map<String, dynamic>> userLoadoutCreature(
    String userId,
    String loadoutId,
    String creatureId,
  ) => collectionRef
      .userLoadouts(userId)
      .doc(loadoutId)
      .collection(Collection.creatures)
      .doc(creatureId);
  DocumentReference<Map<String, dynamic>> userLoadoutCreatureEffect(
    String userId,
    String loadoutId,
    String creatureId,
    String effectId,
  ) => collectionRef
      .userLoadouts(userId)
      .doc(loadoutId)
      .collection(Collection.creatures)
      .doc(creatureId)
      .collection(Collection.battleEffects)
      .doc(effectId);
  DocumentReference<Map<String, dynamic>> userCreature(
    String userId,
    String creatureId,
  ) => collectionRef.userCreatures(userId).doc(creatureId);
  DocumentReference<Map<String, dynamic>> userCreatureEffect(
    String userId,
    String creatureId,
    String effectId,
  ) => collectionRef
      .userCreatures(userId)
      .doc(creatureId)
      .collection(Collection.battleEffects)
      .doc(effectId);
  DocumentReference<Map<String, dynamic>> userQuest(
    String userId,
    String questId,
  ) => collectionRef.userQuests(userId).doc(questId);
  DocumentReference<Map<String, dynamic>> userMission(
    String userId,
    String missionId,
  ) => collectionRef.userMissions(userId).doc(missionId);
  DocumentReference<Map<String, dynamic>> userBlueprint(
    String userId,
    String blueprintId,
  ) => collectionRef.userBlueprints(userId).doc(blueprintId);
  DocumentReference<Map<String, dynamic>> userProgressiveBattle(
    String userId,
    String battleId,
  ) => collectionRef.user
      .doc(userId)
      .collection(Collection.progressiveBattles)
      .doc(battleId);
}
