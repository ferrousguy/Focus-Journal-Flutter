import 'package:flutter/foundation.dart';
import '../models/journal_entry.dart';
import 'package:adapty_flutter/adapty_flutter.dart';
import '../constants.dart';

class ProfileManager extends ChangeNotifier {
  bool _isPremium = false;
  List<JournalEntry> _entries = [];
  bool _isLoading = false;
  String? _error;
  AdaptyProfile? _customerProfile;

  // Getters
  bool get isPremium => _isPremium;
  List<JournalEntry> get entries => List.unmodifiable(_entries);
  bool get isLoading => _isLoading;
  String? get error => _error;
  AdaptyProfile? get customerProfile => _customerProfile;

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
      final profile = await Adapty().getProfile();
      _customerProfile = profile;
      _updatePremiumStatus();
      _setLoading(false);
    } catch (e) {
      _setError('Failed to refresh profile: $e');
      _setLoading(false);
    }
  }

  void _updatePremiumStatus() {
    if (_customerProfile == null) {
      _isPremium = false;
      return;
    }

    final accessLevel =
        _customerProfile!.accessLevels[AppConstants.accessLevelId];

    if (accessLevel == null) {
      _isPremium = false;
      return;
    }

    // Check for active, grace period, or lifetime access
    _isPremium =
        accessLevel.isActive ||
        accessLevel.isInGracePeriod ||
        accessLevel.isLifetime;

    notifyListeners();
  }

  void onProfileUpdate(AdaptyProfile profile) {
    _customerProfile = profile;
    _updatePremiumStatus();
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
