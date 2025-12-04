import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_profile.dart';
import '../services/local_storage_service.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  UserProfile? _userProfile;
  bool _isLoading = false;

  User? get user => _user;
  UserProfile? get userProfile => _userProfile;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _user != null;

  final SupabaseClient _supabase = Supabase.instance.client;

  AuthProvider() {
    _user = _supabase.auth.currentUser;
    if (_user != null) {
      _loadUserProfile();
    }
    
    _supabase.auth.onAuthStateChange.listen((data) {
      _user = data.session?.user;
      if (_user != null) {
        _loadUserProfile();
      } else {
        _userProfile = null;
      }
      notifyListeners();
    });
  }

  Future<void> _loadUserProfile() async {
    try {
      final response = await _supabase
          .from('profiles')
          .select()
          .eq('id', _user!.id)
          .maybeSingle();
      
      if (response != null) {
        _userProfile = UserProfile.fromJson(response);
      } else {
        // Profile doesn't exist (user was deleted), logout
        await signOut();
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading profile: $e');
      await signOut();
    }
  }

  Future<String?> signUp(String email, String password, String displayName) async {
    try {
      _isLoading = true;
      notifyListeners();

      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
      );

      if (response.user != null) {
        // Wait a bit for trigger to create profile
        await Future.delayed(const Duration(milliseconds: 500));
        
        // Update the profile with display_name (don't insert, just update)
        await _supabase.from('profiles').update({
          'display_name': displayName,
        }).eq('id', response.user!.id);
      }

      _isLoading = false;
      notifyListeners();
      return null;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return e.toString();
    }
  }

  Future<String?> signIn(String email, String password) async {
    try {
      _isLoading = true;
      notifyListeners();

      await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      _isLoading = false;
      notifyListeners();
      return null;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return e.toString();
    }
  }

  Future<void> signOut() async {
    await _supabase.auth.signOut();
    _user = null;
    _userProfile = null;
    // Clear local cache on logout
    await LocalStorageService.clearAll();
    notifyListeners();
  }

  Future<String?> uploadAvatar(Uint8List fileBytes, String fileName) async {
    try {
      final userId = _user?.id;
      if (userId == null) return 'User not authenticated';

      final filePath = '$userId/$fileName';
      
      await _supabase.storage.from('avatars').uploadBinary(
            filePath,
            fileBytes,
            fileOptions: const FileOptions(upsert: true),
          );

      final publicUrl = _supabase.storage.from('avatars').getPublicUrl(filePath);

      await _supabase.from('profiles').update({
        'avatar_url': publicUrl,
      }).eq('id', userId);

      await _loadUserProfile();
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<String?> updateDisplayName(String displayName) async {
    try {
      final userId = _user?.id;
      if (userId == null) return 'User not authenticated';

      await _supabase.from('profiles').update({
        'display_name': displayName,
      }).eq('id', userId);

      await _loadUserProfile();
      return null;
    } catch (e) {
      return e.toString();
    }
  }
}
