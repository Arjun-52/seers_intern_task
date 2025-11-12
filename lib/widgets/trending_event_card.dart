import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../models/event_model.dart';
import '../screens/event_detail_screen.dart';

class TrendingEventCard extends StatelessWidget {
  final Event event;
  const TrendingEventCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EventDetailScreen(event: event))),
      child: Container(
        width: 260,
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)]),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
              child: Image.asset(event.image, height: 170, width: double.infinity, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [Color(0xFF0D6E31), Color(0xFF00A86B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(bounds),
                  child: Text(event.title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: Colors.white)),
                ),
                const SizedBox(height: 8),
                Text('${event.location} • ${event.date}', style: const TextStyle(color: Colors.grey, fontSize: 13)),
                const SizedBox(height: 12),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('₹${event.price} Onwards', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 14)),
                  Transform.rotate(angle: -math.pi / 4, child: const Icon(Icons.arrow_forward_outlined, size: 18, color: Colors.grey))
                ])
              ]),
            )
          ],
        ),
      ),
    );
  }
}
