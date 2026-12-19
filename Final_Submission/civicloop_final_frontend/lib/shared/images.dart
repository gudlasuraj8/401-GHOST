import 'package:flutter/material.dart';

import '../core/mock_data.dart';
import '../core/models/models.dart';

/// Central image catalog. Every "name-only" option in the app pulls its visual
/// from here, so the UI reads as a real, illustrated website rather than a
/// list of text labels.
///
/// Photos come from the free, hotlinkable Lorem Picsum service, keyed by
/// stable seed so a given category always shows the same image. Category
/// icons are Material icons on a gradient tile, so they render identically
/// online or offline.
class AppImages {
  static String photo(String seed) =>
      'https://picsum.photos/seed/$seed/640/420';
  static String square(String seed) =>
      'https://picsum.photos/seed/$seed/480/480';

  // ---- problem categories: gradient + icon + photo seed ----
  static Gradient gradFor(ProblemCategory c) {
    final m = _categoryColors[c];
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [m!.start, m.end],
    );
  }

  static Icon iconFor(ProblemCategory c, {Color? color, double size = 22}) =>
      Icon(c.icon, color: color, size: size);

  static String photoFor(ProblemCategory c) => photo(c.name);

  static const Map<ProblemCategory, _Palette> _categoryColors = {
    ProblemCategory.garbageDumping: _Palette(
      Color(0xFFE57368),
      Color(0xFFB71C1C),
      Color(0xFF6D1B16),
    ),
    ProblemCategory.roadsideLittering: _Palette(
      Color(0xFFFFB74D),
      Color(0xFFEF6C00),
      Color(0xFF8C3A00),
    ),
    ProblemCategory.overflowingDustbins: _Palette(
      Color(0xFF81C784),
      Color(0xFF2E7D32),
      Color(0xFF1B5E20),
    ),
    ProblemCategory.blockedDrains: _Palette(
      Color(0xFF64B5F6),
      Color(0xFF1565C0),
      Color(0xFF0D3B66),
    ),
    ProblemCategory.stagnantWater: _Palette(
      Color(0xFF80DEEA),
      Color(0xFF00838F),
      Color(0xFF004D40),
    ),
    ProblemCategory.badOdour: _Palette(
      Color(0xFFB39DDB),
      Color(0xFF5E35B1),
      Color(0xFF311B92),
    ),
    ProblemCategory.wasteSegregation: _Palette(
      Color(0xFFA5D6A7),
      Color(0xFF388E3C),
      Color(0xFF1B5E20),
    ),
    ProblemCategory.constructionWaste: _Palette(
      Color(0xFFFFCC80),
      Color(0xFFE65100),
      Color(0xFFBF360C),
    ),
    ProblemCategory.missedGarbageCollections: _Palette(
      Color(0xFFEF9A9A),
      Color(0xFFC62828),
      Color(0xFFB71C1C),
    ),
  };

  /// A rounded image tile: the category's photo with a gradient + icon badge,
  /// so even a single-line "name" row feels like a designed card.
  static Widget categoryCard(ProblemCategory c, {double radius = 16}) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: gradFor(c),
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
        Positioned.fill(
          child: Opacity(
            opacity: 0.55,
            child: Image.network(
              photoFor(c),
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
          ),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black12, Colors.black54],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ---- waste-scanner types ----
  static const Map<String, String> wasteImages = {
    'Plastic': 'plastic-bottle',
    'Organic': 'organic-waste',
    'Paper': 'paper-cardboard',
    'Glass': 'glass-bottles',
    'Metal': 'cans-metal',
    'E-waste': 'electronic-waste',
    'Mixed': 'mixed-rubbish',
  };

  // ---- rewards ----
  static const Map<String, String> rewardImages = {
    'Free city bike day': 'city-bike',
    'Recycling voucher': 'recycling-voucher',
    'Green-gift 100': 'tree-planting',
  };

  static String photoForReward(String title) =>
      square(rewardImages[title] ?? 'reward-${title.length}');

  // ---- events ----
  static const Map<String, String> eventImages = {
    'cleanup': 'river-cleanup',
    'workshop': 'recycling-workshop',
    'drive': 'tree-plant-drive',
    'campaign': 'waste-audit',
  };

  static String photoForEvent(CommunityEvent e) =>
      square(eventImages[e.kind] ?? 'event-${e.id}');

  // ---- POI kinds ----
  static final Map<MapPointKind, String> poiImages = {
    MapPointKind.waste: 'waste-centre',
    MapPointKind.recycling: 'recycling-centre',
    MapPointKind.event: 'community-event',
    MapPointKind.user: 'my-location',
  };

  // ---- quest / achievement / badge images ----
  static String questImage(String seed) => square(seed);
  static String achievementImage(String seed) => square(seed);
}

class _Palette {
  const _Palette(this.start, this.end, this.deep);
  final Color start;
  final Color end;
  final Color deep;
}
