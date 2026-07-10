import 'dart:io';
import 'package:flutter/material.dart';
import '../../core/services/user_profile_service.dart';

class UserProfileProvider extends ChangeNotifier {
  final UserProfileService _service = UserProfileService();
  bool _isLoading = true;

  UserProfile? get profile => _service.currentProfile;
  bool get hasProfile => _service.hasProfile;
  bool get isLoading => _isLoading;

  Future<void> bootstrap() async {
    _isLoading = true;
    notifyListeners();
    
    await _service.initialize();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> createProfile({required String name, String? email}) async {
    await _service.createProfile(name: name, email: email);
    notifyListeners();
  }

  Future<void> updateProfile({
    String? name,
    String? email,
    String? country,
    String? city,
    bool? notificationsEnabled,
    bool? soundEnabled,
    String? preferredTheme,
  }) async {
    await _service.updateProfile(
      name: name,
      email: email,
      country: country,
      city: city,
      notificationsEnabled: notificationsEnabled,
      soundEnabled: soundEnabled,
      preferredTheme: preferredTheme,
    );
    notifyListeners();
  }

  Future<void> setAvatar(File imageFile) async {
    await _service.setAvatar(imageFile);
    notifyListeners();
  }

  Future<void> markTutorialComplete(String tutorialId) async {
    await _service.markTutorialComplete(tutorialId);
    notifyListeners();
  }

  Future<void> markChallengeComplete(String challengeId) async {
    await _service.markChallengeComplete(challengeId);
    notifyListeners();
  }

  Future<void> unlockBadge(String badgeId) async {
    await _service.unlockBadge(badgeId);
    notifyListeners();
  }

  bool isChallengeCompletedToday(String challengeId) {
    return _service.isChallengeCompletedToday(challengeId);
  }

  Future<void> deleteProfile() async {
    await _service.deleteProfile();
    notifyListeners();
  }
}
