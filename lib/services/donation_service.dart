import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tivaouane_vision/models/donation.dart';

class DonationService {
  static const String _donationsKey = 'donations';
  List<Donation> _donations = [];

  List<Donation> get donations => _donations;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final donationsJson = prefs.getString(_donationsKey);
    
    if (donationsJson != null) {
      try {
        final List<dynamic> decoded = jsonDecode(donationsJson);
        _donations = decoded.map((e) => Donation.fromJson(e as Map<String, dynamic>)).toList();
      } catch (e) {
        _donations = [];
        await _saveDonations(prefs);
      }
    }
  }

  Future<void> _saveDonations(SharedPreferences prefs) async {
    final donationsJson = jsonEncode(_donations.map((e) => e.toJson()).toList());
    await prefs.setString(_donationsKey, donationsJson);
  }

  Future<void> addDonation(Donation donation) async {
    _donations.add(donation);
    final prefs = await SharedPreferences.getInstance();
    await _saveDonations(prefs);
  }

  List<Donation> getDonationsByUser(String userId) =>
    _donations.where((d) => d.userId == userId).toList();

  double getTotalDonations() =>
    _donations.fold(0.0, (sum, donation) => sum + donation.amount);

  List<String> getDonationTypes() => [
    'Mosquée',
    'Éducation',
    'Événement',
    'Entretien',
    'Autre',
  ];
}
