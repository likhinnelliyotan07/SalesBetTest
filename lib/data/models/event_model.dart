import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/event_entity.dart';

/// Event Model
/// Data layer representation of an event
class EventModel extends EventEntity {
  const EventModel({
    required super.id,
    required super.title,
    required super.description,
    required super.thumbnailUrl,
    required super.status,
    required super.homeTeamId,
    required super.awayTeamId,
    super.homeTeamName,
    super.awayTeamName,
    super.homeTeamLogo,
    super.awayTeamLogo,
    super.homeTeamScore,
    super.awayTeamScore,
    super.winnerTeamId,
    required super.startTime,
    super.endTime,
    required super.viewersCount,
    required super.homeTeamOdds,
    required super.awayTeamOdds,
    super.metadata,
  });

  factory EventModel.fromEntity(EventEntity entity) {
    return EventModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      thumbnailUrl: entity.thumbnailUrl,
      status: entity.status,
      homeTeamId: entity.homeTeamId,
      awayTeamId: entity.awayTeamId,
      homeTeamName: entity.homeTeamName,
      awayTeamName: entity.awayTeamName,
      homeTeamLogo: entity.homeTeamLogo,
      awayTeamLogo: entity.awayTeamLogo,
      homeTeamScore: entity.homeTeamScore,
      awayTeamScore: entity.awayTeamScore,
      winnerTeamId: entity.winnerTeamId,
      startTime: entity.startTime,
      endTime: entity.endTime,
      viewersCount: entity.viewersCount,
      homeTeamOdds: entity.homeTeamOdds,
      awayTeamOdds: entity.awayTeamOdds,
      metadata: entity.metadata,
    );
  }

  factory EventModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return EventModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      thumbnailUrl: data['thumbnailUrl'] ?? '',
      status: data['status'] ?? 'upcoming',
      homeTeamId: data['homeTeamId'] ?? '',
      awayTeamId: data['awayTeamId'] ?? '',
      homeTeamName: data['homeTeamName'],
      awayTeamName: data['awayTeamName'],
      homeTeamLogo: data['homeTeamLogo'],
      awayTeamLogo: data['awayTeamLogo'],
      homeTeamScore: data['homeTeamScore'],
      awayTeamScore: data['awayTeamScore'],
      winnerTeamId: data['winnerTeamId'],
      startTime: (data['startTime'] as Timestamp).toDate(),
      endTime: data['endTime'] != null ? (data['endTime'] as Timestamp).toDate() : null,
      viewersCount: data['viewersCount'] ?? 0,
      homeTeamOdds: (data['homeTeamOdds'] ?? 2.0).toDouble(),
      awayTeamOdds: (data['awayTeamOdds'] ?? 2.0).toDouble(),
      metadata: data['metadata'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'status': status,
      'homeTeamId': homeTeamId,
      'awayTeamId': awayTeamId,
      'homeTeamName': homeTeamName,
      'awayTeamName': awayTeamName,
      'homeTeamLogo': homeTeamLogo,
      'awayTeamLogo': awayTeamLogo,
      'homeTeamScore': homeTeamScore,
      'awayTeamScore': awayTeamScore,
      'winnerTeamId': winnerTeamId,
      'startTime': Timestamp.fromDate(startTime),
      'endTime': endTime != null ? Timestamp.fromDate(endTime!) : null,
      'viewersCount': viewersCount,
      'homeTeamOdds': homeTeamOdds,
      'awayTeamOdds': awayTeamOdds,
      'metadata': metadata,
    };
  }
}

