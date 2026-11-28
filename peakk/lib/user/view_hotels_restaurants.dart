

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class ViewHotelsRestaurants extends StatefulWidget {
  const ViewHotelsRestaurants({super.key});

  @override
  State<ViewHotelsRestaurants> createState() =>
      _ViewHotelsRestaurantsState();
}

class _ViewHotelsRestaurantsState
    extends State<ViewHotelsRestaurants> {
  final formKey = GlobalKey<FormState>();

  final destinationController = TextEditingController();
  final typeController = TextEditingController();
  final budgetController = TextEditingController();

  final Color primary = const Color(0xFF167D72);
  final Color background = const Color(0xFFF4F8F7);

  List<Map<String, dynamic>> places = [
    {
      'name': 'Mountain View Resort',
      'location': 'Munnar, Kerala',
      'type': 'Hotel',
      'rating': '4.8',
      'price': 2500,
      'image':
          'https://images.unsplash.com/photo-1566073771259-6a8506099945',
    },
    {
      'name': 'The Green Leaf Restaurant',
      'location': 'Wayanad, Kerala',
      'type': 'Restaurant',
      'rating': '4.6',
      'price': 800,
      'image':
          'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4',
    },
    {
      'name': 'Lake View Hotel',
      'location': 'Alleppey, Kerala',
      'type': 'Hotel',
      'rating': '4.7',
      'price': 3200,
      'image':
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb',
    },
    {
      'name': 'Ocean Breeze Cafe',
      'location': 'Goa, India',
      'type': 'Restaurant',
      'rating': '4.5',
      'price': 1200,
      'image':
          'https://images.unsplash.com/photo-1555396273-367ea4eb4db5',
    },
  ];

  List<Map<String, dynamic>> filteredPlaces = [];

  @override
  void initState() {
    super.initState();
    filteredPlaces = places;
  }

  @override
  void dispose() {
    destinationController.dispose();
    typeController.dispose();
    budgetController.dispose();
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
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: Color(0xFF263B3A),
          ),
        ),
        const SizedBox(height: 8),

        TextFormField(
          controller: controller,
          keyboardType: keyboardType,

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
          ),
        ),
      ],
    );
  }

  // Search function

  void searchPlaces() {
    String destination =
        destinationController.text.toLowerCase().trim();

    String type = typeController.text.toLowerCase().trim();

    int? budget = int.tryParse(budgetController.text.trim());

    setState(() {
      filteredPlaces = places.where((place) {
        bool destinationMatch =
            destination.isEmpty ||
            place['location'].toLowerCase().contains(destination) ||
            place['name'].toLowerCase().contains(destination);

        bool typeMatch =
            type.isEmpty ||
            place['type'].toLowerCase().contains(type);

        bool budgetMatch =
            budget == null || place['price'] <= budget;

        return destinationMatch && typeMatch && budgetMatch;
      }).toList();
    });
  }

  // Place card

  Widget placeCard(Map<String, dynamic> place) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image

          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(22),
            ),

            child: Stack(
              children: [
                Image.network(
                  place['image'],
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,

                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 180,
                      color: const Color(0xFFDDF4EF),
                      child: Center(
                        child: Icon(
                          Icons.hotel,
                          size: 60,
                          color: primary,
                        ),
                      ),
                    );
                  },
                ),

                Positioned(
                  top: 12,
                  left: 12,

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),

                    decoration: BoxDecoration(
                      color: primary,
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Text(
                      place['type'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: 12,
                  right: 12,

                  child: Container(
                    padding: const EdgeInsets.all(8),

                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),

                    child: Icon(
                      Icons.favorite_border,
                      color: primary,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Details

          Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  place['name'],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 18,
                      color: Colors.grey.shade600,
                    ),

                    const SizedBox(width: 5),

                    Expanded(
                      child: Text(
                        place['location'],
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      color: Colors.orange,
                      size: 18,
                    ),

                    const SizedBox(width: 5),

                    Text(
                      place['rating'],
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const Spacer(),

                    Text(
                      '₹${place['price']}',
                      style: TextStyle(
                        color: primary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                SizedBox(
                  width: double.infinity,
                  height: 45,

                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Viewing ${place['name']}',
                          ),
                        ),
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    child: const Text(
                      'View Details',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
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
          'Hotels & Restaurants',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header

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
                    Icons.hotel_class,
                    color: Colors.white,
                    size: 42,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'Find Your Perfect Stay',
                    style: TextStyle(
                      fontSize: 26,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Discover hotels and restaurants '
                    'for your next adventure.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            // Search form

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
                  key: formKey,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.search,
                            color: primary,
                            size: 26,
                          ),

                          const SizedBox(width: 10),

                          const Text(
                            'Search Places',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 22),

                      customField(
                        label: 'Destination',
                        hint: 'e.g. Munnar, Goa, Wayanad',
                        icon: Icons.location_on_outlined,
                        controller: destinationController,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Place Type',
                        hint: 'Hotel or Restaurant',
                        icon: Icons.category_outlined,
                        controller: typeController,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Maximum Budget',
                        hint: 'e.g. 3000',
                        icon: Icons.currency_rupee,
                        controller: budgetController,
                        keyboardType: TextInputType.number,
                      ),

                      const SizedBox(height: 24),

                      // Search button

                      SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton(
                          onPressed: searchPlaces,

                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            foregroundColor: Colors.white,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),

                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.search),
                              SizedBox(width: 10),

                              Text(
                                'Search Places',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Reset button

                      SizedBox(
                        width: double.infinity,

                        child: TextButton(
                          onPressed: () {
                            destinationController.clear();
                            typeController.clear();
                            budgetController.clear();

                            setState(() {
                              filteredPlaces = places;
                            });
                          },

                          child: Text(
                            'Clear Filters',
                            style: TextStyle(
                              color: primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Result list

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

                      const Expanded(
                        child: Text(
                          'Explore Places',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      Text(
                        '${filteredPlaces.length} places',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  if (filteredPlaces.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(30),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Column(
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 50,
                            color: primary,
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            'No places found',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            'Try changing your search filters.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),

                  ...filteredPlaces.map(
                    (place) => placeCard(place),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),

      // Bottom navigation

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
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
            icon: Icon(Icons.favorite_border),
            label: 'Favourite',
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