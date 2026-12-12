

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class ManageOffersScreen extends StatefulWidget {
  const ManageOffersScreen({super.key});

  @override
  State<ManageOffersScreen> createState() =>
      _ManageOffersScreenState();
}

class _ManageOffersScreenState extends State<ManageOffersScreen> {
  final Color primary = const Color(0xff0D8B78);

  final List<Map<String, dynamic>> offers = [
    {
      'title': 'Summer Escape',
      'code': 'SUMMER25',
      'discount': 25,
      'min': 2000,
      'valid': '31 Dec 2026',
      'active': true,
      'category': 'Holiday Packages',
    },
    {
      'title': 'Hotel Special',
      'code': 'HOTEL15',
      'discount': 15,
      'min': 1500,
      'valid': '25 Dec 2026',
      'active': true,
      'category': 'Hotels',
    },
    {
      'title': 'Weekend Getaway',
      'code': 'WEEKEND10',
      'discount': 10,
      'min': 1000,
      'valid': '10 Nov 2026',
      'active': false,
      'category': 'Packages',
    },
  ];

  void showOfferDialog({int? index}) {
    final editing = index != null;
    final offer = editing ? offers[index] : null;

    final title = TextEditingController(
        text: offer?['title'] ?? '');
    final code = TextEditingController(
        text: offer?['code'] ?? '');
    final discount = TextEditingController(
        text: offer?['discount']?.toString() ?? '');
    final minimum = TextEditingController(
        text: offer?['min']?.toString() ?? '');
    final validity = TextEditingController(
        text: offer?['valid'] ?? '');
    final category = TextEditingController(
        text: offer?['category'] ?? '');

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: Text(editing ? 'Edit Offer' : 'Create Offer'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                offerField(title, 'Offer Title', Icons.local_offer),
                offerField(code, 'Promo Code', Icons.discount),
                offerField(discount, 'Discount %', Icons.percent,
                    numeric: true),
                offerField(minimum, 'Minimum Booking Amount',
                    Icons.currency_rupee, numeric: true),
                offerField(validity, 'Valid Until', Icons.calendar_month),
                offerField(category, 'Category', Icons.category),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                if (title.text.trim().isEmpty ||
                    code.text.trim().isEmpty ||
                    discount.text.isEmpty ||
                    minimum.text.isEmpty) {
                  return;
                }

                final value = int.tryParse(discount.text);
                final min = int.tryParse(minimum.text);

                if (value == null || value < 1 || value > 100 ||
                    min == null || min < 0) {
                  return;
                }

                final newOffer = {
                  'title': title.text,
                  'code': code.text.toUpperCase(),
                  'discount': value,
                  'min': min,
                  'valid': validity.text,
                  'active': offer?['active'] ?? true,
                  'category': category.text,
                };

                setState(() {
                  if (editing) {
                    offers[index] = newOffer;
                  } else {
                    offers.insert(0, newOffer);
                  }
                });

                Navigator.pop(dialogContext);
              },
              child: Text(editing ? 'Save Changes' : 'Create Offer'),
            ),
          ],
        );
      },
    );
  }

  Widget offerField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool numeric = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: numeric
            ? TextInputType.number
            : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: primary),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final active = offers.where((o) => o['active']).length;

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          'Offers & Discounts',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        onPressed: () => showOfferDialog(),
        icon: const Icon(Icons.add),
        label: const Text('Create Offer'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xff087F70), Color(0xff31B69C)],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Promotions Dashboard',
                            style: TextStyle(
                                color: Colors.white70, fontSize: 14)),
                        SizedBox(height: 8),
                        Text('Grow your bookings!',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 23,
                                fontWeight: FontWeight.bold)),
                        SizedBox(height: 8),
                        Text('Manage your travel deals',
                            style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  const Icon(Icons.campaign,
                      size: 65, color: Colors.white),
                ],
              ),
            ),
            const SizedBox(height: 22),

            Row(
              children: [
                Expanded(
                  child: summaryCard(
                    'Total Offers',
                    '${offers.length}',
                    Icons.local_offer,
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: summaryCard(
                    'Active Offers',
                    '$active',
                    Icons.check_circle,
                    primary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              'All Promotions',
              style: TextStyle(
                  fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),

            ...offers.asMap().entries.map((entry) {
              final i = entry.key;
              final offer = entry.value;

              return offerCard(offer, i);
            }),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget summaryCard(
      String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 12),
          Text(value,
              style: const TextStyle(
                  fontSize: 27, fontWeight: FontWeight.bold)),
          Text(title, style: TextStyle(color: Colors.grey.shade600)),
        ],
      ),
    );
  }

  Widget offerCard(Map<String, dynamic> offer, int index) {
    final isActive = offer['active'] as bool;

    return Container(
      margin: const EdgeInsets.only(bottom: 17),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 65,
                width: 65,
                decoration: BoxDecoration(
                  color: const Color(0xfffff1dc),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    '${offer['discount']}%',
                    style: const TextStyle(
                      color: Colors.deepOrange,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(offer['title'],
                        style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    Text(offer['category'],
                        style: TextStyle(color: Colors.grey.shade600)),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'edit') {
                    showOfferDialog(index: index);
                  } else if (value == 'delete') {
                    setState(() => offers.removeAt(index));
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'edit', child: Text('Edit Offer')),
                  PopupMenuItem(value: 'delete', child: Text('Delete Offer')),
                ],
              ),
            ],
          ),

          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xffF1F5F8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.confirmation_number_outlined,
                    color: Colors.teal),
                const SizedBox(width: 10),
                Text(
                  offer['code'],
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              const Icon(Icons.shopping_bag_outlined,
                  size: 18, color: Colors.grey),
              const SizedBox(width: 6),
              Expanded(
                child: Text('Min. booking ₹${offer['min']}'),
              ),
              const Icon(Icons.calendar_today,
                  size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Flexible(child: Text('${offer['valid']}')),
            ],
          ),

          const Divider(height: 25),

          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: isActive
                      ? Colors.green.withOpacity(0.1)
                      : Colors.grey.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isActive ? 'Active' : 'Inactive',
                  style: TextStyle(
                    color: isActive ? Colors.green : Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              const Text('Enable'),
              Switch(
                activeColor: primary,
                value: isActive,
                onChanged: (value) {
                  setState(() => offer['active'] = value);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
