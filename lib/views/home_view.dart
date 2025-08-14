import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/profile_manager.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _textController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _saveEntry() {
    if (_formKey.currentState!.validate()) {
      final entryText = _textController.text.trim();
      context.read<ProfileManager>().addEntry(entryText);
      _textController.clear();
      
      // Show success feedback
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Entry saved successfully!'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _viewHistory() {
    final profileManager = context.read<ProfileManager>();
    
    if (profileManager.isPremium) {
      // Navigate to history screen
      Navigator.of(context).pushNamed('/history');
    } else {
      // Show mock purchase dialog
      _showMockPurchaseDialog();
    }
  }

  void _showMockPurchaseDialog() async {
    if (!mounted) return;
    
    final result = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Upgrade to Premium'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Unlock premium features to access your journal history!'),
              SizedBox(height: 16),
              Text('Premium includes:'),
              SizedBox(height: 8),
              Text('• View all journal entries'),
              Text('• Cloud sync'),
              Text('• Advanced insights'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Not Now'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Subscribe'),
            ),
          ],
        );
      },
    );

    // If user chose to "purchase", simulate successful purchase
    if (result == true && mounted) {
      final profileManager = context.read<ProfileManager>();
      profileManager.mockPurchase();
      
      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Purchase successful! Welcome to Premium!'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 3),
        ),
      );
      
      // Navigate to history after brief delay
      await Future.delayed(const Duration(milliseconds: 500));
      if (mounted) {
        Navigator.of(context).pushNamed('/history');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Focus Journal'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Consumer<ProfileManager>(
        builder: (context, profileManager, child) {
          if (profileManager.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (profileManager.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Error: ${profileManager.error}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      profileManager.clearError();
                      profileManager.refreshProfile();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Journal entry form
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'What\'s on your mind today?',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      TextFormField(
                        controller: _textController,
                        maxLines: 5,
                        decoration: const InputDecoration(
                          hintText: 'Enter your focus journal entry...',
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.all(16),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter some text for your journal entry';
                          }
                          return null;
                        },
                      ),
                      
                      const SizedBox(height: 16),
                      
                      ElevatedButton(
                        onPressed: _saveEntry,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Text(
                          'Save Entry',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // View History button
                OutlinedButton(
                  onPressed: _viewHistory,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.history),
                      const SizedBox(width: 8),
                      Text(
                        profileManager.isPremium 
                          ? 'View History (${profileManager.entries.length} entries)'
                          : 'View History (Premium Required)',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
                
                const Spacer(),
                
                // Entry count display
                Center(
                  child: Text(
                    'Total entries: ${profileManager.entries.length}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}