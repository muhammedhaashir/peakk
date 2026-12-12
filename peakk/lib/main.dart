import 'package:material_ui/material_ui.dart';
import 'package:peakk/home.dart';
import 'package:peakk/login.dart';
import 'package:peakk/tourism/hotel_screen.dart';
import 'package:peakk/tourism/manage_offers.dart';
import 'package:peakk/tourism/package_availability_screen.dart';
import 'package:peakk/tourism/profilemanagement.dart';
import 'package:peakk/tourism/tour_package_screen.dart';
import 'package:peakk/tourism/view_booking.dart';
import 'package:peakk/tourism/view_customer_review_and_ratings.dart';
import 'package:peakk/user/book_tour_packages.dart';
import 'package:peakk/user/home_page.dart';
import 'package:peakk/user/login.dart';
import 'package:peakk/user/nearby_attractions.dart';
import 'package:peakk/user/profilemanagement.dart';
import 'package:peakk/user/receive_notifications.dart';
import 'package:peakk/user/recivepersonalisedrecommendation.dart';
import 'package:peakk/user/registeration.dart';
import 'package:peakk/user/searchdestination.dart';
import 'package:peakk/user/settravelpreferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:ManageOffersScreen()
    );
  }
}
