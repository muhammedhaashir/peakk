


import 'package:material_ui/material_ui.dart';

class HotelScreen extends StatefulWidget {
  const HotelScreen({super.key});

  @override
  State<HotelScreen> createState() => _HotelScreenState();
}

class _HotelScreenState extends State<HotelScreen> {
  final Color blue = const Color(0xFF0866F5);
  final searchController = TextEditingController();

  String category = 'All';

  final List<Map<String, dynamic>> hotels = [
    {
      'name': 'Wayanad Resort',
      'location': 'Wayanad, Kerala',
      'room': 'Deluxe Room',
      'type': 'Resorts',
      'price': '4999',
      'rating': '4.8',
      'reviews': '128',
      'image':
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb',
      'available': true,
      'description': 'Luxury stay surrounded by nature.',
    },
    {
      'name': 'Cochin Grand Hotel',
      'location': 'Kochi, Kerala',
      'room': 'Premium Room',
      'type': 'Hotels',
      'price': '5999',
      'rating': '4.6',
      'reviews': '96',
      'image':
          'https://images.unsplash.com/photo-1566073771259-6a8506099945',
      'available': true,
      'description': 'Premium city accommodation.',
    },
    {
      'name': 'Thekkady Hills Stay',
      'location': 'Thekkady, Kerala',
      'room': 'Standard Room',
      'type': 'Homestays',
      'price': '3499',
      'rating': '4.7',
      'reviews': '74',
      'image':
          'https://images.unsplash.com/photo-1445019980597-93fa8acb246c',
      'available': true,
      'description': 'Peaceful hill station accommodation.',
    },
  ];

