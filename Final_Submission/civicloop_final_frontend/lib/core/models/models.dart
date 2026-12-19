import 'dart:typed_data';
import 'package:flutter/material.dart' hide Badge;

/// Top-level problem categories.
enum ProblemCategory {
  garbageDumping('Garbage Dumping', Icons.delete_outline),
  roadsideLittering('Roadside Littering', Icons.cleaning_services),
  overflowingDustbins('Overflowing Dustbins', Icons.local_drink),
  blockedDrains('Blocked Drains', Icons.water_drop),
  stagnantWater('Stagnant Water', Icons.opacity),
  badOdour('Bad Odour', Icons.sentiment_dissatisfied),
  wasteSegregation('Waste Segregation', Icons.recycling),
  constructionWaste('Construction & Dust', Icons.construction),
  missedGarbageCollections('Missed Collections', Icons.schedule);

  const ProblemCategory(this.label, this.icon);

  final String label;
  final IconData icon;

  String get short => label.split(' ').first;
}

/// How serious a problem is.
enum Severity {
  low('Low', 0, Colors.green),
  medium('Medium', 1, Colors.amber),
  high('High', 2, Colors.orange),
  critical('Critical', 3, Colors.red);

  const Severity(this.label, this.order, this.color);

  final String label;
  final int order;
  final Color color;
}

/// Lifecycle of a reported problem.
enum ProblemStatus {
  open('Open'),
  inProgress('In progress'),
  solved('Solved');

  const ProblemStatus(this.label);
  final String label;
}

/// Who the user is.
enum UserCategory {
  citizen('Citizen'),
  student('Student'),
  employee('Employee'),
  organisation('Organisation');

  const UserCategory(this.label);
  final String label;
}

/// A geographic position. Real GPS returns lat/lng; the stylized map projects
/// these into its own bounds.
class GpsPoint {
  const GpsPoint(this.latitude, this.longitude);
  final double latitude;
  final double longitude;
}

class Badge {
  const Badge({
    required this.id,
    required this.name,
    required this.icon,
    required this.earned,
    this.description = '',
  });

  final String id;
  final String name;
  final IconData icon;
  final bool earned;
  final String description;

  Badge copyWith({bool? earned}) => Badge(
        id: id,
        name: name,
        icon: icon,
        earned: earned ?? this.earned,
        description: description,
      );
}

class Reward {
  const Reward({
    required this.id,
    required this.title,
    required this.pointsCost,
    required this.description,
    this.earned = false,
  });

  final String id;
  final String title;
  final int pointsCost;
  final String description;
  final bool earned;
}

class CommunityEvent {
  const CommunityEvent({
    required this.id,
    required this.title,
    required this.date,
    required this.position,
    required this.kind,
  });

  final String id;
  final String title;
  final DateTime date;
  final GpsPoint position;
  final String kind; // 'campaign' | 'cleanup' | 'drive' | 'workshop'
}

/// A single reported civic problem.
class CivicProblem {
  const CivicProblem({
    required this.id,
    required this.category,
    required this.severity,
    required this.status,
    required this.description,
    required this.position,
    required this.reportedAt,
    required this.neighbourhood,
    this.reporterName = 'Community member',
    this.views = 0,
    this.aiLabel,
    this.photoHint,
    this.photoBytes,
    this.mine = false,
  });

  final String id; // unique complaint id
  final ProblemCategory category; // different symbols
  final Severity severity; // high-priority highlight
  final ProblemStatus status; // solved / unsolved
  final String description;
  final GpsPoint position; // plotted on the map
  final DateTime reportedAt; // filter by date
  final String neighbourhood; // filter by neighbourhood
  final String reporterName;
  final int views; // frequently affected locations
  final String? aiLabel; // AI-identified label
  final Uint8List? photoBytes;
  final String? photoHint; // emoji/label used to fake a photo thumbnail
  final bool mine; // part of "my contributions"

  bool get isHighPriority => severity.order >= 2;
  bool get isOpen => status != ProblemStatus.solved;
}

/// A time-boxed daily quest (drives the "Game" surface).
class Quest {
  const Quest({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.icon,
    required this.rewards,
    required this.target,
    required this.done,
    this.urgent = false,
    this.category = QuestKind.daily,
  });

  final String id;
  final String title;
  final String description;
  final String image;
  final IconData icon;
  final QuestRewards rewards;
  final int target;
  final int done;
  final bool urgent;
  final QuestKind category;

  double get progress =>
      target == 0 ? 0.0 : (done / target).clamp(0.0, 1.0).toDouble();
  bool get isComplete => done >= target;
}

enum QuestKind { daily, goal, challenge }

class QuestRewards {
  const QuestRewards({this.xp = 0, this.points = 0, this.badges = const []});

  final int xp;
  final int points;
  final List<Badge> badges;
}

/// A persistent achievement, distinct from event-locked badges.
class Achievement {
  const Achievement({
    required this.id,
    required this.name,
    required this.icon,
    required this.image,
    required this.description,
    required this.earned,
    this.epic = false,
  });

  final String id;
  final String name;
  final IconData icon;
  final String image;
  final String description;
  final bool earned;
  final bool epic;

  Achievement copyWith({bool? earned}) => Achievement(
        id: id,
        name: name,
        icon: icon,
        image: image,
        description: description,
        earned: earned ?? this.earned,
        epic: epic,
      );
}

/// A single waste-scanner classification result.
class WasteAssessment {
  WasteAssessment({
    required this.type,
    required this.image,
    required this.recyclable,
    required this.compostable,
    required this.decomposition,
    required this.suggestion,
    this.composition = const [],
    this.isLive = false,
  });

  final String type;
  final String image;
  final bool recyclable;
  final bool compostable;
  final String decomposition;
  final String suggestion;
  final List<String> composition;
  final bool isLive;
}

/// The signed-in user.
class UserProfile {
  const UserProfile({
    required this.name,
    required this.email,
    required this.category,
    required this.city,
    required this.neighbourhood,
    required this.points,
    required this.rank,
    this.badges = const [],
    this.bio = '',
  });

  final String name;
  final String email;
  final UserCategory category;
  final String city;
  final String neighbourhood;
  final int points; // individual civic points
  final int rank; // leaderboard rank
  final List<Badge> badges; // earned badges
  final String bio;

  UserProfile copyWith({
    String? name,
    UserCategory? category,
    String? city,
    String? neighbourhood,
    String? bio,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email,
      category: category ?? this.category,
      city: city ?? this.city,
      neighbourhood: neighbourhood ?? this.neighbourhood,
      points: points,
      rank: rank,
      badges: badges,
      bio: bio ?? this.bio,
    );
  }

  String get initial => name.isEmpty ? '?' : name.substring(0, 1).toUpperCase();
}
