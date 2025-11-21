import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/team_entity.dart';
import '../../domain/repositories/team_repository.dart';
import '../models/team_model.dart';

/// Team Repository Implementation
class TeamRepositoryImpl implements TeamRepository {
  final FirebaseFirestore _firestore;

  TeamRepositoryImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<List<TeamEntity>> getAllTeams() async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.teamsCollection)
          .where('isActive', isEqualTo: true)
          .get();

      return snapshot.docs.map((doc) => TeamModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to get teams: $e');
    }
  }

  @override
  Stream<List<TeamEntity>> getTeamsStream() {
    return _firestore
        .collection(AppConstants.teamsCollection)
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => TeamModel.fromFirestore(doc)).toList());
  }

  @override
  Future<TeamEntity> getTeamById(String teamId) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.teamsCollection)
          .doc(teamId)
          .get();

      if (!doc.exists) {
        throw Exception('Team not found');
      }

      return TeamModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to get team: $e');
    }
  }

  @override
  Stream<TeamEntity> getTeamStream(String teamId) {
    return _firestore
        .collection(AppConstants.teamsCollection)
        .doc(teamId)
        .snapshots()
        .map((doc) => TeamModel.fromFirestore(doc));
  }

  @override
  Future<List<TeamEntity>> getTeamsByCategory(String category) async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.teamsCollection)
          .where('category', isEqualTo: category)
          .where('isActive', isEqualTo: true)
          .get();

      return snapshot.docs.map((doc) => TeamModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to get teams by category: $e');
    }
  }

  @override
  Future<List<TeamEntity>> getTopTeams({int limit = 10}) async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.teamsCollection)
          .where('isActive', isEqualTo: true)
          .orderBy('winRate', descending: true)
          .limit(limit)
          .get();

      return snapshot.docs.map((doc) => TeamModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to get top teams: $e');
    }
  }

  @override
  Future<List<TeamEntity>> searchTeams(String query) async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.teamsCollection)
          .where('isActive', isEqualTo: true)
          .get();

      final teams = snapshot.docs
          .map((doc) => TeamModel.fromFirestore(doc))
          .where((team) =>
              team.name.toLowerCase().contains(query.toLowerCase()) ||
              team.description.toLowerCase().contains(query.toLowerCase()))
          .toList();

      return teams;
    } catch (e) {
      throw Exception('Failed to search teams: $e');
    }
  }

  @override
  Future<List<TeamEntity>> getFollowingTeams(List<String> teamIds) async {
    try {
      if (teamIds.isEmpty) return [];

      final snapshot = await _firestore
          .collection(AppConstants.teamsCollection)
          .where(FieldPath.documentId, whereIn: teamIds)
          .get();

      return snapshot.docs.map((doc) => TeamModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to get following teams: $e');
    }
  }
}

