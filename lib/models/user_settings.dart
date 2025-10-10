class UserSettings {
  final Map<String, dynamic> timeframes;
  final Map<String, bool> modes;
  final Map<String, bool> sessions;

  UserSettings({
    required this.timeframes,
    required this.modes,
    required this.sessions,
  });

  factory UserSettings.fromJson(Map<String, dynamic> json) {
    return UserSettings(
      timeframes: json['timeframes'] ?? {},
      modes: Map<String, bool>.from(json['modes'] ?? {}),
      sessions: Map<String, bool>.from(json['sessions'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {'timeframes': timeframes, 'modes': modes, 'sessions': sessions};
  }
}
