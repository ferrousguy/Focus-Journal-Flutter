import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/profile_manager.dart';
import 'views/home_view.dart';
import 'views/history_view.dart';
import 'views/paywall_view.dart';
import 'package:adapty_flutter/adapty_flutter.dart';
import 'constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize ProfileManager
  final profileManager = ProfileManager();

  try {
    // Initialize Adapty with API key
    await Adapty().activate(
      configuration: AdaptyConfiguration(apiKey: AppConstants.apiKey),
    );

    // Set up profile update listener
    Adapty().didUpdateProfileStream.listen((profile) {
      profileManager.onProfileUpdate(profile);
    });
  } catch (e) {
    throw Exception('Failed to initialize Adapty: $e');
  }

  // No subscription SDK initialization needed for starter version
  // This is where you would initialize your subscription management SDK

  runApp(FocusJournalApp(profileManager: profileManager));
}

class FocusJournalApp extends StatelessWidget {
  final ProfileManager profileManager;

  const FocusJournalApp({super.key, required this.profileManager});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ProfileManager>.value(
      value: profileManager,
      child: MaterialApp(
        title: 'Focus Journal',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        home: const HomeView(),
        routes: {
          '/history': (context) => const HistoryView(),
          '/paywall': (context) => const PaywallView(),
        },
      ),
    );
  }
}
