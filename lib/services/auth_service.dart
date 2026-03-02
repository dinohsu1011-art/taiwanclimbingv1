import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';
import '../models/profile.dart';
import '../utils/case_utils.dart';

class AuthService {
  User? get currentUser => supabase.auth.currentUser;
  bool get isSignedIn => currentUser != null;
  Stream<AuthState> get authStateChanges => supabase.auth.onAuthStateChange;

  Future<void> signInWithEmail(String email, String password) async {
    await supabase.auth.signInWithPassword(email: email, password: password);
  }

  Future<void> signUpWithEmail(String email, String password, String displayName) async {
    await supabase.auth.signUp(
      email: email,
      password: password,
      data: {'full_name': displayName},
    );
  }

  Future<void> signInWithGoogle() async {
    await supabase.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: 'io.supabase.taiwanclimbing://login-callback',
    );
  }

  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  Future<UserProfile?> fetchProfile() async {
    final uid = currentUser?.id;
    if (uid == null) return null;
    try {
      final data = await supabase
          .from('profiles')
          .select()
          .eq('id', uid)
          .single();
      return UserProfile.fromJson(toCamel(data));
    } catch (_) {
      return null;
    }
  }

  Future<void> updateProfile({String? displayName, String? username, String? preferredLang}) async {
    final uid = currentUser?.id;
    if (uid == null) return;
    final updates = <String, dynamic>{};
    if (displayName != null) updates['display_name'] = displayName;
    if (username != null) updates['username'] = username;
    if (preferredLang != null) updates['preferred_lang'] = preferredLang;
    if (updates.isEmpty) return;
    await supabase.from('profiles').update(updates).eq('id', uid);
  }
}
