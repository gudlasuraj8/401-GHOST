import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'service_base.dart';

/// Gives reuse / transformation ideas for a scanned waste type. Real path hits
/// a generative endpoint; offline it returns a curated, deterministic set so
/// the "Waste Transformation" dashboard button always shows something inspiring.
class WasteTransformation {
  WasteTransformation({ServiceConfig? config})
      : config = config ?? defaultConfig;
  final ServiceConfig config;

  Future<List<TransformationIdea>> suggestFor(String wasteType) async {
    if (config.hasBackend) {
      try {
        final res = await http.get(
          Uri.parse(config.url('/waste/transform/$wasteType')),
        );
        if (res.statusCode == 200) {
          final list = List<Map<String, dynamic>>.from(
            jsonDecode(res.body) as List,
          );
          return list.map(_fromJson).toList();
        }
      } catch (_) {}
    }

    // ---- deterministic offline fallback ----
    await Future.delayed(const Duration(milliseconds: 400));
    final rnd = SeededRandom(hashSeed(wasteType));
    final ideas = _ideasFor(wasteType);
    rnd.shuffle(ideas);
    return ideas.take(3).toList();
  }

  static List<TransformationIdea> _ideasFor(String type) {
    final base = <TransformationIdea>[];
    switch (type) {
      case 'Plastic':
        base.addAll([
          TransformationIdea(
            'Eco-bricks',
            'Pack clean plastic into PET bottles to build furniture or walls.',
            'https://picsum.photos/seed/ecobrick/640/420',
            Icons.construction,
            50,
          ),
          TransformationIdea(
            'Plastic-to-filament',
            'Shred and extrude into 3D-printer filament.',
            'https://picsum.photos/seed/plastic-filament/640/420',
            Icons.print,
            80,
          ),
          TransformationIdea(
            'Upcycled planters',
            'Cut large bottles into self-watering plant pots.',
            'https://picsum.photos/seed/plastic-planter/640/420',
            Icons.grass,
            30,
          ),
        ]);
        break;
      case 'Organic':
        base.addAll([
          TransformationIdea(
            'Home compost',
            'Aerobic bin or vermicompost turns scraps into rich soil in 4–8 weeks.',
            'https://picsum.photos/seed/compost/640/420',
            Icons.eco,
            40,
          ),
          TransformationIdea(
            'Bokashi ferment',
            'Anaerobic fermentation for meat/dairy scraps; 2 weeks to soil.',
            'https://picsum.photos/seed/bokashi/640/420',
            Icons.science,
            60,
          ),
          TransformationIdea(
            'Community biogas',
            'Neighbourhood digester produces cooking gas + liquid fertilizer.',
            'https://picsum.photos/seed/biogas/640/420',
            Icons.local_fire_department,
            90,
          ),
        ]);
        break;
      case 'Paper':
        base.addAll([
          TransformationIdea(
            'Papercrete blocks',
            'Mix shredded paper + cement for lightweight insulating bricks.',
            'https://picsum.photos/seed/papercrete/640/420',
            Icons.layers,
            70,
          ),
          TransformationIdea(
            'Seed paper cards',
            'Embed wildflower seeds; plant the card after use.',
            'https://picsum.photos/seed/seedpaper/640/420',
            Icons.local_florist,
            35,
          ),
          TransformationIdea(
            'Moulded pulp packaging',
            'Compress into egg-carton-style protective inserts.',
            'https://picsum.photos/seed/pulp-pack/640/420',
            Icons.inventory_2,
            45,
          ),
        ]);
        break;
      case 'Glass':
        base.addAll([
          TransformationIdea(
            'Glass sand for construction',
            'Crush to sand substitute in concrete and road base.',
            'https://picsum.photos/seed/glass-sand/640/420',
            Icons.build,
            60,
          ),
          TransformationIdea(
            'Upcycled terrariums',
            'Cut jars into miniature ecosystems with moss and succulents.',
            'https://picsum.photos/seed/terrarium/640/420',
            Icons.terrain,
            40,
          ),
          TransformationIdea(
            'Bottle walls',
            'Stack coloured bottles in mortar for stained-glass walls.',
            'https://picsum.photos/seed/bottle-wall/640/420',
            Icons.wb_sunny,
            55,
          ),
        ]);
        break;
      case 'Metal':
        base.addAll([
          TransformationIdea(
            'Aluminium casting',
            'Melt cans into ingots for small jewellery or fittings.',
            'https://picsum.photos/seed/aluminium-cast/640/420',
            Icons.diamond,
            85,
          ),
          TransformationIdea(
            'Steel furniture frames',
            'Weld scrap steel into sturdy modular shelving.',
            'https://picsum.photos/seed/steel-frame/640/420',
            Icons.chair,
            75,
          ),
          TransformationIdea(
            'Art sculptures',
            'Community artists turn mixed metal into public art.',
            'https://picsum.photos/seed/metal-art/640/420',
            Icons.museum,
            50,
          ),
        ]);
        break;
      case 'E-waste':
        base.addAll([
          TransformationIdea(
            'Circuit board jewellery',
            'Etch and seal PCBs into pendants and earrings.',
            'https://picsum.photos/seed/pcb-jewellery/640/420',
            Icons.emoji_objects,
            90,
          ),
          TransformationIdea(
            'Component harvesting',
            'Desolder ICs, caps, connectors for repair kits.',
            'https://picsum.photos/seed/component-harvest/640/420',
            Icons.engineering,
            100,
          ),
          TransformationIdea(
            'Educational kits',
            'Curated e-waste parts for school STEM labs.',
            'https://picsum.photos/seed/edu-kit/640/420',
            Icons.school,
            70,
          ),
        ]);
        break;
      default:
        base.addAll([
          TransformationIdea(
            'Segregate at source',
            'The single biggest impact: separate before you throw.',
            'https://picsum.photos/seed/segregate/640/420',
            Icons.sort,
            20,
          ),
          TransformationIdea(
            'Community swap meet',
            'Trade usable items instead of discarding.',
            'https://picsum.photos/seed/swap-meet/640/420',
            Icons.swap_horiz,
            30,
          ),
          TransformationIdea(
            'Local upcycling hub',
            'Shared tools + space to turn trash into treasure.',
            'https://picsum.photos/seed/upcycle-hub/640/420',
            Icons.handyman,
            40,
          ),
        ]);
    }
    return base;
  }

