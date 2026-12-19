import 'package:flutter/material.dart' hide Badge;

import 'models/models.dart';

/// A fake but coherent dataset so the app runs end-to-end in the browser with
/// zero backend. The whole app reads from here; when a real API lands, swap
/// the static getters for network calls and the UI stays the same.
class Mock {
  static const String city = 'Pune';

  static const List<String> cities = [
    'Pune',
    'Mumbai',
    'Bengaluru',
    'Hyderabad',
    'Chennai',
    'Delhi',
  ];

  static const List<String> neighbourhoods = [
    'Kothrud',
    'Viman Nagar',
    'Baner',
    'Aundh',
    'Pashan',
    'Katraji',
    'Hadapsar',
    'Warje',
  ];

  static final UserProfile user = UserProfile(
    name: 'Aarav Sharma',
    email: 'aarav@example.com',
    category: UserCategory.citizen,
    city: city,
    neighbourhood: 'Kothrud',
    points: 1240,
    rank: 12,
    bio: 'Community volunteer. I report civic issues and join cleanups.',
    badges: [
      const Badge(
        id: 'b1',
        name: 'First Report',
        icon: Icons.flag,
        earned: true,
        description: 'Submitted your first civic report.',
      ),
      const Badge(
        id: 'b2',
        name: 'Neighbourhood Hero',
        icon: Icons.stars,
        earned: true,
        description: 'Top 10 in your neighbourhood this quarter.',
      ),
      const Badge(
        id: 'b3',
        name: 'Recycling Rookie',
        icon: Icons.eco,
        earned: true,
        description: 'Ran 3 waste-transformation scans.',
      ),
      const Badge(
        id: 'b4',
        name: '100-Point Club',
        icon: Icons.workspace_premium,
        earned: false,
        description: 'Earn 1000 civic points.',
      ),
      const Badge(
        id: 'b5',
        name: 'Cleanup Captain',
        icon: Icons.celebration,
        earned: false,
        description: 'Join 5 community cleanups.',
      ),
    ],
  );

  /// Rewards the user can redeem points for.
  static final List<Reward> rewards = [
    const Reward(
      id: 'r1',
      title: 'Free city bike day',
      pointsCost: 200,
      description: 'One-day free pass on the city e-bike share.',
    ),
    const Reward(
      id: 'r2',
      title: 'Recycling voucher',
      pointsCost: 350,
      description: 'Voucher for a recycling / composting kit.',
      earned: true,
    ),
    const Reward(
      id: 'r3',
      title: 'Green-gift 100',
      pointsCost: 500,
      description: 'Donation of 100 pts to a local tree-plant drive.',
    ),
  ];

  /// Nearby problems shown on the dashboard and the map.
  /// Positions are in the map's own coordinate space (0..1) for the stylized
  /// web map; [problemsGps] maps the same ids to GPS for the real geolocator
  /// path.
  static final List<CivicProblem> problems = [
    _p(
      'C-1042',
      ProblemCategory.garbageDumping,
      Severity.high,
      ProblemStatus.open,
      'Pile of construction debris dumped along the service road.',
      0.28,
      0.34,
      'Kothrud',
      42,
      '2 days ago',
      ai: 'Garbage / debris',
      photo: 'Debris pile',
    ),
    _p(
      'C-1043',
      ProblemCategory.stagnantWater,
      Severity.medium,
      ProblemStatus.open,
      'Water pooling at the low point of MG Road drain.',
      0.46,
      0.40,
      'Viman Nagar',
      18,
      '5 days ago',
      ai: 'Stagnant water',
      photo: 'Puddle',
    ),
    _p(
      'C-1044',
      ProblemCategory.blockedDrains,
      Severity.critical,
      ProblemStatus.open,
      'Drain completely blocked, overflow into the lane during rain.',
      0.60,
      0.28,
      'Kothrud',
      61,
      '1 day ago',
      ai: 'Blocked drain',
      photo: 'Blocked drain',
    ),
    _p(
      'C-1045',
      ProblemCategory.overflowingDustbins,
      Severity.low,
      ProblemStatus.inProgress,
      'Municipal dustbin overflowing on Sunday night.',
      0.74,
      0.52,
      'Baner',
      9,
      '6 days ago',
      ai: 'Overflowing dustbin',
      photo: 'Dustbin',
    ),
    _p(
      'C-1046',
      ProblemCategory.badOdour,
      Severity.medium,
      ProblemStatus.solved,
      'Foul smell near the old dumping ground, cleared.',
      0.36,
      0.66,
      'Aundh',
      33,
      '2 weeks ago',
      ai: 'Odour source',
      photo: 'Cleared site',
    ),
    _p(
      'C-1047',
      ProblemCategory.constructionWaste,
      Severity.high,
      ProblemStatus.open,
      'Night-time construction waste dumping at the park entrance.',
      0.82,
      0.38,
      'Pashan',
      27,
      '3 days ago',
      ai: 'Construction waste',
      photo: 'Site waste',
    ),
    _p(
      'C-1048',
      ProblemCategory.roadsideLittering,
      Severity.low,
      ProblemStatus.open,
      'Plastic and packets scattered along the tree line.',
      0.18,
      0.60,
      'Katraji',
      12,
      '4 days ago',
      photo: 'Litter',
    ),
    _p(
      'C-1049',
      ProblemCategory.missedGarbageCollections,
      Severity.medium,
      ProblemStatus.open,
      'Collection skipped for three days in this block.',
      0.52,
      0.78,
      'Hadapsar',
      21,
      '2 days ago',
      photo: 'Collection miss',
    ),
    _p(
      'C-1050',
      ProblemCategory.wasteSegregation,
      Severity.low,
      ProblemStatus.solved,
      'Mixed wet/dry waste, now separated after drive.',
      0.68,
      0.70,
      'Warje',
      8,
      '3 weeks ago',
      ai: 'Segregation',
      photo: 'Segregated',
    ),
  ];

