import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/bet_entity.dart';
import '../../domain/repositories/bet_repository.dart';
import '../models/bet_model.dart';

/// Bet Repository Implementation
class BetRepositoryImpl implements BetRepository {
  final FirebaseFirestore _firestore;
  final Uuid _uuid;

  BetRepositoryImpl({
    FirebaseFirestore? firestore,
    Uuid? uuid,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _uuid = uuid ?? const Uuid();

  @override
  Future<BetEntity> placeBet({
    required String userId,
    required String eventId,
    required String teamId,
    required int amount,
    required double odds,
  }) async {
    try {
      // Get event and team details
      final eventDoc = await _firestore
          .collection(AppConstants.eventsCollection)
          .doc(eventId)
          .get();
      
      final teamDoc = await _firestore
          .collection(AppConstants.teamsCollection)
          .doc(teamId)
          .get();

      if (!eventDoc.exists || !teamDoc.exists) {
        throw Exception('Event or team not found');
      }

      final eventData = eventDoc.data() as Map<String, dynamic>;
      final teamData = teamDoc.data() as Map<String, dynamic>;

      // Calculate potential win (NO LOSS MECHANIC: they keep their bet)
      final potentialWin = (amount * odds).round();

      final bet = BetModel(
        id: _uuid.v4(),
        userId: userId,
        eventId: eventId,
        teamId: teamId,
        teamName: teamData['name'] ?? '',
        teamLogo: teamData['logoUrl'],
        amount: amount,
        odds: odds,
        potentialWin: potentialWin,
        status: AppConstants.betStatusActive,
        placedAt: DateTime.now(),
        eventTitle: eventData['title'],
      );

      // Create bet document
      await _firestore
          .collection(AppConstants.betsCollection)
          .doc(bet.id)
          .set(bet.toFirestore());

      // Update user credits (deduct bet amount)
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .update({
        'credits': FieldValue.increment(-amount),
        'totalBets': FieldValue.increment(1),
      });

      return bet;
    } catch (e) {
      throw Exception('Failed to place bet: $e');
    }
  }

  @override
  Future<List<BetEntity>> getUserBets(String userId) async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.betsCollection)
          .where('userId', isEqualTo: userId)
          .orderBy('placedAt', descending: true)
          .get();

      return snapshot.docs.map((doc) => BetModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to get user bets: $e');
    }
  }

  @override
  Stream<List<BetEntity>> getUserBetsStream(String userId) {
    return _firestore
        .collection(AppConstants.betsCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('placedAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => BetModel.fromFirestore(doc)).toList());
  }

  @override
  Future<List<BetEntity>> getActiveBets(String userId) async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.betsCollection)
          .where('userId', isEqualTo: userId)
          .where('status', isEqualTo: AppConstants.betStatusActive)
          .orderBy('placedAt', descending: true)
          .get();

      return snapshot.docs.map((doc) => BetModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to get active bets: $e');
    }
  }

  @override
  Future<List<BetEntity>> getBetHistory(String userId) async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.betsCollection)
          .where('userId', isEqualTo: userId)
          .where('status', whereIn: [
            AppConstants.betStatusWon,
            AppConstants.betStatusLost,
            AppConstants.betStatusRefunded,
          ])
          .orderBy('settledAt', descending: true)
          .get();

      return snapshot.docs.map((doc) => BetModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to get bet history: $e');
    }
  }

  @override
  Future<BetEntity> getBetById(String betId) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.betsCollection)
          .doc(betId)
          .get();

      if (!doc.exists) {
        throw Exception('Bet not found');
      }

      return BetModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to get bet: $e');
    }
  }

  @override
  Future<void> settleBet({
    required String betId,
    required String status,
  }) async {
    try {
      final betDoc = await _firestore
          .collection(AppConstants.betsCollection)
          .doc(betId)
          .get();

      if (!betDoc.exists) {
        throw Exception('Bet not found');
      }

      final bet = BetModel.fromFirestore(betDoc);
      final now = DateTime.now();

      // Update bet status
      await _firestore
          .collection(AppConstants.betsCollection)
          .doc(betId)
          .update({
        'status': status,
        'settledAt': Timestamp.fromDate(now),
      });

      // NO LOSS MECHANIC:
      // - If won: Give potentialWin amount
      // - If lost: Give back the bet amount (no loss!)
      // - If refunded: Give back the bet amount

      int creditsToAdd = 0;
      int winsToAdd = 0;

      if (status == AppConstants.betStatusWon) {
        creditsToAdd = bet.potentialWin;
        winsToAdd = 1;
      } else if (status == AppConstants.betStatusLost) {
        // NO LOSS: Return the bet amount
        creditsToAdd = bet.amount;
      } else if (status == AppConstants.betStatusRefunded) {
        creditsToAdd = bet.amount;
      }

      // Update user credits and stats
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(bet.userId)
          .update({
        'credits': FieldValue.increment(creditsToAdd),
        if (winsToAdd > 0) 'totalWins': FieldValue.increment(winsToAdd),
      });
    } catch (e) {
      throw Exception('Failed to settle bet: $e');
    }
  }
}

