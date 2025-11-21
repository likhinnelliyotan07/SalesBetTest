import 'package:equatable/equatable.dart';

/// Team Entity
/// Domain layer representation of a team
class TeamEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final String logoUrl;
  final String category;
  final int followers;
  final int totalWins;
  final int totalMatches;
  final double winRate;
  final bool isActive;
  final DateTime createdAt;

  const TeamEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.logoUrl,
    required this.category,
    required this.followers,
    required this.totalWins,
    required this.totalMatches,
    required this.winRate,
    required this.isActive,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        logoUrl,
        category,
        followers,
        totalWins,
        totalMatches,
        winRate,
        isActive,
        createdAt,
      ];
}

