import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseServices {
  static const String url = "https://esbvxeytvyanhkwetmmh.supabase.co";
  static const String apiKey = "sb_publishable_crP3zQOmia2G0_MSXA-Egg_5pkbJ294";

  static Future<void> init() async {
    await Supabase.initialize(url: url, anonKey: apiKey);
  }
}
