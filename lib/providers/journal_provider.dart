import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/song_journal.dart';

class JournalProvider extends ChangeNotifier {
  List<SongJournal> _journals = [];
  bool _isLoading = false;

  List<SongJournal> get journals => _journals;
  bool get isLoading => _isLoading;
  bool get isEmpty => _journals.isEmpty;

  // Inisialisasi provider dan memuat data dari penyimpanan lokal
  Future<void> initialize() async {
    _setLoading(true);
    await _loadJournals();
    _setLoading(false);
  }

  // Memuat jurnal dari SharedPreferences
  Future<void> _loadJournals() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final journalsJson = prefs.getString('journals');
      
      if (journalsJson != null) {
        final List<dynamic> decodedData = json.decode(journalsJson);
        _journals = decodedData
            .map((item) => SongJournal.fromJson(item))
            .toList();
        
        // Urutkan berdasarkan tanggal terbaru
        _journals.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      }
    } catch (e) {
      debugPrint('Error loading journals: $e');
    }
    notifyListeners();
  }

  // Menyimpan jurnal ke SharedPreferences
  Future<void> _saveJournals() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final journalsJson = json.encode(_journals.map((j) => j.toJson()).toList());
      await prefs.setString('journals', journalsJson);
    } catch (e) {
      debugPrint('Error saving journals: $e');
    }
  }

  // Menambahkan jurnal baru
  Future<void> addJournal(SongJournal journal) async {
    _journals.add(journal);
    // Urutkan berdasarkan tanggal terbaru
    _journals.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    await _saveJournals();
    notifyListeners();
  }

  // Memperbarui jurnal yang ada
  Future<void> updateJournal(String id, SongJournal updated) async {
    final index = _journals.indexWhere((j) => j.id == id);
    if (index != -1) {
      // Pertahankan id asli dan createdAt asli
      _journals[index] = SongJournal(
        id: _journals[index].id,
        songTitle: updated.songTitle,
        artist: updated.artist,
        albumImageUrl: updated.albumImageUrl,
        note: updated.note,
        createdAt: _journals[index].createdAt,
      );
      // Urutkan ulang jika perlu (createdAt tetap sama, tapi aman)
      _journals.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      await _saveJournals();
      notifyListeners();
    }
  }

  // Menghapus jurnal
  Future<void> deleteJournal(String id) async {
    _journals.removeWhere((journal) => journal.id == id);
    await _saveJournals();
    notifyListeners();
  }

  // Mengubah status loading
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}