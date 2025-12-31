import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/recipe.dart';
import 'supabase_service.dart';

class RecipeApi {
  final SupabaseClient _client = SupabaseService.client;

  Future<List<Recipe>> getRecipes() async {
    try {
      final response = await _client
          .from('recipes')
          .select()
          .order('created_at', ascending: false);

      // Supabase v2 mengembalikan List<dynamic> (List of Maps) secara langsung
      final List<dynamic> data = response as List<dynamic>;

      return data.map((json) => Recipe.fromJson(json)).toList();
    } catch (e) {
      print('Exception in getRecipes: $e');
      rethrow;
    }
  }

  Future<List<Recipe>> searchRecipes(String query) async {
    try {
      final response = await _client
          .from('recipes')
          .select()
          .ilike('title', '%$query%') // Case insensitive search
          .order('created_at', ascending: false);

      final List<dynamic> data = response as List<dynamic>;
      return data.map((json) => Recipe.fromJson(json)).toList();
    } catch (e) {
      print('Exception in searchRecipes: $e');
      rethrow;
    }
  }
}
