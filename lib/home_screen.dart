import 'package:flutter/material.dart';
import 'widgets/category_card.dart';
import 'widgets/promo_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color deepGreen = Color(0xFF1E5B2A);
  static const Color midGreen = Color(0xFF2F7B3A);
  static const Color lightGrey = Color(0xFFF3F5F6);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Top row: location + Get Plus
              Row(
                children: [
                  Row(
                    children: const [
                      Icon(Icons.location_on_outlined,
                          size: 18, color: Colors.black54),
                      SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Haldwani',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Uttarakhand, India',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.black45,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: deepGreen,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                      elevation: 2,
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.add, size: 16, color: Colors.white),
                        SizedBox(width: 6),
                        Text(
                          'Get Plus',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black12),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // 🔹 Search bar
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 4))
                  ],
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  children: const [
                    Icon(Icons.search, color: Colors.black45),
                    SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search for events',
                          border: InputBorder.none,
                          isCollapsed: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // 🔹 Promo card (10% cashback)
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: lightGrey,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 4))
                  ],
                ),
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 6),
                      decoration: BoxDecoration(
                        color: deepGreen,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Assured',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 12),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '10% cashback',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'On every purchase with Spotly+',
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // 🔹 Two small category boxes side-by-side
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/events');
                      },
                      child: const CategoryCard(
                        title: 'Events',
                        subtitle: 'Browse all events',
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: CategoryCard(
                      title: 'Sports',
                      subtitle: 'Browse all Sports events',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // 🔹 Full-width category
              const CategoryCard(
                title: 'Club Events',
                subtitle: 'Browse all Club events',
              ),

              const SizedBox(height: 168),

              // 🔹 Big bottom promo card
              const PromoCard(
                title: 'Live Everyday !',
                subtitle: 'Created with ❤ in Lucknow, India',
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