  static final List<CommunityEvent> events = [
    CommunityEvent(
      id: 'e1',
      title: 'Riverfront Cleanup',
      date: DateTime(2026, 12, 21, 9, 0),
      kind: 'cleanup',
      position: const GpsPoint(0.4, 0.5),
    ),
    CommunityEvent(
      id: 'e2',
      title: 'Recycling Workshop',
      date: DateTime(2026, 12, 24, 17, 0),
      kind: 'workshop',
      position: const GpsPoint(0.7, 0.4),
    ),
    CommunityEvent(
      id: 'e3',
      title: 'Tree-Plant Drive',
      date: DateTime(2026, 12, 28, 8, 0),
      kind: 'drive',
      position: const GpsPoint(0.3, 0.7),
    ),
    CommunityEvent(
      id: 'e4',
      title: 'Waste Audit Campaign',
      date: DateTime(2027, 1, 3, 10, 0),
      kind: 'campaign',
      position: const GpsPoint(0.6, 0.6),
    ),
  ];

  /// Places of interest on the neighbourhood map.
  static final List<MapPoint> pois = [
    MapPoint(
      id: 'p1',
      label: 'Waste Collection Centre',
      kind: MapPointKind.waste,
      position: const GpsPoint(0.5, 0.45),
    ),
    MapPoint(
      id: 'p2',
      label: 'Recycling Centre',
      kind: MapPointKind.recycling,
      position: const GpsPoint(0.72, 0.58),
    ),
    MapPoint(
      id: 'p3',
      label: 'Community Event - Riverfront',
      kind: MapPointKind.event,
      position: const GpsPoint(0.4, 0.5),
    ),
    MapPoint(
      id: 'p4',
      label: 'Recycling Centre (South)',
      kind: MapPointKind.recycling,
      position: const GpsPoint(0.32, 0.74),
    ),
  ];

  /// The user's live location.
  static const GpsPoint myLocation = GpsPoint(0.55, 0.48);

  /// Personal contribution history.
  static final List<Contribution> contributions = [
    Contribution(
      'C-1044',
      'Blocked drain',
      'Verified & escalated to ward office',
      'Open',
      DateTime.now().subtract(const Duration(days: 1)),
    ),
    Contribution(
      'C-1042',
      'Garbage dumping',
      'Reported, under review',
      'Open',
      DateTime.now().subtract(const Duration(days: 2)),
    ),
    Contribution(
      'C-1046',
      'Bad odour',
      'Resolved by sanitation team',
      'Solved',
      DateTime.now().subtract(const Duration(days: 14)),
    ),
    Contribution(
      'C-1050',
      'Waste segregation',
      'Segregation drive completed',
      'Solved',
      DateTime.now().subtract(const Duration(days: 21)),
    ),
  ];

  /// Leaderboard for the "individual leaderboards" requirement.
  static final List<LeaderRow> leaderboard = [
    LeaderRow(3, 'Meera N.', 'Baner', 1580),
    LeaderRow(11, 'Aarav Sharma', 'Kothrud', 1240),
    LeaderRow(24, 'Rohan K.', 'Aundh', 980),
    LeaderRow(40, 'Sana P.', 'Pashan', 760),
    LeaderRow(77, 'Ibrahim S.', 'Warje', 410),
  ];

