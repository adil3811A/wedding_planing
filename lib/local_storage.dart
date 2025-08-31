import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'models/checklist_item.dart';
import 'models/guest.dart';
import 'models/user.dart';


class LocalStorage {
  static late SharedPreferences _prefs;


  static const _kUser = 'user';
  static const _kChecklist = 'checklist';
  static const _kGuests = 'guests';


  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }


// User
  static Future<void> saveUser(AppUser user) async {
    await _prefs.setString(_kUser, jsonEncode(user.toJson()));
  }


  static AppUser? getUser() {
    final raw = _prefs.getString(_kUser);
    if (raw == null) return null;
    return AppUser.fromJson(jsonDecode(raw));
  }


  static Future<bool> isLoggedIn() async => getUser() != null;
  static Future<void> logout() async => _prefs.remove(_kUser);


// Checklist
  static Future<void> saveChecklist(List<ChecklistItem> items) async {
    final list = items.map((e) => e.toJson()).toList();
    await _prefs.setString(_kChecklist, jsonEncode(list));
  }


  static List<ChecklistItem> getChecklist() {
    final raw = _prefs.getString(_kChecklist);
    if (raw == null) return _defaultChecklist();
    final List data = jsonDecode(raw);
    return data.map((e) => ChecklistItem.fromJson(e)).toList();
  }


  static List<ChecklistItem> _defaultChecklist() => [
    ChecklistItem(id: 'venue', title: 'Book Venue'),
    ChecklistItem(id: 'photo', title: 'Hire Photographer'),
    ChecklistItem(id: 'catering', title: 'Finalize Catering'),
    ChecklistItem(id: 'mehendi', title: 'Plan Mehendi Ceremony'),
    ChecklistItem(id: 'sangeet', title: 'Organize Sangeet Night'),
    ChecklistItem(id: 'honeymoon', title: 'Book Honeymoon'),
  ];


// Guests
  static Future<void> saveGuests(List<Guest> guests) async {
    final list = guests.map((e) => e.toJson()).toList();
    await _prefs.setString(_kGuests, jsonEncode(list));
  }


  static List<Guest> getGuests() {
    final raw = _prefs.getString(_kGuests);
    if (raw == null) return [];
    final List data = jsonDecode(raw);
    return data.map((e) => Guest.fromJson(e)).toList();
  }
}