  List<Map<String, dynamic>> get filteredHotels {
    return hotels.where((h) {
      final matchesCategory =
          category == 'All' || h['type'] == category;

      final query = searchController.text.toLowerCase();

      final matchesSearch =
          h['name'].toString().toLowerCase().contains(query) ||
          h['location'].toString().toLowerCase().contains(query);

      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Widget searchBox() {
    return TextField(
      controller: searchController,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        hintText: 'Search hotels or locations...',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: IconButton(
          icon: const Icon(Icons.tune),
          onPressed: () {},
        ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget categoryChips() {
    final categories = [
      'All',
      'Hotels',
      'Resorts',
      'Homestays',
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.map((c) {
          final selected = category == c;

          return Padding(
            padding: const EdgeInsets.only(right: 9),
            child: ChoiceChip(
              avatar: Icon(
                c == 'Hotels'
                    ? Icons.hotel
                    : c == 'Resorts'
                        ? Icons.pool
                        : c == 'Homestays'
                            ? Icons.home
                            : Icons.grid_view,
                size: 18,
                color: selected ? Colors.white : blue,
              ),
              label: Text(c),
              selected: selected,
              selectedColor: blue,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: selected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600,
              ),
              onSelected: (_) {
                setState(() => category = c);
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget hotelCard(Map<String, dynamic> hotel) {
    final index = hotels.indexOf(hotel);

    return Container(
      margin: const EdgeInsets.only(bottom: 17),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(.07),
            blurRadius: 18,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.network(
                  hotel['image'],
                  height: 155,
                  width: 135,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 155,
                    width: 135,
                    color: Colors.blue.shade50,
                    child: const Icon(Icons.hotel, size: 50),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hotel['name'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '📍 ${hotel['location']}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    const SizedBox(height: 7),
                    Text('🛏 ${hotel['room']}',
                        style: const TextStyle(fontSize: 12)),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        const Icon(Icons.star,
                            color: Colors.orange, size: 17),
                        Text(' ${hotel['rating']}'),
                        Text(' (${hotel['reviews']})',
                            style: const TextStyle(fontSize: 11)),
                      ],
                    ),
                    const SizedBox(height: 9),
                    Text(
                      '₹${hotel['price']} / night',
                      style: TextStyle(
                        color: blue,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: hotel['available']
                      ? Colors.green.shade50
                      : Colors.red.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  hotel['available'] ? '● Available' : '● Unavailable',
                  style: TextStyle(
                    color: hotel['available']
                        ? Colors.green
                        : Colors.red,
                    fontSize: 12,
                  ),
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => openHotelForm(index: index),
                icon: const Icon(Icons.edit, color: Colors.orange),
              ),
              IconButton(
                onPressed: () => deleteHotel(index),
                icon: const Icon(Icons.delete, color: Colors.red),
              ),
              IconButton(
                onPressed: () => toggleAvailability(index),
                icon: Icon(
                  hotel['available']
                      ? Icons.toggle_on
                      : Icons.toggle_off,
                  color: blue,
                  size: 30,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void toggleAvailability(int index) {
    setState(() {
      hotels[index]['available'] = !hotels[index]['available'];
    });
  }

  void deleteHotel(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Hotel'),
        content: const Text('Do you want to remove this hotel?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() => hotels.removeAt(index));
              Navigator.pop(context);
            },
            child: const Text('Delete',
                style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void openHotelForm({int? index}) {
    final old = index == null ? null : hotels[index];

    final name = TextEditingController(text: old?['name'] ?? '');
    final location =
        TextEditingController(text: old?['location'] ?? '');
    final room = TextEditingController(text: old?['room'] ?? '');
    final price = TextEditingController(text: old?['price'] ?? '');
    final image = TextEditingController(text: old?['image'] ?? '');
    final description =
        TextEditingController(text: old?['description'] ?? '');

    String type = old?['type'] ?? 'Hotels';
    bool available = old?['available'] ?? true;

    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
        builder: (context, sheetSetState) => Container(
          height: MediaQuery.of(context).size.height * .88,
          padding: EdgeInsets.fromLTRB(
            22, 24, 22,
            MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          decoration: const BoxDecoration(
            color: Color(0xFFF5F8FF),
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(32),
            ),
          ),
          child: Form(
            key: formKey,
            child: ListView(
              children: [
                Text(
                  index == null ? 'Add New Hotel' : 'Edit Hotel',
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text('Create your perfect accommodation listing'),
                const SizedBox(height: 20),

                if (image.text.startsWith('http'))
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      image.text,
                      height: 170,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const SizedBox.shrink(),
                    ),
                  ),

                const SizedBox(height: 18),

                formField(name, 'Hotel Name', Icons.hotel),
                formField(location, 'Location', Icons.location_on),
                formField(room, 'Room Type', Icons.bed),
                formField(price, 'Price per Night', Icons.currency_rupee,
                    number: true),
                formField(image, 'Image URL', Icons.image),
                formField(description, 'Description', Icons.info,
                    lines: 3),

                const SizedBox(height: 12),

                const Text('Accommodation Category'),
                const SizedBox(height: 8),

                DropdownButtonFormField<String>(
                  value: type,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                  items: ['Hotels', 'Resorts', 'Homestays']
                      .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e),
                          ))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) sheetSetState(() => type = v);
                  },
                ),

                SwitchListTile(
                  title: const Text('Available for booking'),
                  value: available,
                  activeColor: blue,
                  onChanged: (v) =>
                      sheetSetState(() => available = v),
                ),

                const SizedBox(height: 15),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: () {
                    if (!formKey.currentState!.validate()) return;

                    final data = {
                      'name': name.text,
                      'location': location.text,
                      'room': room.text,
                      'price': price.text,
                      'image': image.text,
                      'description': description.text,
                      'type': type,
                      'available': available,
                      'rating': old?['rating'] ?? '4.5',
                      'reviews': old?['reviews'] ?? '0',
                    };

                    setState(() {
                      if (index == null) {
                        hotels.add(data);
                      } else {
                        hotels[index] = data;
                      }
                    });

                    Navigator.pop(context);
                  },
                  child: Text(index == null ? 'Save Hotel' : 'Update Hotel'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget formField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool number = false,
    int lines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        maxLines: lines,
        keyboardType: number
            ? TextInputType.number
            : TextInputType.text,
        validator: (v) =>
            v == null || v.trim().isEmpty ? 'Enter $label' : null,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: blue),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(17),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5FC),
      appBar: AppBar(
        title: const Text('TravelMate'),
        backgroundColor: blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings),
          ),
        ],
      ),

      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0866F5), Color(0xFF54B6FF)],
              ),
              borderRadius: BorderRadius.circular(25),
            ),
            child: const Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Manage Hotels & Accommodation',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Find the perfect stay for every journey',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.apartment,
                    color: Colors.white, size: 45),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: categoryChips(),
          ),

          const SizedBox(height: 14),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: searchBox(),
          ),

          const SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Recommended Stays',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text('${filteredHotels.length} properties'),
              ],
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: filteredHotels.isEmpty
                ? const Center(child: Text('No hotels found'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredHotels.length,
                    itemBuilder: (_, i) => hotelCard(filteredHotels[i]),
                  ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: blue,
        foregroundColor: Colors.white,
        onPressed: () => openHotelForm(),
        icon: const Icon(Icons.add),
        label: const Text('Add Hotel'),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: blue,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
              icon: Icon(Icons.flight), label: 'Explore'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite), label: 'Saved'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
