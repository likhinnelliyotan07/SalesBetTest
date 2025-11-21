import '../entities/team_entity.dart';

/// Team Repository Interface
/// Defines contracts for team data operations
abstract class TeamRepository {
  /// Get all teams
  Future<List<TeamEntity>> getAllTeams();

  /// Get teams stream
  Stream<List<TeamEntity>> getTeamsStream();

  /// Get team by ID
  Future<TeamEntity> getTeamById(String teamId);

  /// Get team stream
  Stream<TeamEntity> getTeamStream(String teamId);

  /// Get teams by category
  Future<List<TeamEntity>> getTeamsByCategory(String category);

  /// Get top teams
  Future<List<TeamEntity>> getTopTeams({int limit = 10});

  /// Search teams
  Future<List<TeamEntity>> searchTeams(String query);

  /// Get following teams
  Future<List<TeamEntity>> getFollowingTeams(List<String> teamIds);
}

