

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class NearbyAttractions extends StatefulWidget {
  const NearbyAttractions({super.key});

  @override
  State<NearbyAttractions> createState() => _NearbyAttractionsState();
}

class _NearbyAttractionsState extends State<NearbyAttractions> {
  final formKey = GlobalKey<FormState>();

  final destinationController = TextEditingController();
  final attractionController = TextEditingController();
  final typeController = TextEditingController();
  final distanceController = TextEditingController();

  final Color primary = const Color(0xFF167D72);
  final Color background = const Color(0xFFF4F8F7);

  // Sample attraction data with images
  final List<Map<String, dynamic>> attractions = [
    {
      'name': 'Banasura Sagar Dam',
      'location': 'Wayanad, Kerala',
      'type': 'Nature',
      'distance': 12.0,
      'rating': '4.8',
      'image':
          'https://images.unsplash.com/photo-1501785888041-af3ef285b470',
      'description':
          'Beautiful mountain views, scenic landscapes and a peaceful atmosphere.',
    },
    {
      'name': 'Chembra Peak',
      'location': 'Wayanad, Kerala',
      'type': 'Trekking',
      'distance': 18.0,
      'rating': '4.7',
      'image':
          'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b',
      'description':
          'A popular trekking destination known for its mountain scenery.',
    },
    {
      'name': 'Kappad Beach',
      'location': 'Kozhikode, Kerala',
      'type': 'Beach',
      'distance': 8.0,
      'rating': '4.6',
      'image':
          'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
      'description':
          'Relax by the sea, enjoy the beach and experience beautiful sunsets.',
    },
    {
      'name': 'Edakkal Caves',
      'location': 'Wayanad, Kerala',
      'type': 'Historical',
      'distance': 25.0,
      'rating': '4.7',
      'image':
          'https://images.unsplash.com/photo-1470770841072-f978cf4d019e',
      'description':
          'Explore ancient caves and historical rock carvings.',
    },
    {
      'name': 'Soochipara Waterfalls',
      'location': 'Wayanad, Kerala',
      'type': 'Waterfall',
      'distance': 22.0,
      'rating': '4.8',
      'image':
          'https://images.unsplash.com/photo-1433086966358-54859d0ed716',
      'description':
          'Enjoy a refreshing waterfall surrounded by greenery.',
    },
    {
      'name': 'Lakkidi View Point',
      'location': 'Wayanad, Kerala',
      'type': 'Viewpoint',
      'distance': 15.0,
      'rating': '4.5',
      'image':
          'https://images.unsplash.com/photo-1519681393784-d120267933ba',
      'description':
          'Enjoy scenic valley views and misty mountain landscapes.',
    },
  ];

  List<Map<String, dynamic>> filteredAttractions = [];

  @override
  void initState() {
    super.initState();
    filteredAttractions = attractions;
  }

  @override
  void dispose() {
    destinationController.dispose();
    attractionController.dispose();
    typeController.dispose();
    distanceController.dispose();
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

  // Search nearby attractions

  void searchAttractions() {
    String destination =
        destinationController.text.toLowerCase().trim();

    String attractionName =
        attractionController.text.toLowerCase().trim();

    String type = typeController.text.toLowerCase().trim();

    double? maxDistance =
        double.tryParse(distanceController.text.trim());

    setState(() {
      filteredAttractions = attractions.where((place) {
        bool destinationMatch =
            destination.isEmpty ||
            place['location'].toLowerCase().contains(destination);

        bool nameMatch =
            attractionName.isEmpty ||
            place['name'].toLowerCase().contains(attractionName);

        bool typeMatch =
            type.isEmpty ||
            place['type'].toLowerCase().contains(type);

        bool distanceMatch =
            maxDistance == null ||
            place['distance'] <= maxDistance;

        return destinationMatch &&
            nameMatch &&
            typeMatch &&
            distanceMatch;
      }).toList();
    });
  }

  // Clear search

  void clearSearch() {
    destinationController.clear();
    attractionController.clear();
    typeController.clear();
    distanceController.clear();

    setState(() {
      filteredAttractions = attractions;
    });
  }

  // Attraction card

  Widget attractionCard(Map<String, dynamic> place) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.grey.shade200,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Attraction image

          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(22),
            ),

