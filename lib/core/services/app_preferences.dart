import 'package:shared_preferences/shared_preferences.dart';

/// Wrapper untuk SharedPreferences — menyimpan state app secara lokal.
class AppPreferences {
  static const _keyOnboardingDone = 'onboarding_done';
  static const _keyIsLoggedIn = 'is_logged_in';

  // ─── Onboarding ───────────────────────────────────────────────────────────

  /// Apakah user sudah pernah menyelesaikan onboarding?
  static Future<bool> isOnboardingDone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyOnboardingDone) ?? false;
  }

  /// Tandai onboarding sudah selesai (dipanggil di akhir OnboardingRoleScreen)
  static Future<void> setOnboardingDone() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyOnboardingDone, true);
  }

  // ─── Login State ──────────────────────────────────────────────────────────

  /// Apakah user sedang dalam status login?
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  /// Simpan status login (dipanggil setelah login/register berhasil)
  static Future<void> setLoggedIn(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, value);
  }

  /// Reset semua data (logout)
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
