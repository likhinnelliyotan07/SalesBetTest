import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/bet_entity.dart';

/// Bet Model
/// Data layer representation of a bet
class BetModel extends BetEntity {
  const BetModel({
    required super.id,
    required super.userId,
    required super.eventId,
    required super.teamId,
    required super.teamName,
    super.teamLogo,
    required super.amount,
    required super.odds,
    required super.potentialWin,
    required super.status,
    required super.placedAt,
    super.settledAt,
    super.eventTitle,
  });

  factory BetModel.fromEntity(BetEntity entity) {
    return BetModel(
      id: entity.id,
      userId: entity.userId,
      eventId: entity.eventId,
      teamId: entity.teamId,
      teamName: entity.teamName,
      teamLogo: entity.teamLogo,
      amount: entity.amount,
      odds: entity.odds,
      potentialWin: entity.potentialWin,
      status: entity.status,
      placedAt: entity.placedAt,
      settledAt: entity.settledAt,
      eventTitle: entity.eventTitle,
    );
  }

  factory BetModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return BetModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      eventId: data['eventId'] ?? '',
      teamId: data['teamId'] ?? '',
      teamName: data['teamName'] ?? '',
      teamLogo: data['teamLogo'],
      amount: data['amount'] ?? 0,
      odds: (data['odds'] ?? 2.0).toDouble(),
      potentialWin: data['potentialWin'] ?? 0,
      status: data['status'] ?? 'active',
      placedAt: (data['placedAt'] as Timestamp).toDate(),
      settledAt: data['settledAt'] != null ? (data['settledAt'] as Timestamp).toDate() : null,
      eventTitle: data['eventTitle'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'eventId': eventId,
      'teamId': teamId,
      'teamName': teamName,
      'teamLogo': teamLogo,
      'amount': amount,
      'odds': odds,
      'potentialWin': potentialWin,
      'status': status,
      'placedAt': Timestamp.fromDate(placedAt),
      'settledAt': settledAt != null ? Timestamp.fromDate(settledAt!) : null,
      'eventTitle': eventTitle,
    };
  }

  BetModel copyWith({
    String? id,
    String? userId,
    String? eventId,
    String? teamId,
    String? teamName,
    String? teamLogo,
    int? amount,
    double? odds,
    int? potentialWin,
    String? status,
    DateTime? placedAt,
    DateTime? settledAt,
    String? eventTitle,
  }) {
    return BetModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      eventId: eventId ?? this.eventId,
      teamId: teamId ?? this.teamId,
      teamName: teamName ?? this.teamName,
      teamLogo: teamLogo ?? this.teamLogo,
      amount: amount ?? this.amount,
      odds: odds ?? this.odds,
      potentialWin: potentialWin ?? this.potentialWin,
      status: status ?? this.status,
      placedAt: placedAt ?? this.placedAt,
      settledAt: settledAt ?? this.settledAt,
      eventTitle: eventTitle ?? this.eventTitle,
    );
  }
}

