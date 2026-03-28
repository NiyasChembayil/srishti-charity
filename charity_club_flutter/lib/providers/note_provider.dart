import 'package:flutter/foundation.dart';
import '../models/note_model.dart';
import '../services/api_service.dart';

class NoteProvider extends ChangeNotifier {
  List<NoteModel> notes = [];
  bool loading = false;

  Future<void> fetchNotes(String token, int housePk) async {
    loading = true;
    notifyListeners();
    final data = await ApiService.get('/notes/?house=$housePk', token: token);
    notes = (data as List).map((e) => NoteModel.fromJson(e)).toList();
    loading = false;
    notifyListeners();
  }

  Future<void> addNote(String token, int housePk, String text) async {
    await ApiService.post('/notes/', {'house': housePk, 'text': text}, token: token);
    await fetchNotes(token, housePk);
  }
}
