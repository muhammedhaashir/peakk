

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class PersonalizedRecommendations extends StatefulWidget {
  const PersonalizedRecommendations({super.key});

  @override
  State<PersonalizedRecommendations> createState() =>
      _PersonalizedRecommendationsState();
}

class _PersonalizedRecommendationsState
    extends State<PersonalizedRecommendations> {
  final _formKey = GlobalKey<FormState>();

  final styleController = TextEditingController();
  final destinationController = TextEditingController();
  final budgetController = TextEditingController();
  final companionController = TextEditingController();
  final durationController = TextEditingController();
  final activitiesController = TextEditingController();

  final Color primary = const Color(0xFF167D72);
  final Color background = const Color(0xFFF4F8F7);

  bool showRecommendations = false;

  List<Map<String, dynamic>> destinations = [
    {
      'name': 'Munnar',
      'location': 'Kerala, India',
      'rating': '4.8',
      'price': '₹2,500',
      'category': 'Mountain',
      'image':
          'https://images.unsplash.com/photo-1602216056096-3b40cc0e7b4b'
    },
    {
      'name': 'Goa',
      'location': 'Goa, India',
      'rating': '4.7',
      'price': '₹4,000',
      'category': 'Beach',
      'image':
          'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2'
    },
    {
      'name': 'Wayanad',
      'location': 'Kerala, India',
      'rating': '4.9',
      'price': '₹1,800',
      'category': 'Adventure',
      'image':
          'https://images.unsplash.com/photo-1511497584788-876760111969'
    },
    {
      'name': 'Manali',
      'location': 'Himachal Pradesh, India',
      'rating': '4.8',
      'price': '₹5,500',
      'category': 'Mountain',
      'image':
          'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23'
    },
  ];

  List<Map<String, dynamic>> filteredDestinations = [];

  @override
  void initState() {
    super.initState();
    filteredDestinations = destinations;
  }

  @override
  void dispose() {
    styleController.dispose();
    destinationController.dispose();
    budgetController.dispose();
    companionController.dispose();
    durationController.dispose();
    activitiesController.dispose();
    super.dispose();
  }

  // Custom TextFormField

  Widget customField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF263B3A),
          ),
        ),

        const SizedBox(height: 8),

        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter $label';
            }
            return null;
          },
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 14,
            ),

            prefixIcon: Container(
              margin: const EdgeInsets.all(8),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFDDF4EF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: primary,
                size: 20,
              ),
            ),

            filled: true,
            fillColor: Colors.white,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(
                color: Colors.grey.shade200,
              ),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(
                color: Colors.grey.shade200,
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(
                color: primary,
                width: 1.5,
              ),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(
                color: Colors.red,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Recommendation button

  void getRecommendations() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    String style = styleController.text.toLowerCase();
    String destination = destinationController.text.toLowerCase();
    String activities = activitiesController.text.toLowerCase();

    List<Map<String, dynamic>> result = destinations;

    // Filter by travel style / activity

    if (style.contains('beach') || activities.contains('beach')) {
      result = destinations
          .where((item) => item['category'] == 'Beach')
          .toList();
    } else if (style.contains('mountain') ||
        style.contains('hill') ||
        activities.contains('trekking')) {
      result = destinations
          .where((item) => item['category'] == 'Mountain' ||
              item['category'] == 'Adventure')
          .toList();
    } else if (style.contains('adventure') ||
        activities.contains('adventure')) {
      result = destinations
          .where((item) => item['category'] == 'Adventure')
          .toList();
    }

    // Filter by preferred destination if entered

    if (destination.isNotEmpty) {
      List<Map<String, dynamic>> locationResult = destinations
          .where((item) =>
              item['name'].toString().toLowerCase().contains(destination) ||
              item['location'].toString().toLowerCase().contains(destination))
          .toList();

      if (locationResult.isNotEmpty) {
        result = locationResult;
      }
    }

    setState(() {
      filteredDestinations = result.isEmpty ? destinations : result;
      showRecommendations = true;
    });
  }

  // Destination card

  Widget destinationCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              item['image'],
              width: 120,
              height: 120,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 120,
                  height: 120,
                  color: const Color(0xFFDDF4EF),
                  child: Icon(
                    Icons.landscape,
                    color: primary,
                    size: 45,
                  ),
                );
              },
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item['name'],
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    Icon(
                      Icons.favorite_border,
                      color: primary,
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        item['location'],
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      color: Colors.orange,
                      size: 17,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      item['rating'],
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDDF4EF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'From ${item['price']}',
                    style: TextStyle(
                      color: primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: primary,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Personalized Recommendations',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero header

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    primary,
                    const Color(0xFF35A99A),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.travel_explore,
                    color: Colors.white,
                    size: 42,
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    'Receive Personalized\nRecommendations',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'Tell us your preferences and we’ll '
                    'suggest the best destinations for you.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            // Preference form

            Padding(
              padding: const EdgeInsets.all(18),

              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 15,
                    ),
                  ],
                ),

                child: Form(
                  key: _formKey,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: primary,
                            size: 26,
                          ),

                          const SizedBox(width: 10),

                          const Text(
                            'Your Travel Preferences',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      customField(
                        label: 'Travel Style',
                        hint: 'e.g. Adventure, Relaxation',
                        icon: Icons.flight,
                        controller: styleController,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Preferred Destination',
                        hint: 'e.g. Mountains, Beaches',
                        icon: Icons.location_on,
                        controller: destinationController,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Travel Budget',
                        hint: 'e.g. ₹5,000',
                        icon: Icons.currency_rupee,
                        controller: budgetController,
                        keyboardType: TextInputType.number,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Travel Companions',
                        hint: 'e.g. Solo, Friends, Family',
                        icon: Icons.people,
                        controller: companionController,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Preferred Duration',
                        hint: 'e.g. 3 days, 1 week',
                        icon: Icons.calendar_month,
                        controller: durationController,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Favourite Activities',
                        hint: 'e.g. Trekking, Camping',
                        icon: Icons.terrain,
                        controller: activitiesController,
                      ),

                      const SizedBox(height: 25),

                      // Recommend button

                      SizedBox(
                        width: double.infinity,
                        height: 58,

                        child: ElevatedButton(
                          onPressed: getRecommendations,

                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            foregroundColor: Colors.white,
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),

                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.auto_awesome),
                              SizedBox(width: 10),

                              Text(
                                'Get Recommendations',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Recommendations section

            if (showRecommendations)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.explore,
                          color: primary,
                          size: 25,
                        ),

                        const SizedBox(width: 10),

                        const Text(
                          'Recommended Destinations',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    ...filteredDestinations.map(
                      (item) => destinationCard(item),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 25),
          ],
        ),
      ),

      // Bottom navigation

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        selectedItemColor: primary,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: 'Recommend',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.luggage_outlined),
            label: 'Trips',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}