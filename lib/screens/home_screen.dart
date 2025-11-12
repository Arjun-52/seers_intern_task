import 'package:flutter/material.dart';
import '../models/event_model.dart';
import '../services/api_service.dart';
import '../widgets/event_card.dart';
import '../widgets/trending_event_card.dart';
import '../widgets/promoter_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Event>> _eventsFuture;
  late Future<List<Event>> _trendingFuture;
  late Future<List<Map<String, String>>> _promotersFuture;

  @override
  void initState() {
    super.initState();
    _eventsFuture = ApiService.getEvents();
    _trendingFuture = ApiService.getTrendingEvents();
    _promotersFuture = ApiService.getPromoters();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            setState(() {
              _eventsFuture = ApiService.getEvents();
              _trendingFuture = ApiService.getTrendingEvents();
              _promotersFuture = ApiService.getPromoters();
            });
            await Future.wait([_eventsFuture, _trendingFuture]);
          },                       
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back arrow (returns to BaseScreen) - fixed visible size
                SizedBox(
                  height: 56,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      iconSize: 26,
                      padding: const EdgeInsets.all(8),
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () {
                        Navigator.of(context).popUntil((route) => route.isFirst);
                      },
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.white, Color(0xFFFFE6E6)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Location row with black text/icon (kept black)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                                const Icon(Icons.location_on_outlined, size: 22, color: Colors.black),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ShaderMask(
                                      shaderCallback: (bounds) => const LinearGradient(
                                        colors: [Color(0xFF0D6E31), Color(0xFF00A86B)],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(bounds),
                                      child: const Text(
                                    "Haldwani",
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                    ),
                                    const SizedBox(height: 4),
                                    ShaderMask(
                                      shaderCallback: (bounds) => const LinearGradient(
                                        colors: [Color(0xFF0D6E31), Color(0xFF00A86B)],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(bounds),
                                      child: const Text('Uttarakhand, India', style: TextStyle(fontSize: 16, color: Colors.white)),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                          Row(children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(color: const Color(0xFF0D6E31), borderRadius: BorderRadius.circular(28)),
                              child: Row(children: const [Icon(Icons.flash_on, size: 16, color: Colors.white), SizedBox(width: 8), Text('Get Plus', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600))]),
                            ),
                            const SizedBox(width: 12),
                            Container(width: 36, height: 36, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade300)), child: const Icon(Icons.person)),
                          ])
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Search bar
                      Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(color: const Color(0xFFF4F4F4), borderRadius: BorderRadius.circular(14)),
                        child: Row(children: const [Icon(Icons.search, color: Color(0xFFB0B0B0), size: 22), SizedBox(width: 10), Expanded(child: Text('Search for events', style: TextStyle(color: Color(0xFFB0B0B0), fontSize: 16)))]),
                      ),
                      const SizedBox(height: 16),
                      // Hero banner
                      Container(
                        height: 160,
                        decoration: BoxDecoration(color: const Color(0xFFFFE6E6), borderRadius: BorderRadius.circular(16)),
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                              ShaderMask(
                                shaderCallback: (bounds) => const LinearGradient(
                                  colors: [Color(0xFF0D6E31), Color(0xFF00A86B)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ).createShader(bounds),
                                child: const Text('Central Square', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white)),
                              ),
                              const SizedBox(height: 6),
                              ShaderMask(
                                shaderCallback: (bounds) => const LinearGradient(
                                  colors: [Color(0xFF0D6E31), Color(0xFF00A86B)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ).createShader(bounds),
                                child: const Text('YOUR NEW\nADDRESS FOR\nGROWTH', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Category buttons row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                    decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(14)),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                      _CategoryIcon(label: 'Music', icon: Icons.music_note),
                      _CategoryIcon(label: 'Standup', icon: Icons.theater_comedy),
                      _CategoryIcon(label: 'Poetry', icon: Icons.menu_book),
                      _CategoryIcon(label: 'Theatre', icon: Icons.movie),
                    ]),
                  ),
                ),

                const SizedBox(height: 20),

                // Trending section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Center(
                      child: ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [Color(0xFF0D6E31), Color(0xFF00A86B)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ).createShader(bounds),
                        child: const Text('Trending this week', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16)),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 260,
                      child: FutureBuilder<List<Event>>(
                        future: _trendingFuture,
                        builder: (context, snapshot) {
                          if (!snapshot.hasData) return const Center(child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2)));
                          final items = snapshot.data!;
                          return ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) => TrendingEventCard(event: items[index]),
                            separatorBuilder: (_, __) => const SizedBox(width: 12),
                            itemCount: items.length,
                          );
                        },
                      ),
                    ),
                  ]),
                ),

                const SizedBox(height: 24),

                // Artists row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(width: 40, height: 1, color: Colors.grey.shade400),
                            const SizedBox(width: 12),
                            const Text('Artists on Tixoo', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black)),
                            const SizedBox(width: 12),
                            Container(width: 40, height: 1, color: Colors.grey.shade400),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 90,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (c, i) => Column(children: [
                            Stack(
                              children: [
                                Container(width: 60, height: 60, decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Colors.grey.shade200)),
                                Positioned(
                                  top: 4,
                                  right: 4,
                                  child: Container(
                                    width: 18,
                                    height: 18,
                                    decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.circular(9)),
                                    child: const Icon(Icons.favorite, size: 12, color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            const SizedBox(width: 70, child: Center(child: Text('Artist', style: TextStyle(fontSize: 12))))
                          ]),
                          separatorBuilder: (_, __) => const SizedBox(width: 12),
                          itemCount: 9,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // All Events header - centered with filters below
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(width: 40, height: 1, color: Colors.grey.shade400),
                            const SizedBox(width: 12),
                            const Text('All Events', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black)),
                            const SizedBox(width: 12),
                            Container(width: 40, height: 1, color: Colors.grey.shade400),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Filter chips in a single horizontally scrollable row
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(width: 4),
                            _FilterChip(label: 'Filters', icon: Icons.filter_list),
                            const SizedBox(width: 8),
                            _FilterChip(label: 'Today'),
                            const SizedBox(width: 8),
                            _FilterChip(label: 'Tomorrow'),
                            const SizedBox(width: 8),
                            _FilterChip(label: '10km far away'),
                            const SizedBox(width: 8),
                            _FilterChip(label: 'Music'),
                            const SizedBox(width: 4),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Events list
                FutureBuilder<List<Event>>(
                  future: _eventsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState != ConnectionState.done) {
                      return const Padding(padding: EdgeInsets.symmetric(vertical: 40), child: Center(child: CircularProgressIndicator()));
                    }
                    final events = snapshot.data ?? [];
                    if (events.isEmpty) return const Center(child: Padding(padding: EdgeInsets.symmetric(vertical: 40), child: Text('No events')));
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: (events.length < 5) ? events.length : 5,
                      itemBuilder: (context, index) => EventCard(event: events[index]),
                    );
                  },
                ),

                const SizedBox(height: 18),

                // Offers / Promoters
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(width: 40, height: 1, color: Colors.grey.shade400),
                          const SizedBox(width: 12),
                          const Text('Offers On Tixoo', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black)),
                          const SizedBox(width: 12),
                          Container(width: 40, height: 1, color: Colors.grey.shade400),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            colors: [Colors.white, Color(0xFF00BCD4)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ).createShader(bounds),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('10% Cashback', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
                              const SizedBox(height: 4),
                              const Text('on HDFC bank Debit & Credit Cards', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(width: 40, height: 1, color: Colors.grey.shade400),
                          const SizedBox(width: 12),
                          const Text('Promoters On Tixoo', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black)),
                          const SizedBox(width: 12),
                          Container(width: 40, height: 1, color: Colors.grey.shade400),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    FutureBuilder<List<Map<String, String>>>(
                      future: _promotersFuture,
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) return const SizedBox();
                        final promoters = snapshot.data!;
                        return Column(children: [
                          ...promoters.map((p) => PromoterCard(data: p)).toList(),
                          const SizedBox(height: 16),
                          Center(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              ),
                              child: const Text('See All Promoters', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
                            ),
                          ),
                        ]);
                      },
                    ),
                  ]),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryIcon extends StatelessWidget {
  final String label;
  final IconData icon;
  const _CategoryIcon({Key? key, required this.label, required this.icon}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(children: [Icon(icon, color: Colors.green, size: 28), const SizedBox(height: 8), Text(label, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500))]);
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  const _FilterChip({Key? key, required this.label, this.icon}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F6F6),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: Colors.grey),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
