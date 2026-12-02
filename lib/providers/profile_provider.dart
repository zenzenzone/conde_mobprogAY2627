import 'package:flutter/material.dart';

class ProfileProvider extends ChangeNotifier {
  bool _isFollowing = false;
  int _followersCount = 3000;
  final int _followingCount = 500;

  bool get isFollowing => _isFollowing;
  int get followersCount => _followersCount;
  int get followingCount => _followingCount;

  String get formattedFollowers {
    if (_followersCount >= 1000) {
      final double kValue = _followersCount / 1000;
      return kValue % 1 == 0
          ? '${kValue.toInt()}K'
          : '${kValue.toStringAsFixed(1)}K';
    }
    return '$_followersCount';
  }

  void toggleFollow() {
    _isFollowing = !_isFollowing;
    _followersCount += _isFollowing ? 1 : -1;
    notifyListeners();
  }
}