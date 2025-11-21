import 'package:equatable/equatable.dart';

/// Bet Entity
/// Domain layer representation of a bet
class BetEntity extends Equatable {
  final String id;
  final String userId;
  final String eventId;
  final String teamId;
  final String teamName;
  final String? teamLogo;
  final int amount;
  final double odds;
  final int potentialWin;
  final String status; // active, won, lost, refunded
  final DateTime placedAt;
  final DateTime? settledAt;
  final String? eventTitle;

  const BetEntity({
    required this.id,
    required this.userId,
    required this.eventId,
    required this.teamId,
    required this.teamName,
    this.teamLogo,
    required this.amount,
    required this.odds,
    required this.potentialWin,
    required this.status,
    required this.placedAt,
    this.settledAt,
    this.eventTitle,
  });

  bool get isActive => status == 'active';
  bool get isWon => status == 'won';
  bool get isLost => status == 'lost';
  bool get isRefunded => status == 'refunded';

  @override
  List<Object?> get props => [
    id,
    userId,
    eventId,
    teamId,
    teamName,
    teamLogo,
    amount,
    odds,
    potentialWin,
    status,
    placedAt,
    settledAt,
    eventTitle,
  ];
}
