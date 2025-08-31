import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wedding_planing/screens/Home_screen.dart';
import 'package:wedding_planing/screens/budget_screen.dart';
import 'package:wedding_planing/screens/checklist_screen.dart';
import 'package:wedding_planing/screens/guest_list_screen.dart';
import 'package:wedding_planing/screens/login_screen.dart';
import 'package:wedding_planing/widgets/vanue_card.dart';

import 'local_storage.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage.init();
  final isLoggedIn = await LocalStorage.isLoggedIn();
  runApp(WeddingPlannerApp(isLoggedIn: isLoggedIn));
}


class WeddingPlannerApp extends StatelessWidget {
  final bool isLoggedIn;
  const WeddingPlannerApp({super.key, required this.isLoggedIn});


  @override
  Widget build(BuildContext context) {
    final seed = const Color(0xFFB76E79); // rose gold vibe
    final theme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: seed),
      textTheme: GoogleFonts.poppinsTextTheme(),
      useMaterial3: true,
    );


    return MaterialApp(
      title: 'Wedding Planner',
      debugShowCheckedModeBanner: false,
      theme: theme,
      home: isLoggedIn ? const HomeScreen() : const LoginScreen(),
      routes: {
        HomeScreen.route: (_) => const HomeScreen(),
        ChecklistScreen.route: (_) => const ChecklistScreen(),
        VenueScreen.route: (_) => const VenueScreen(),
        BudgetScreen.route: (_) => const BudgetScreen(),
        GuestListScreen.route: (_) => const GuestListScreen(),
      },
    );
  }
}

