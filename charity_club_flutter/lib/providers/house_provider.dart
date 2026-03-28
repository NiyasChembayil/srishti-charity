import 'package:flutter/foundation.dart';
import '../models/house_model.dart';
import '../models/payment_model.dart';
import '../services/api_service.dart';

class HouseProvider extends ChangeNotifier {
  List<HouseModel> houses = [];
  List<PaymentModel> paymentHistory = [];
  bool loading = false;
  String filter = 'all';
  String query = '';

  Future<void> fetchHouses(String token) async {
    loading = true;
    notifyListeners();
    final data = await ApiService.get('/houses/', token: token);
    houses = (data as List).map((e) => HouseModel.fromJson(e)).toList();
    loading = false;
    notifyListeners();
  }

  List<HouseModel> get filteredHouses {
    return houses.where((h) {
      final statusMatch = filter == 'all' || (filter == 'paid' && h.paymentStatus) || (filter == 'unpaid' && !h.paymentStatus);
      final queryMatch = h.houseId.toLowerCase().contains(query.toLowerCase()) || h.ownerName.toLowerCase().contains(query.toLowerCase());
      return statusMatch && queryMatch;
    }).toList();
  }

  Future<void> markPaid(String token, int housePk, {double? amount, int? year}) async {
    await ApiService.post('/payments/mark_paid/', {
      'house_id': housePk,
      if (amount != null) 'amount': amount,
      if (year != null) 'year': year,
    }, token: token);
    await fetchHouses(token);
  }

  Future<void> fetchPaymentHistory(String token, int housePk) async {
    final data = await ApiService.get('/payments/house-history/$housePk/', token: token);
    paymentHistory = (data['history'] as List).map((e) => PaymentModel.fromJson(e)).toList();
    notifyListeners();
  }
}
