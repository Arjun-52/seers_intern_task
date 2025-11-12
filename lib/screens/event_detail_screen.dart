import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../models/event_model.dart';

class EventDetailScreen extends StatelessWidget {
  final Event event;
  const EventDetailScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        // Custom left-facing arrow that returns to the first route (BaseScreen)
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
        ),
        title: Text(event.title, style: const TextStyle(color: Colors.black)),
        actions: const [Padding(padding: EdgeInsets.only(right: 12), child: Icon(Icons.share_outlined, color: Colors.black))],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: Colors.grey.shade200),
                  child: ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.asset(event.image, height: 240, width: double.infinity, fit: BoxFit.cover)),
                ),
                const SizedBox(height: 16),
                Text(event.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                // multiple date/time rows (for demo we show the same date twice)
                _DateRow(label: 'Date and Time', value: event.date),
                const SizedBox(height: 8),
                _DateRow(label: 'Date and Time', value: event.date),
                const SizedBox(height: 24),
                const SizedBox(height: 120),
              ]),
            ),
          ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 12, offset: const Offset(0, -4))]),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Base Price', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  const SizedBox(height: 6),
                  Text('₹${event.price}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                ]),
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0D6E31), padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    child: const Text('Book Now', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                )
              ]),
            )
        ],
      ),
    );
  }
}

class _DateRow extends StatelessWidget {
  final String label;
  final String value;
  const _DateRow({Key? key, required this.label, required this.value}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.calendar_today_outlined, color: Colors.grey)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: const TextStyle(color: Colors.grey)), const SizedBox(height: 4), Text(value, style: const TextStyle(fontWeight: FontWeight.w600))])),
  Transform.rotate(angle: -math.pi / 4, child: const Icon(Icons.arrow_forward_outlined, color: Colors.green))
      ],
    );
  }
}
