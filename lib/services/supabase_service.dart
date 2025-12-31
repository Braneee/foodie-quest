import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static const String supabaseUrl = 'https://tnukrtvdkrphpsyzlufw.supabase.co';
  static const String supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRudWtydHZka3JwaHBzeXpsdWZ3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjcxNjU3NzMsImV4cCI6MjA4Mjc0MTc3M30.b-HuoE4qi22W5P-opXEzsm5hCj_VYMPm7DYPKjTdwO8';

  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }
}
