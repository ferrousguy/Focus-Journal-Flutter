import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:focus_journal/providers/profile_manager.dart';
import 'package:focus_journal/views/home_view.dart';

void main() {
  testWidgets('Home view displays correctly', (WidgetTester tester) async {
    // Create a ProfileManager for testing
    final profileManager = ProfileManager();
    
    // Build the home view with provider
    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<ProfileManager>.value(
          value: profileManager,
          child: const HomeView(),
        ),
      ),
    );

    // Verify that key elements are present
    expect(find.text('Focus Journal'), findsOneWidget);
    expect(find.text('What\'s on your mind today?'), findsOneWidget);
    expect(find.text('Save Entry'), findsOneWidget);
    expect(find.text('View History (Premium Required)'), findsOneWidget);
    expect(find.text('Total entries: 2'), findsOneWidget); // Sample entries
  });

  testWidgets('Can add journal entry', (WidgetTester tester) async {
    final profileManager = ProfileManager();
    
    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<ProfileManager>.value(
          value: profileManager,
          child: const HomeView(),
        ),
      ),
    );

    // Find the text field and enter text
    await tester.enterText(
      find.byType(TextFormField), 
      'Test journal entry'
    );
    
    // Tap the Save Entry button
    await tester.tap(find.text('Save Entry'));
    await tester.pump();

    // Verify entry was added (total should be 3 now: 2 sample + 1 new)
    expect(find.text('Total entries: 3'), findsOneWidget);
  });
}