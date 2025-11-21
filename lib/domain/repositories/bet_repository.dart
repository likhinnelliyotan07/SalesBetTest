import '../entities/bet_entity.dart';

/// Bet Repository Interface
/// Defines contracts for betting operations
abstract class BetRepository {
  /// Place a bet
  Future<BetEntity> placeBet({
    required String userId,
    required String eventId,
    required String teamId,
    required int amount,
    required double odds,
  });

  /// Get user bets
  Future<List<BetEntity>> getUserBets(String userId);

  /// Get user bets stream
  Stream<List<BetEntity>> getUserBetsStream(String userId);

  /// Get active bets
  Future<List<BetEntity>> getActiveBets(String userId);

  /// Get bet history
  Future<List<BetEntity>> getBetHistory(String userId);

  /// Get bet by ID
  Future<BetEntity> getBetById(String betId);

  /// Settle bet (mark as won/lost)
  Future<void> settleBet({
    required String betId,
    required String status,
  });
}

