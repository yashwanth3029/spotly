import 'dart:ui';
import 'package:flutter/material.dart';
import 'widgets/category_tabs.dart';
import 'booking_screen.dart';
import 'services/event_api_service.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  static const Color deepGreen = Color(0xFF1E5B2A);
  static const Color pinkTop = Color(0xFFFFE1E8);
  static const Color pinkBottom = Color(0xFFFFF0F4);

  List<Event> allEvents = [];
  bool isLoading = true;
  String selectedCategory = 'All Events';

  // tracks selected filter chip index
  int _selectedFilterIndex = 0;

  final List<Map<String, String>> _artists = [
    {'name': 'Karan Aujla', 'image': 'https://imgs.search.brave.com/DAWi-9l0kbw8ybgTFVRGWOKKXtj0DjprvKrEFnfK-B8/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9pLnBp/bmltZy5jb20vb3Jp/Z2luYWxzLzYwLzQz/L2NkLzYwNDNjZDMy/ZDRiNmQxNWNlNzFh/NDNkZDJhOWZiMjVj/LmpwZw'},
    {'name': 'Seedhe Maut', 'image': 'https://imgs.search.brave.com/sIG7WjtkgUij_a1BNrPiJ_Qedu3bKlBUKPWJH52VNc0/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9wZWFy/bGVudGVydGFpbm1l/bnQuaW4vd3AtY29u/dGVudC91cGxvYWRz/L2NsYXNzaWZpZWQt/bGlzdGluZy8yMDI0/LzA4L1NlZWRoZV9N/YXV0NS01ODB4NTYw/LmpwZw'},
    {'name': 'Arijit Singh', 'image': 'https://imgs.search.brave.com/XtOdQ8wX97ghjEQQyQTwhSkWf73t_dlYhB2LSLeEW-Y/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9jLnNh/YXZuY2RuLmNvbS9h/cnRpc3RzL0FyaWpp/dF9TaW5naF8wMDRf/MjAyNDExMTgwNjM3/MTdfNTAweDUwMC5q/cGc'},
    {'name': 'Diljit Dosanjh', 'image': 'https://imgs.search.brave.com/x1ME318DenmV4OnzI5ipfQkL1tqzmK4rqEgZTjHTano/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly93MC5w/ZWFrcHguY29tL3dh/bGxwYXBlci8zODcv/NzYwL0hELXdhbGxw/YXBlci1kaWxqaXQt/ZG9zYW5qaC1pbi1j/b29sLWxvb2suanBn'},
    {'name': 'Arpit Bala', 'image': 'https://imgs.search.brave.com/GRXC1Lz37jOyHctnwsB7w5FKyXngyS0mBFwCXlhbGYg/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9pLnl0/aW1nLmNvbS92aS9z/SU5ZMGFNNDZ4by9o/cWRlZmF1bHQuanBn'},
  ];

  final List<Map<String, String>> _offers = [
    {'title': '10% Cashback', 'subtitle': 'On HDFC Debit & Credit Cards'},
    {'title': 'Flat ₹50 Off', 'subtitle': 'New users on first booking above ₹500'},
    {'title': 'Buy 1 Get 1', 'subtitle': 'Selected concerts this week'},
  ];

  final List<Map<String, String>> _promoters = [
    {
      'name': 'Drix Entertainment',
      'desc': 'Events and concerts across North India. Music · Comedy · Live shows'
    },
    {
      'name': 'Pulse Events',
      'desc': 'Live music, club nights & curated festivals'
    },
    {
      'name': 'StageCraft',
      'desc': 'Theatre, open mics and community gigs'
    },
  ];

  late final PageController _trendingController;
  late final PageController _offersController;
  late final PageController _promotersController;
  double _currentTrendingPage = 0.0;
  double _currentOffersPage = 0.0;
  double _currentPromotersPage = 0.0;

  @override
  void initState() {
    super.initState();
    _trendingController = PageController(viewportFraction: 0.78);
    _offersController = PageController(viewportFraction: 0.86);
    _promotersController = PageController(viewportFraction: 0.86);

    _trendingController.addListener(() {
      setState(() {
        _currentTrendingPage = _trendingController.page ?? _currentTrendingPage;
      });
    });
    _offersController.addListener(() {
      setState(() {
        _currentOffersPage = _offersController.page ?? _currentOffersPage;
      });
    });
    _promotersController.addListener(() {
      setState(() {
        _currentPromotersPage =
            _promotersController.page ?? _currentPromotersPage;
      });
    });

    loadEvents();
  }

  @override
  void dispose() {
    _trendingController.dispose();
    _offersController.dispose();
    _promotersController.dispose();
    super.dispose();
  }

  Future<void> loadEvents() async {
    try {
      final events = await EventApiService.fetchEvents();
      setState(() {
        allEvents = events;
        isLoading = false;
      });
    } catch (_) {
      setState(() => isLoading = false);
    }
  }

  void filterByCategory(String category) {
    setState(() => selectedCategory = category);
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    final filteredEvents = selectedCategory == 'All Events'
        ? allEvents
        : allEvents
            .where((e) =>
                e.category.toLowerCase() == selectedCategory.toLowerCase())
            .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [pinkTop, Color.fromARGB(255, 180, 119, 135)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(24),
                          bottomRight: Radius.circular(24),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                  Row(
  children: [
    const Icon(Icons.location_on_outlined, size: 18, color: Colors.black54),
    const SizedBox(width: 8),
    const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Haldwani',
            style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black)),
        SizedBox(height: 2),
        Text('Uttarakhand, India',
            style: TextStyle(fontSize: 11, color: Colors.black54)),
      ],
    ),
    const Spacer(),
    // Replaced single Get Plus button with Get Plus + circular action
    Row(
      children: [
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: deepGreen,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: const Row(
            children: [
              Icon(Icons.flash_on, size: 16, color: Colors.white),
              SizedBox(width: 6),
              Text('Get Plus',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        const SizedBox(width: 10),
        // Circular button beside Get Plus
                GestureDetector(
                  onTap: () {
                    // TODO: add action (open profile / notifications / popup)
                  },
                  child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color.fromARGB(225, 248, 243, 243)),
                            ),
                          ),
                ),
      ],
    ),
  ],
),
                          const SizedBox(height: 20),
                          const Text(
                            'CENTRAL SQUARE',
                            style: TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 12),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'YOUR NEW\nADDRESS FOR\nGROWTH',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Color.fromARGB(221, 2, 51, 23),
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: CategoryTabs(onCategorySelected: filterByCategory),
                    ),

                    const SizedBox(height: 16),

                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                      child: Row(
                        children: const [
                          Expanded(
                            child: Divider(
                              thickness: 1.5,
                              color: deepGreen,
                              endIndent: 8,
                            ),
                          ),
                          Text(
                            'Trending this week',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              color: Color.fromARGB(221, 2, 51, 23),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              thickness: 1.5,
                              color: deepGreen,
                              indent: 8,
                            ),
                          ),
                        ],
                      ),
                    ),

                    _buildTrendingSection(screenHeight),

                    const SizedBox(height: 12),

                    _buildArtistsSection(),

                    const SizedBox(height: 16),

                    _buildAllEvents(filteredEvents),

                    const SizedBox(height: 24),

                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                      child: Row(
                        children: const [
                          Expanded(
                            child: Divider(
                              thickness: 1.5,
                              color: deepGreen,
                              endIndent: 8,
                            ),
                          ),
                          Text(
                            'Offers',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              color: Color.fromARGB(221, 2, 51, 23),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              thickness: 1.5,
                              color: deepGreen,
                              indent: 8,
                            ),
                          ),
                        ],
                      ),
                    ),

                    _buildOffersSection(),

                    const SizedBox(height: 20),

                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                      child: Row(
                        children: const [
                          Expanded(
                            child: Divider(
                              thickness: 1.5,
                              color: deepGreen,
                              endIndent: 8,
                            ),
                          ),
                          Text(
                            'Promotors on Spotly',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              color: Color.fromARGB(221, 2, 51, 23),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              thickness: 1.5,
                              color: deepGreen,
                              indent: 8,
                            ),
                          ),
                        ],
                      ),
                    ),

                    _buildPromotersSection(),

                    const SizedBox(height: 12),

                    Center(
                      child: OutlinedButton.icon(
                        onPressed: () {}, // static / no-op per request
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.black26),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 10),
                        ),
                        icon: const Icon(Icons.arrow_forward,
                            color: Colors.black54, size: 18),
                        label: const Text(
                          'See All Promoters',
                          style: TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildTrendingSection(double screenHeight) {
    final categories = ['Music', 'Standup', 'Poetry', 'Sports'];
    if (allEvents.isEmpty) {
      return SizedBox(
        height: screenHeight * 0.45,
        child: const Center(child: Text('No events available')),
      );
    }

    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth = screenWidth * 0.78;
    final itemHeight = screenHeight * 0.45;

    return SizedBox(
      height: itemHeight,
      child: PageView.builder(
        controller: _trendingController,
        itemCount: categories.length,
        padEnds: false,
        itemBuilder: (context, index) {
          final cat = categories[index];
          final event = allEvents.firstWhere(
            (e) => e.category == cat,
            orElse: () => allEvents.first,
          );

          final distance = (_currentTrendingPage - index).abs();
          final blurSigma = (distance * 6).clamp(0.0, 6.0);
          final scale = (1.0 - (distance.clamp(0.0, 1.0) * 0.08));

          final card = GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookingScreen(
                    title: event.title,
                    location: event.location,
                    price: event.price,
                    imageUrl: event.image,
                  ),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              width: itemWidth,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                      color: Colors.black12, blurRadius: 8, offset: Offset(0, 6))
                ],
              ),
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(event.image),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(event.title,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700, fontSize: 15)),
                  const SizedBox(height: 6),
                  Text(event.location,
                      style:
                          const TextStyle(fontSize: 13, color: Colors.black54)),
                  const SizedBox(height: 6),
                  Text('₹ ${event.price.toStringAsFixed(0)} Onwards',
                      style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: deepGreen,
                          fontSize: 14)),
                ],
              ),
            ),
          );

          return Transform.scale(
            scale: scale,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(
                    sigmaX: blurSigma.toDouble(), sigmaY: blurSigma.toDouble()),
                child: card,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildArtistsSection() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
          child: Row(
            children: const [
              Expanded(
                child: Divider(
                  thickness: 1.5,
                  color: Color(0xFF1E5B2A),
                  endIndent: 8,
                ),
              ),
              Text(
                'Artists on Spotly',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: Color.fromARGB(221, 2, 51, 23),
                ),
              ),
              Expanded(
                child: Divider(
                  thickness: 1.5,
                  color: Color(0xFF1E5B2A),
                  indent: 8,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 120,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            scrollDirection: Axis.horizontal,
            itemCount: _artists.length,
            separatorBuilder: (_, __) => const SizedBox(width: 18),
            itemBuilder: (context, index) {
              final artist = _artists[index];
              final imageUrl = artist['image'] ?? '';
              final name = artist['name'] ?? '';

              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: 78,
                        width: 78,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: const [
                            BoxShadow(
                                color: Colors.black12,
                                blurRadius: 6,
                                offset: Offset(0, 4))
                          ],
                          image: imageUrl.isNotEmpty
                              ? DecorationImage(
                                  image: NetworkImage(imageUrl), fit: BoxFit.cover)
                              : null,
                        ),
                        child: imageUrl.isEmpty
                            ? Center(
                                child: Container(
                                  height: 36,
                                  width: 36,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              )
                            : null,
                      ),
                      Positioned(
                        right: -6,
                        top: -6,
                        child: Container(
                          height: 24,
                          width: 24,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              )
                            ],
                          ),
                          child: const Icon(
                            Icons.favorite,
                            size: 14,
                            color: Color(0xFF1E5B2A),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: 88,
                    child: Text(
                      name,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAllEvents(List<Event> events) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          child: Row(
            children: [
              const Expanded(
                child: Divider(
                  thickness: 1.5,
                  color: Color(0xFF1E5B2A),
                  endIndent: 8,
                ),
              ),
              const Text(
                'All Events',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: Color.fromARGB(221, 2, 51, 23),
                ),
              ),
              const Expanded(
                child: Divider(
                  thickness: 1.5,
                  color: Color(0xFF1E5B2A),
                  indent: 8,
                ),
              ),
            ],
          ),
        ),

        // NEW: horizontal filter chips below "All Events" header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                const SizedBox(width: 2),
                for (int i = 0; i < _filtersList.length; i++) ...[
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(_filtersList[i],
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: _selectedFilterIndex == i
                                ? Colors.white
                                : Colors.black87,
                          )),
                      selected: _selectedFilterIndex == i,
                      onSelected: (selected) {
                        setState(() {
                          _selectedFilterIndex = selected ? i : -1;
                        });
                      },
                      selectedColor: deepGreen,
                      backgroundColor: Colors.grey.shade200,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                  )
                ]
              ],
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            children: events
                .map((e) => GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BookingScreen(
                              title: e.title,
                              location: e.location,
                              price: e.price,
                              imageUrl: e.image,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: const [
                            BoxShadow(
                                color: Colors.black12,
                                blurRadius: 6,
                                offset: Offset(0, 4))
                          ],
                        ),
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          children: [
                            Container(
                              height: 90,
                              width: 100,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                image: DecorationImage(
                                  image: NetworkImage(e.image),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(e.date,
                                      style: const TextStyle(
                                          color: Colors.black54, fontSize: 12)),
                                  const SizedBox(height: 4),
                                  Text(e.title,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 15)),
                                  const SizedBox(height: 4),
                                  Text(e.location,
                                      style: const TextStyle(
                                          color: Colors.black54, fontSize: 13)),
                                  const SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('₹ ${e.price.toStringAsFixed(0)}',
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w600)),
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => BookingScreen(
                                                title: e.title,
                                                location: e.location,
                                                price: e.price,
                                                imageUrl: e.image,
                                              ),
                                            ),
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: deepGreen,
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                        ),
                                        child: const Text('Book Now',
                                            style: TextStyle(color: Colors.white)),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }

  // filters list used by _buildAllEvents
  List<String> get _filtersList => [
        'Filters',
        'Today',
        'Tomorrow',
        '10 km Far Away',
        'Music',
      ];

  Widget _buildOffersSection() {
    if (_offers.isEmpty) return const SizedBox.shrink();
    final itemHeight = 120.0;
    return SizedBox(
      height: itemHeight,
      child: PageView.builder(
        controller: _offersController,
        itemCount: _offers.length,
        padEnds: false,
        itemBuilder: (context, index) {
          final offer = _offers[index];
          final distance = (_currentOffersPage - index).abs();
          final blurSigma = (distance * 6).clamp(0.0, 6.0);
          final scale = (1.0 - (distance.clamp(0.0, 1.0) * 0.04));

          final card = Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFE8FFF0), Color(0xFFFFFFFF)],
              ),
              boxShadow: const [
                BoxShadow(
                    color: Colors.black12, blurRadius: 6, offset: Offset(0, 4))
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(offer['title'] ?? '',
                    style: const TextStyle(
                        fontWeight: FontWeight.w800, fontSize: 16)),
                const SizedBox(height: 6),
                Text(offer['subtitle'] ?? '',
                    style: const TextStyle(fontSize: 13, color: Colors.black54)),
              ],
            ),
          );

          return Transform.scale(
            scale: scale,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(
                    sigmaX: blurSigma.toDouble(), sigmaY: blurSigma.toDouble()),
                child: card,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPromotersSection() {
    if (_promoters.isEmpty) return const SizedBox.shrink();

    final height = 195.0; // increased height
    return SizedBox(
      height: height,
      child: PageView.builder(
        controller: _promotersController,
        itemCount: _promoters.length,
        padEnds: false,
        itemBuilder: (context, index) {
          final promo = _promoters[index];
          final distance = (_currentPromotersPage - index).abs();
          final blurSigma = (distance * 6).clamp(0.0, 6.0);
          final scale = (1.0 - (distance.clamp(0.0, 1.0) * 0.04));

          final card = Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: const [
                BoxShadow(
                    color: Colors.black12, blurRadius: 6, offset: Offset(0, 4))
              ],
            ),
            child: Row(
              children: [
                Container(
                  height: height - 52,
                  width: 120,
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(10),
                    image: promo['image']?.isNotEmpty == true
                        ? DecorationImage(
                            image: NetworkImage(promo['image']!), fit: BoxFit.cover)
                        : null,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(promo['name'] ?? '',
                          style: const TextStyle(
                              fontWeight: FontWeight.w800, fontSize: 16)),
                      const SizedBox(height: 10),
                      Text(promo['desc'] ?? '',
                          style: const TextStyle(
                              fontSize: 14, color: Colors.black54, height: 1.3)),
                    ],
                  ),
                ),
                const SizedBox(width: 8), // small spacer, explore button removed
              ],
            ),
          );

          return Transform.scale(
            scale: scale,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(
                    sigmaX: blurSigma.toDouble(), sigmaY: blurSigma.toDouble()),
                child: card,
              ),
            ),
          );
        },
      ),
    );
  }
}