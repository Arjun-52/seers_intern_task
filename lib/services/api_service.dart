import 'dart:async';

import '../models/event_model.dart';

/// Simple mock API service that returns sample data with a small delay.
class ApiService {
	// Simulate network latency
	static Future<List<Event>> getEvents() async {
		await Future.delayed(const Duration(milliseconds: 400));
		return Event.sampleData;
	}

	static Future<List<Event>> getTrendingEvents() async {
		await Future.delayed(const Duration(milliseconds: 300));
		// For demo, use same sample data
		return Event.sampleData;
	}

	static Future<List<Map<String, String>>> getPromoters() async {
		await Future.delayed(const Duration(milliseconds: 250));
		return [
			{
				'name': 'Drix Entertainment',
				'desc': 'Event company based in Lucknow. Specialises in music and concerts.',
				'rating': '4.8',
				'image': 'assets/promoter1.png'
			},
			{
				'name': 'Central Events',
				'desc': 'Large scale promoters for theatre and live shows.',
				'rating': '4.6',
				'image': 'assets/promoter2.png'
			},
		];
	}
}