  /// Keyword-based demo classification, deterministic and offline.
  static AiGuess identifyProblem({
    required String keyword,
    required String? categoryHint,
  }) {
    final k = keyword.toLowerCase();
    ProblemCategory? match;
    if (k.contains('collection') ||
        k.contains('missed') ||
        k.contains('skip')) {
      match = ProblemCategory.missedGarbageCollections;
    } else if (k.contains('construction') ||
        k.contains('cement') ||
        k.contains('debris')) {
      match = ProblemCategory.constructionWaste;
    } else if (k.contains('dustbin') || k.contains('overflowing bin')) {
      match = ProblemCategory.overflowingDustbins;
    } else if (k.contains('drain') || k.contains('blocked')) {
      match = ProblemCategory.blockedDrains;
    } else if (k.contains('smell') ||
        k.contains('odour') ||
        k.contains('odor')) {
      match = ProblemCategory.badOdour;
    } else if (k.contains('water') ||
        k.contains('pool') ||
        k.contains('puddle')) {
      match = ProblemCategory.stagnantWater;
    } else if (k.contains('garbage') || k.contains('dump')) {
      match = ProblemCategory.garbageDumping;
    } else if (k.contains('litter') ||
        k.contains('packet') ||
        k.contains('plastic')) {
      match = ProblemCategory.roadsideLittering;
    } else if (k.contains('waste') ||
        k.contains('segregat') ||
        k.contains('recycle')) {
      match = ProblemCategory.wasteSegregation;
    }

    final cat = match ??
        (categoryHint == null
            ? ProblemCategory.roadsideLittering
            : _fromName(categoryHint));
    final severity = _severityFor(cat, keyword: keyword);
    final confidence = 0.68 + (k.length % 5) * 0.04;
    return AiGuess(
      category: cat,
      severity: severity,
      confidence: confidence,
      note:
          'Offline keyword estimate: "${cat.short}". Review before submitting.',
    );
  }

  static ProblemCategory _fromName(String name) {
    for (final c in ProblemCategory.values) {
      if (c.label.toLowerCase().contains(name.toLowerCase())) return c;
    }
    return ProblemCategory.roadsideLittering;
  }

  static Severity _severityFor(ProblemCategory c, {required String keyword}) {
    final low = keyword.toLowerCase();
    if (low.contains('critical') ||
        low.contains('severe') ||
        low.contains('overflow')) {
      return Severity.critical;
    }
    switch (c) {
      case ProblemCategory.blockedDrains:
      case ProblemCategory.constructionWaste:
        return Severity.high;
      case ProblemCategory.roadsideLittering:
      case ProblemCategory.wasteSegregation:
      case ProblemCategory.missedGarbageCollections:
        return Severity.low;
      default:
        return Severity.medium;
    }
  }

  static CivicProblem _p(
    String id,
    ProblemCategory category,
    Severity severity,
    ProblemStatus status,
    String description,
    double x,
    double y,
    String neighbourhood,
    int views,
    String ago, {
    String? ai,
    String? photo,
  }) {
    return CivicProblem(
      id: id,
      category: category,
      severity: severity,
      status: status,
      description: description,
      position: GpsPoint(x, y), // reuse GpsPoint as map-space x,y
      reportedAt: DateTime.now().subtract(const Duration(days: 3)),
      neighbourhood: neighbourhood,
      views: views,
      aiLabel: ai,
      photoHint: photo,
      mine: id == 'C-1044' || id == 'C-1042',
    );
  }
}

class MapPoint {
  const MapPoint({
    required this.id,
    required this.label,
    required this.kind,
    required this.position,
  });

  final String id;
  final String label;
  final MapPointKind kind;
  final GpsPoint position;
}

enum MapPointKind { waste, recycling, event, user }

class Contribution {
  Contribution(
    this.problemId,
    this.title,
    this.note,
    this.statusLabel,
    this.when,
  );
  final String problemId;
  final String title;
  final String note;
  final String statusLabel;
  final DateTime when;
}

class LeaderRow {
  const LeaderRow(this.rank, this.name, this.neighbourhood, this.points);
  final int rank;
  final String name;
  final String neighbourhood;
  final int points;
}

class AiGuess {
  AiGuess({
    required this.category,
    required this.severity,
    required this.confidence,
    required this.note,
    this.isLive = false,
  });
  final bool isLive;
  final ProblemCategory category;
  final Severity severity;
  final double confidence;
  final String note;
}
