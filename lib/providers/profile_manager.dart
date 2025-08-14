import 'package:flutter/foundation.dart';
import '../models/journal_entry.dart';

class ProfileManager extends ChangeNotifier {
  bool _isPremium = false;
  List<JournalEntry> _entries = [];
  bool _isLoading = false;
  String? _error;

  // Getters
  bool get isPremium => _isPremium;
  List<JournalEntry> get entries => List.unmodifiable(_entries);
  bool get isLoading => _isLoading;
  String? get error => _error;

  ProfileManager() {
    _initializeSampleData();
  }

  void _initializeSampleData() {
    // Add sample entries as specified in the porting guide
    final now = DateTime.now();
    _entries = [
      JournalEntry(
        entry: "Good focus day",
        date: now.subtract(const Duration(days: 2)),
      ),
      JournalEntry(
        entry: "Planning session", 
        date: now.subtract(const Duration(hours: 18)),
      ),
    ];
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String? error) {
    _error = error;
    notifyListeners();
  }

  Future<void> refreshProfile() async {
    _setLoading(true);
    _setError(null);
    
    try {
      // Simulate a network call delay
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Premium status is managed locally in starter version
      _setLoading(false);
    } catch (e) {
      _setError('Failed to refresh profile: $e');
      _setLoading(false);
    }
  }

  // Mock purchase method for starter version
  void mockPurchase() {
    _isPremium = true;
    notifyListeners();
  }

  void addEntry(String entryText) {
    if (entryText.trim().isEmpty) return;
    
    final newEntry = JournalEntry(entry: entryText.trim());
    _entries.insert(0, newEntry); // Add to beginning for chronological order
    notifyListeners();
  }

  // Remove onProfileUpdate - not needed for starter version

  void clearError() {
    _setError(null);
  }
}