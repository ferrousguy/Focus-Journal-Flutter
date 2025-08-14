import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/profile_manager.dart';
import 'views/home_view.dart';
import 'views/history_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize ProfileManager
  final profileManager = ProfileManager();
  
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
        },
      ),
    );
  }
}
