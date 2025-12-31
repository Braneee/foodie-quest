import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/recipe_provider.dart';
import 'providers/photo_provider.dart';
import 'screens/home_screen.dart';
import 'services/supabase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase
  await SupabaseService.initialize();

  runApp(const FoodieQuestApp());
}

class FoodieQuestApp extends StatelessWidget {
  const FoodieQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RecipeProvider()),
        ChangeNotifierProvider(create: (_) => PhotoProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'FoodieQuest',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
          useMaterial3: true,
          textTheme: const TextTheme(
            headlineSmall: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        // Home Screen
        home: const HomeScreen(),

        // biar ngga crash saat tombol Share ditekan
        routes: {
          '/share_recipe': (context) => Scaffold(
                appBar: AppBar(title: const Text('Share Recipe')),
                body: const Center(child: Text('Fitur Share Coming Soon!')),
              ),
        },
      ),
    );
  }
}
