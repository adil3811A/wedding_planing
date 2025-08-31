
import 'package:flutter/material.dart';
import 'package:wedding_planing/screens/budget_calculator_screen.dart';
import 'package:wedding_planing/screens/vanue_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/checklist_screen.dart';
import 'screens/guest_list_screen.dart';

class AppRoutes {
static const String login = '/login';
static const String home = '/home';
static const String checklist = '/checklist';
static const String venues = '/venues';
static const String budget = '/budget';
static const String guests = '/guests';

static Map<String, WidgetBuilder> get routes => {
login: (context) => LoginScreen(),
home: (context) => HomeScreen(),
checklist: (context) => ChecklistScreen(),
venues: (context) => VenuesScreen(),
budget: (context) => BudgetCalculatorScreen(),
guests: (context) => GuestListScreen(),
};
}
