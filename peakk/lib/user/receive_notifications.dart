

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class ReceiveNotifications extends StatefulWidget {
  const ReceiveNotifications({super.key});

  @override
  State<ReceiveNotifications> createState() =>
      _ReceiveNotificationsState();
}

class _ReceiveNotificationsState extends State<ReceiveNotifications> {
  final Color primaryColor = const Color(0xFF008F83);

  bool notificationsEnabled = true;
  bool bookingUpdates = true;
  bool tripReminders = true;
  bool destinationRecommendations = true;
  bool offersDiscounts = false;
  bool travelTips = true;
  bool priceAlerts = false;

  Widget notificationTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
    Color? iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE8EEEE)),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: (iconColor ?? primaryColor).withOpacity(0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: iconColor ?? primaryColor,
              size: 23,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: notificationsEnabled && value,
            activeColor: primaryColor,
            onChanged: notificationsEnabled ? onChanged : null,
          ),
        ],
      ),
    );
  }

  void saveSettings() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Notification preferences saved!'),
        backgroundColor: primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F8),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F8F8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF007F73),
                    Color(0xFF24B5A4),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.notifications_active_rounded,
                      size: 32,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Stay Updated!',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Never miss your trips, exciting offers, '
                    'and new destinations.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Master notification control
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      Icons.notifications_outlined,
                      color: primaryColor,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'All Notifications',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Enable or disable all notifications',
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: notificationsEnabled,
                    activeColor: primaryColor,
                    onChanged: (value) {
                      setState(() {
                        notificationsEnabled = value;
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Notification Preferences',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              'Choose what notifications you want to receive.',
              style: TextStyle(color: Colors.grey.shade600),
            ),

            const SizedBox(height: 16),

            // Notification settings
            notificationTile(
              icon: Icons.confirmation_num_outlined,
              title: 'Booking Updates',
              subtitle: 'Booking confirmation and ticket updates',
              value: bookingUpdates,
              onChanged: (value) {
                setState(() => bookingUpdates = value);
              },
            ),

            notificationTile(
              icon: Icons.flight_takeoff_rounded,
              title: 'Trip Reminders',
              subtitle: 'Reminders before your travel date',
              value: tripReminders,
              onChanged: (value) {
                setState(() => tripReminders = value);
              },
            ),

            notificationTile(
              icon: Icons.explore_rounded,
              title: 'Destination Recommendations',
              subtitle: 'Discover new places to explore',
              value: destinationRecommendations,
              onChanged: (value) {
                setState(() => destinationRecommendations = value);
              },
            ),

            notificationTile(
              icon: Icons.local_offer_rounded,
              title: 'Offers & Discounts',
              subtitle: 'Exclusive deals and special offers',
              value: offersDiscounts,
              iconColor: Colors.orange,
              onChanged: (value) {
                setState(() => offersDiscounts = value);
              },
            ),

            notificationTile(
              icon: Icons.tips_and_updates_outlined,
              title: 'Travel Tips',
              subtitle: 'Helpful tips for your next journey',
              value: travelTips,
              iconColor: Colors.blue,
              onChanged: (value) {
                setState(() => travelTips = value);
              },
            ),

            notificationTile(
              icon: Icons.price_change_rounded,
              title: 'Price Alerts',
              subtitle: 'Notify me about price changes',
              value: priceAlerts,
              iconColor: Colors.deepPurple,
              onChanged: (value) {
                setState(() => priceAlerts = value);
              },
            ),

            const SizedBox(height: 18),

            // Save button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: saveSettings,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(17),
                  ),
                ),
                child: const Text(
                  'Save Preferences',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Center(
              child: Text(
                'Manage your notification preferences anytime.',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