            child: Stack(
              children: [
                Image.network(
                  place['image'],
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,

                  loadingBuilder: (context, child, progress) {
                    if (progress == null) {
                      return child;
                    }

                    return Container(
                      height: 200,
                      color: const Color(0xFFDDF4EF),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: primary,
                        ),
                      ),
                    );
                  },

                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 200,
                      color: const Color(0xFFDDF4EF),
                      child: Icon(
                        Icons.landscape,
                        size: 60,
                        color: primary,
                      ),
                    );
                  },
                ),

                // Category badge

                Positioned(
                  top: 14,
                  left: 14,

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 8,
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

                // Favourite icon

                Positioned(
                  top: 14,
                  right: 14,

                  child: InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${place['name']} added to favourites',
                          ),
                        ),
                      );
                    },

                    child: Container(
                      padding: const EdgeInsets.all(10),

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
                ),

                // Distance badge

                Positioned(
                  bottom: 14,
                  right: 14,

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Row(
                      children: [
                        Icon(
                          Icons.near_me,
                          color: primary,
                          size: 15,
                        ),

                        const SizedBox(width: 5),

                        Text(
                          '${place['distance']} km away',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Attraction information

          Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  place['name'],
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: Colors.grey.shade600,
                      size: 18,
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

                    const Icon(
                      Icons.star,
                      color: Colors.orange,
                      size: 18,
                    ),

                    const SizedBox(width: 4),

                    Text(
                      place['rating'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Text(
                  place['description'],
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade700,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 16),

                // View details button

                SizedBox(
                  width: double.infinity,
                  height: 48,

                  child: ElevatedButton(
                    onPressed: () {
                      showAttractionDetails(place);
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary,
                      foregroundColor: Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.explore_outlined),
                        SizedBox(width: 8),

                        Text(
                          'View Details',
                          style: TextStyle(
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
        ],
      ),
    );
  }

  // Attraction details popup

  void showAttractionDetails(Map<String, dynamic> place) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),

      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),

          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),

                  child: Image.network(
                    place['image'],
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,

                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 220,
                        color: const Color(0xFFDDF4EF),
                        child: Icon(
                          Icons.landscape,
                          color: primary,
                          size: 60,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 18),

                Text(
                  place['name'],
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  place['location'],
                  style: TextStyle(
                    color: Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  place['description'],
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 15),

                Row(
                  children: [
                    Icon(Icons.star, color: Colors.orange),
                    const SizedBox(width: 5),
                    Text(place['rating']),
                    const SizedBox(width: 20),
                    Icon(Icons.near_me, color: primary),
                    const SizedBox(width: 5),
                    Text('${place['distance']} km'),
                  ],
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 50,

                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary,
                      foregroundColor: Colors.white,
                    ),

                    child: const Text('Close'),
                  ),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        );
      },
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
          'Nearby Attractions',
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
                    Icons.explore,
                    color: Colors.white,
                    size: 42,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'Explore Nearby Attractions',
                    style: TextStyle(
                      fontSize: 26,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Discover beautiful places, hidden gems '
                    'and exciting adventures near you.',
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
                            'Find Attractions',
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
                        hint: 'e.g. Wayanad, Kozhikode',
                        icon: Icons.location_on_outlined,
                        controller: destinationController,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Attraction Name',
                        hint: 'e.g. Waterfall, Beach',
                        icon: Icons.landscape_outlined,
                        controller: attractionController,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Attraction Type',
                        hint: 'e.g. Nature, Trekking, Beach',
                        icon: Icons.category_outlined,
                        controller: typeController,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Maximum Distance (km)',
                        hint: 'e.g. 20',
                        icon: Icons.near_me_outlined,
                        controller: distanceController,
                        keyboardType: TextInputType.number,
                      ),

                      const SizedBox(height: 24),

                      // Search button

                      SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton(
                          onPressed: searchAttractions,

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
                                'Search Attractions',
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

                      // Clear button

                      SizedBox(
                        width: double.infinity,

                        child: TextButton(
                          onPressed: clearSearch,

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

            // Attractions list

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.place,
                        color: primary,
                        size: 25,
                      ),

                      const SizedBox(width: 10),

                      const Expanded(
                        child: Text(
                          'Popular Attractions',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      Text(
                        '${filteredAttractions.length} places',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  if (filteredAttractions.isEmpty)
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
                            'No attractions found',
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

                  ...filteredAttractions.map(
                    (place) => attractionCard(place),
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
            label: 'Explore',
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