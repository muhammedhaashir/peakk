

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class SaveFavouriteDestinations extends StatefulWidget {
  const SaveFavouriteDestinations({super.key});

  @override
  State<SaveFavouriteDestinations> createState() =>
      _SaveFavouriteDestinationsState();
}

class _SaveFavouriteDestinationsState
    extends State<SaveFavouriteDestinations> {
  final formKey = GlobalKey<FormState>();

  final destinationController = TextEditingController();
  final categoryController = TextEditingController();
  final budgetController = TextEditingController();

  final Color primary = const Color(0xFF167D72);
  final Color background = const Color(0xFFF4F8F7);

  bool showFavouritesOnly = false;

  final List<Map<String, dynamic>> destinations = [
    {
      'name': 'Munnar',
      'location': 'Kerala, India',
      'category': 'Mountain',
      'rating': '4.9',
      'price': 2500,
      'image':
          'https://images.unsplash.com/photo-1602216056096-3b40cc0e7b4b',
      'description':
          'Explore beautiful tea plantations and misty mountain landscapes.',
      'isFavourite': false,
    },
    {
      'name': 'Goa',
      'location': 'Goa, India',
      'category': 'Beach',
      'rating': '4.8',
      'price': 4000,
      'image':
          'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2',
      'description':
          'Relax on beaches, enjoy sunsets and explore coastal attractions.',
      'isFavourite': false,
    },
    {
      'name': 'Wayanad',
      'location': 'Kerala, India',
      'category': 'Adventure',
      'rating': '4.9',
      'price': 1800,
      'image':
          'https://images.unsplash.com/photo-1511497584788-876760111969',
      'description':
          'Discover waterfalls, forests, trekking trails and nature.',
      'isFavourite': false,
    },
    {
      'name': 'Manali',
      'location': 'Himachal Pradesh, India',
      'category': 'Mountain',
      'rating': '4.8',
      'price': 5500,
      'image':
          'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23',
      'description':
          'Experience mountain adventures and breathtaking valley views.',
      'isFavourite': false,
    },
    {
      'name': 'Alleppey',
      'location': 'Kerala, India',
      'category': 'Nature',
      'rating': '4.7',
      'price': 3000,
      'image':
          'https://images.unsplash.com/photo-1600050394101-16a6e5f1a5f0',
      'description':
          'Enjoy backwaters, houseboats and peaceful nature experiences.',
      'isFavourite': false,
    },
    {
      'name': 'Ooty',
      'location': 'Tamil Nadu, India',
      'category': 'Mountain',
      'rating': '4.6',
      'price': 3500,
      'image':
          'https://images.unsplash.com/photo-1544735716-392fe2489ffa',
      'description':
          'Visit hill stations, gardens and beautiful scenic viewpoints.',
      'isFavourite': false,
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
    destinationController.dispose();
    categoryController.dispose();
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

  // Search destinations

  void searchDestinations() {
    String destination =
        destinationController.text.toLowerCase().trim();

    String category =
        categoryController.text.toLowerCase().trim();

    double? budget =
        double.tryParse(budgetController.text.trim());

    setState(() {
      filteredDestinations = destinations.where((place) {
        bool nameMatch =
            destination.isEmpty ||
            place['name'].toLowerCase().contains(destination) ||
            place['location'].toLowerCase().contains(destination);

        bool categoryMatch =
            category.isEmpty ||
            place['category'].toLowerCase().contains(category);

        bool budgetMatch =
            budget == null || place['price'] <= budget;

        bool favouriteMatch =
            !showFavouritesOnly || place['isFavourite'] == true;

        return nameMatch &&
            categoryMatch &&
            budgetMatch &&
            favouriteMatch;
      }).toList();
    });
  }

  // Clear filters

  void clearFilters() {
    destinationController.clear();
    categoryController.clear();
    budgetController.clear();

    setState(() {
      filteredDestinations = destinations.where((place) {
        return !showFavouritesOnly || place['isFavourite'] == true;
      }).toList();
    });
  }

  // Toggle favourite

  void toggleFavourite(Map<String, dynamic> place) {
    setState(() {
      place['isFavourite'] = !place['isFavourite'];

      filteredDestinations = destinations.where((item) {
        bool destinationMatch =
            destinationController.text.isEmpty ||
            item['name'].toLowerCase().contains(
              destinationController.text.toLowerCase(),
            ) ||
            item['location'].toLowerCase().contains(
              destinationController.text.toLowerCase(),
            );

        bool categoryMatch =
            categoryController.text.isEmpty ||
            item['category'].toLowerCase().contains(
              categoryController.text.toLowerCase(),
            );

        double? budget =
            double.tryParse(budgetController.text);

        bool budgetMatch =
            budget == null || item['price'] <= budget;

        bool favouriteMatch =
            !showFavouritesOnly || item['isFavourite'] == true;

        return destinationMatch &&
            categoryMatch &&
            budgetMatch &&
            favouriteMatch;
      }).toList();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          place['isFavourite']
              ? '${place['name']} saved to favourites ❤️'
              : '${place['name']} removed from favourites',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  // Destination details

  void showDestinationDetails(Map<String, dynamic> place) {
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
                    width: double.infinity,
                    height: 230,
                    fit: BoxFit.cover,

                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 230,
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

                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: primary,
                    ),
                    const SizedBox(width: 5),
                    Text(place['location']),
                  ],
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      color: Colors.orange,
                    ),
                    const SizedBox(width: 5),
                    Text(place['rating']),
                    const SizedBox(width: 20),
                    Icon(
                      Icons.category_outlined,
                      color: primary,
                    ),
                    const SizedBox(width: 5),
                    Text(place['category']),
                  ],
                ),

                const SizedBox(height: 15),

                Text(
                  place['description'],
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  'Estimated Budget: ₹${place['price']}',
                  style: TextStyle(
                    color: primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 50,

                  child: ElevatedButton.icon(
                    onPressed: () {
                      toggleFavourite(place);
                    },

                    icon: Icon(
                      place['isFavourite']
                          ? Icons.favorite
                          : Icons.favorite_border,
                    ),

                    label: Text(
                      place['isFavourite']
                          ? 'Remove Favourite'
                          : 'Save Favourite',
                    ),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary,
                      foregroundColor: Colors.white,
                    ),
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

  // Destination card

  Widget destinationCard(Map<String, dynamic> place) {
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
          // Destination image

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
                    if (progress == null) return child;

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
                      height: 200,
                      color: const Color(0xFFDDF4EF),
                      child: Icon(
                        Icons.landscape,
                        color: primary,
                        size: 60,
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
                      horizontal: 12,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color: primary,
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Text(
                      place['category'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),

                // Favourite button

                Positioned(
                  top: 14,
                  right: 14,

                  child: InkWell(
                    onTap: () {
                      toggleFavourite(place);
                    },

                    child: Container(
                      padding: const EdgeInsets.all(11),

                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),

                      child: Icon(
                        place['isFavourite']
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: place['isFavourite']
                            ? Colors.red
                            : primary,
                        size: 22,
                      ),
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
                    fontSize: 19,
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
                    color: Colors.grey.shade700,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 14),

                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xFFDDF4EF),
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Text(
                        'From ₹${place['price']}',
                        style: TextStyle(
                          color: primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const Spacer(),

                    TextButton(
                      onPressed: () {
                        showDestinationDetails(place);
                      },

                      child: Text(
                        'View Details',
                        style: TextStyle(
                          color: primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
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
    int favouriteCount = destinations.where((place) {
      return place['isFavourite'] == true;
    }).length;

    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: primary,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),

        title: const Text(
          'Favourite Destinations',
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
                    Icons.favorite,
                    color: Colors.white,
                    size: 42,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'Save Your Dream Destinations',
                    style: TextStyle(
                      fontSize: 26,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Keep your favourite places together '
                    'and plan your next adventure.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Favourite count

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 12,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.favorite,
                          color: Colors.white,
                        ),

                        const SizedBox(width: 10),

                        Text(
                          '$favouriteCount Favourite Destinations',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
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
                            'Find Destinations',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 22),

                      customField(
                        label: 'Destination Name',
                        hint: 'e.g. Munnar, Goa',
                        icon: Icons.location_on_outlined,
                        controller: destinationController,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Category',
                        hint: 'e.g. Beach, Mountain, Nature',
                        icon: Icons.category_outlined,
                        controller: categoryController,
                      ),

                      const SizedBox(height: 18),

                      customField(
                        label: 'Maximum Budget',
                        hint: 'e.g. 5000',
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
                          onPressed: searchDestinations,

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
                                'Search Destinations',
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

                      TextButton(
                        onPressed: clearFilters,

                        child: Text(
                          'Clear Filters',
                          style: TextStyle(
                            color: primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // All and favourite toggle

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),

              child: Container(
                padding: const EdgeInsets.all(5),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),

                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            showFavouritesOnly = false;
                            searchDestinations();
                          });
                        },

                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 13,
                          ),

                          decoration: BoxDecoration(
                            color: !showFavouritesOnly
                                ? primary
                                : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: Text(
                            'All Destinations',
                            textAlign: TextAlign.center,

                            style: TextStyle(
                              color: !showFavouritesOnly
                                  ? Colors.white
                                  : Colors.grey.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            showFavouritesOnly = true;
                            searchDestinations();
                          });
                        },

                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 13,
                          ),

                          decoration: BoxDecoration(
                            color: showFavouritesOnly
                                ? primary
                                : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: Text(
                            'My Favourites ❤️',
                            textAlign: TextAlign.center,

                            style: TextStyle(
                              color: showFavouritesOnly
                                  ? Colors.white
                                  : Colors.grey.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Destinations list

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        showFavouritesOnly
                            ? Icons.favorite
                            : Icons.explore,
                        color: primary,
                        size: 25,
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Text(
                          showFavouritesOnly
                              ? 'My Favourite Places'
                              : 'Popular Destinations',
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      Text(
                        '${filteredDestinations.length} places',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  if (filteredDestinations.isEmpty)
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
                            Icons.favorite_border,
                            size: 50,
                            color: primary,
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            'No Favourite Destinations',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            'Tap the heart icon on a destination '
                            'to save it here.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),

                  ...filteredDestinations.map(
                    (place) => destinationCard(place),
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
            label: 'Explore',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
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