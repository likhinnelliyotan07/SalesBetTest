import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/team_entity.dart';

/// Team Model
/// Data layer representation of a team
class TeamModel extends TeamEntity {
  const TeamModel({
    required super.id,
    required super.name,
    required super.description,
    required super.logoUrl,
    required super.category,
    required super.followers,
    required super.totalWins,
    required super.totalMatches,
    required super.winRate,
    required super.isActive,
    required super.createdAt,
  });

  factory TeamModel.fromEntity(TeamEntity entity) {
    return TeamModel(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      logoUrl: entity.logoUrl,
      category: entity.category,
      followers: entity.followers,
      totalWins: entity.totalWins,
      totalMatches: entity.totalMatches,
      winRate: entity.winRate,
      isActive: entity.isActive,
      createdAt: entity.createdAt,
    );
  }

  factory TeamModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TeamModel(
      id: doc.id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      logoUrl: data['logoUrl'] ?? '',
      category: data['category'] ?? '',
      followers: data['followers'] ?? 0,
      totalWins: data['totalWins'] ?? 0,
      totalMatches: data['totalMatches'] ?? 0,
      winRate: (data['winRate'] ?? 0.0).toDouble(),
      isActive: data['isActive'] ?? true,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'description': description,
      'logoUrl': logoUrl,
      'category': category,
      'followers': followers,
      'totalWins': totalWins,
      'totalMatches': totalMatches,
      'winRate': winRate,
      'isActive': isActive,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  TeamModel copyWith({
    String? id,
    String? name,
    String? description,
    String? logoUrl,
    String? category,
    int? followers,
    int? totalWins,
    int? totalMatches,
    double? winRate,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return TeamModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      logoUrl: logoUrl ?? this.logoUrl,
      category: category ?? this.category,
      followers: followers ?? this.followers,
      totalWins: totalWins ?? this.totalWins,
      totalMatches: totalMatches ?? this.totalMatches,
      winRate: winRate ?? this.winRate,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