  static TransformationIdea _fromJson(Map<String, dynamic> m) {
    return TransformationIdea(
      m['title'] as String? ?? '',
      m['description'] as String? ?? '',
      m['image'] as String? ?? '',
      _iconFrom('${m['icon'] ?? 'lightbulb'}'),
      (m['xp'] as num?)?.toInt() ?? 0,
    );
  }

  static IconData _iconFrom(String s) {
    if (s.contains('brick') || s.contains('construct'))
      return Icons.construction;
    if (s.contains('filament') || s.contains('print')) return Icons.print;
    if (s.contains('planter') || s.contains('plant')) return Icons.grass;
    if (s.contains('compost') || s.contains('soil')) return Icons.eco;
    if (s.contains('biogas')) return Icons.local_fire_department;
    if (s.contains('papercrete') || s.contains('block')) return Icons.layers;
    if (s.contains('seed')) return Icons.local_florist;
    if (s.contains('glass') || s.contains('sand')) return Icons.build;
    if (s.contains('terrarium')) return Icons.terrain;
    if (s.contains('bottle') || s.contains('wall')) return Icons.wb_sunny;
    if (s.contains('aluminium') || s.contains('cast')) return Icons.diamond;
    if (s.contains('steel') || s.contains('furniture')) return Icons.chair;
    if (s.contains('art') || s.contains('sculpt')) return Icons.museum;
    if (s.contains('pcb') || s.contains('jewellery'))
      return Icons.emoji_objects;
    if (s.contains('component') || s.contains('harvest'))
      return Icons.engineering;
    if (s.contains('educat') || s.contains('stem')) return Icons.school;
    if (s.contains('segregat')) return Icons.sort;
    if (s.contains('swap')) return Icons.swap_horiz;
    if (s.contains('hub') || s.contains('upcycl')) return Icons.handyman;
    return Icons.lightbulb;
  }
}

/// A single transformation idea with an image and XP reward.
class TransformationIdea {
  const TransformationIdea(
    this.title,
    this.description,
    this.image,
    this.icon,
    this.xpReward,
  );

  final String title;
  final String description;
  final String image;
  final IconData icon;
  final int xpReward;
}
