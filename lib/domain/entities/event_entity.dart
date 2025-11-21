import 'package:equatable/equatable.dart';

/// Event Entity
/// Domain layer representation of an event/match
class EventEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final String status; // upcoming, live, completed, cancelled
  final String homeTeamId;
  final String awayTeamId;
  final String? homeTeamName;
  final String? awayTeamName;
  final String? homeTeamLogo;
  final String? awayTeamLogo;
  final int? homeTeamScore;
  final int? awayTeamScore;
  final String? winnerTeamId;
  final DateTime startTime;
  final DateTime? endTime;
  final int viewersCount;
  final double homeTeamOdds;
  final double awayTeamOdds;
  final Map<String, dynamic>? metadata;

  const EventEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.status,
    required this.homeTeamId,
    required this.awayTeamId,
    this.homeTeamName,
    this.awayTeamName,
    this.homeTeamLogo,
    this.awayTeamLogo,
    this.homeTeamScore,
    this.awayTeamScore,
    this.winnerTeamId,
    required this.startTime,
    this.endTime,
    required this.viewersCount,
    required this.homeTeamOdds,
    required this.awayTeamOdds,
    this.metadata,
  });

  bool get isLive => status == 'live';
  bool get isUpcoming => status == 'upcoming';
  bool get isCompleted => status == 'completed';

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        thumbnailUrl,
        status,
        homeTeamId,
        awayTeamId,
        homeTeamName,
        awayTeamName,
        homeTeamLogo,
        awayTeamLogo,
        homeTeamScore,
        awayTeamScore,
        winnerTeamId,
        startTime,
        endTime,
        viewersCount,
        homeTeamOdds,
        awayTeamOdds,
        metadata,
      ];
}

