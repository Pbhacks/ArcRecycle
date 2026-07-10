import 'dart:io';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

class UserProfile {
  final String id;
  final String name;
  final String? email;
  final String? avatarPath;
  final DateTime createdAt;
  final DateTime lastActive;
  final String country;
  final String city;
  final bool notificationsEnabled;
  final bool soundEnabled;
  final String preferredTheme;
  final List<String> completedTutorials;
  final Map<String, DateTime> challengeCompletions;
  final List<String> unlockedBadges;

  UserProfile({
    required this.id,
    required this.name,
    this.email,
    this.avatarPath,
    required this.createdAt,
    required this.lastActive,
    this.country = 'US',
    this.city = 'New York',
    this.notificationsEnabled = true,
    this.soundEnabled = true,
    this.preferredTheme = 'midnight',
    this.completedTutorials = const [],
    this.challengeCompletions = const {},
    this.unlockedBadges = const [],
  });

  UserProfile copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarPath,
    DateTime? createdAt,
    DateTime? lastActive,
    String? country,
    String? city,
    bool? notificationsEnabled,
    bool? soundEnabled,
    String? preferredTheme,
    List<String>? completedTutorials,
    Map<String, DateTime>? challengeCompletions,
    List<String>? unlockedBadges,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarPath: avatarPath ?? this.avatarPath,
      createdAt: createdAt ?? this.createdAt,
      lastActive: lastActive ?? this.lastActive,
      country: country ?? this.country,
      city: city ?? this.city,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      preferredTheme: preferredTheme ?? this.preferredTheme,
      completedTutorials: completedTutorials ?? this.completedTutorials,
      challengeCompletions: challengeCompletions ?? this.challengeCompletions,
      unlockedBadges: unlockedBadges ?? this.unlockedBadges,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'avatarPath': avatarPath,
    'createdAt': createdAt.toIso8601String(),
    'lastActive': lastActive.toIso8601String(),
    'country': country,
    'city': city,
    'notificationsEnabled': notificationsEnabled,
    'soundEnabled': soundEnabled,
    'preferredTheme': preferredTheme,
    'completedTutorials': completedTutorials,
    'challengeCompletions': challengeCompletions.map((k, v) => MapEntry(k, v.toIso8601String())),
    'unlockedBadges': unlockedBadges,
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
      name: json['name'] ?? 'Recycler',
      email: json['email'],
      avatarPath: json['avatarPath'],
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
      lastActive: json['lastActive'] != null 
          ? DateTime.parse(json['lastActive']) 
          : DateTime.now(),
      country: json['country'] ?? 'US',
      city: json['city'] ?? 'New York',
      notificationsEnabled: json['notificationsEnabled'] ?? true,
      soundEnabled: json['soundEnabled'] ?? true,
      preferredTheme: json['preferredTheme'] ?? 'midnight',
      completedTutorials: List<String>.from(json['completedTutorials'] ?? []),
      challengeCompletions: (json['challengeCompletions'] as Map<String, dynamic>?)?.map(
        (k, v) => MapEntry(k, DateTime.parse(v)),
      ) ?? {},
      unlockedBadges: List<String>.from(json['unlockedBadges'] ?? []),
    );
  }

  factory UserProfile.create({required String name, String? email}) {
    return UserProfile(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
      createdAt: DateTime.now(),
      lastActive: DateTime.now(),
    );
  }
}

class UserProfileService {
  static final UserProfileService _instance = UserProfileService._internal();
  factory UserProfileService() => _instance;
  UserProfileService._internal();

  final Box _box = Hive.box('user_profile');
  UserProfile? _cachedProfile;

  UserProfile? get currentProfile => _cachedProfile;
  bool get hasProfile => _cachedProfile != null;

  Future<void> initialize() async {
    final data = _box.get('profile');
    if (data != null && data is Map) {
      _cachedProfile = UserProfile.fromJson(Map<String, dynamic>.from(data));
      // Update last active
      _cachedProfile = _cachedProfile!.copyWith(lastActive: DateTime.now());
      await _save();
    }
  }

  Future<UserProfile> createProfile({required String name, String? email}) async {
    _cachedProfile = UserProfile.create(name: name, email: email);
    await _save();
    return _cachedProfile!;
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
    if (_cachedProfile == null) return;

    _cachedProfile = _cachedProfile!.copyWith(
      name: name,
      email: email,
      country: country,
      city: city,
      notificationsEnabled: notificationsEnabled,
      soundEnabled: soundEnabled,
      preferredTheme: preferredTheme,
      lastActive: DateTime.now(),
    );

    await _save();
  }

  Future<void> setAvatar(File imageFile) async {
    if (_cachedProfile == null) return;

    final appDir = await getApplicationDocumentsDirectory();
    final avatarPath = '${appDir.path}/avatar_${_cachedProfile!.id}.jpg';
    await imageFile.copy(avatarPath);

    _cachedProfile = _cachedProfile!.copyWith(
      avatarPath: avatarPath,
      lastActive: DateTime.now(),
    );

    await _save();
  }

  Future<void> markTutorialComplete(String tutorialId) async {
    if (_cachedProfile == null) return;

    final tutorials = List<String>.from(_cachedProfile!.completedTutorials);
    if (!tutorials.contains(tutorialId)) {
      tutorials.add(tutorialId);
      _cachedProfile = _cachedProfile!.copyWith(completedTutorials: tutorials);
      await _save();
    }
  }

  Future<void> markChallengeComplete(String challengeId) async {
    if (_cachedProfile == null) return;

    final completions = Map<String, DateTime>.from(_cachedProfile!.challengeCompletions);
    completions[challengeId] = DateTime.now();
    _cachedProfile = _cachedProfile!.copyWith(challengeCompletions: completions);
    await _save();
  }

  Future<void> unlockBadge(String badgeId) async {
    if (_cachedProfile == null) return;

    final badges = List<String>.from(_cachedProfile!.unlockedBadges);
    if (!badges.contains(badgeId)) {
      badges.add(badgeId);
      _cachedProfile = _cachedProfile!.copyWith(unlockedBadges: badges);
      await _save();
    }
  }

  bool isChallengeCompletedToday(String challengeId) {
    if (_cachedProfile == null) return false;
    final completion = _cachedProfile!.challengeCompletions[challengeId];
    if (completion == null) return false;
    
    final now = DateTime.now();
    return completion.year == now.year && 
           completion.month == now.month && 
           completion.day == now.day;
  }

  Future<void> _save() async {
    if (_cachedProfile != null) {
      await _box.put('profile', _cachedProfile!.toJson());
    }
  }

  Future<void> deleteProfile() async {
    _cachedProfile = null;
    await _box.delete('profile');
  }
}
