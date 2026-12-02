import 'package:conde_mobprog/widgets/notification.dart';
import 'package:flutter/material.dart';

typedef _NotificationItem = ({
  String name,
  String post,
  String description,
  String? avatarPath,
});

// Mixes local assets, network URLs, and empty/null values to test fallbacks.
const List<_NotificationItem> _notifications = [
  (
    name: 'Tony Stark',
    post: 'Morning workout',
    description: 'liked your post.',
    avatarPath: 'assets/images/tony_stark.jpg',
  ),
  (
    name: 'Natasha Romanoff',
    post: 'Mission recap',
    description: 'commented: Nice work out there.',
    avatarPath: 'https://api.dicebear.com/9.x/avataaars/png?seed=Natasha',
  ),
  (
    name: 'Bruce Banner',
    post: 'New lab setup',
    description: 'shared your post.',
    avatarPath: '',
  ),
  (
    name: 'Thor Odinson',
    post: 'Pizza review',
    description: 'reacted with a thunderous like.',
    avatarPath: 'https://api.dicebear.com/9.x/avataaars/png?seed=Thor',
  ),
  (
    name: 'Clint Barton',
    post: 'Weekend at the farm',
    description: 'commented: Peaceful. Suspicious.',
    avatarPath: null,
  ),
  (
    name: 'Wanda Maximoff',
    post: 'Living room makeover',
    description: 'liked your post.',
    avatarPath: 'https://api.dicebear.com/9.x/avataaars/png?seed=Wanda',
  ),
  (
    name: 'Peter Parker',
    post: 'Study group notes',
    description: 'tagged you in a comment.',
    avatarPath: '',
  ),
  (
    name: 'Stephen Strange',
    post: 'Lost keys',
    description: 'commented: Check the other timeline.',
    avatarPath: 'https://api.dicebear.com/9.x/avataaars/png?seed=Strange',
  ),
  (
    name: 'Carol Danvers',
    post: 'Welcome back',
    description: 'liked your post.',
    avatarPath: null,
  ),
  (
    name: 'Sam Wilson',
    post: 'Flight practice',
    description: 'shared your post.',
    avatarPath: 'https://api.dicebear.com/9.x/avataaars/png?seed=Sam',
  ),
  (
    name: 'Bucky Barnes',
    post: 'Throwback photo',
    description: 'commented: Was I really wearing that?',
    avatarPath: '',
  ),
  (
    name: 'Scott Lang',
    post: 'Tiny update',
    description: 'liked your post.',
    avatarPath: 'https://api.dicebear.com/9.x/avataaars/png?seed=Scott',
  ),
  (
    name: 'Hope van Dyne',
    post: 'Team lunch',
    description: 'tagged you in a photo.',
    avatarPath: null,
  ),
  (
    name: 'Nick Fury',
    post: 'Quarterly briefing',
    description: 'commented: Read it twice.',
    avatarPath: 'https://api.dicebear.com/9.x/avataaars/png?seed=Fury',
  ),
  (
    name: 'Pepper Potts',
    post: 'Budget review',
    description: 'liked your post.',
    avatarPath: '',
  ),
  (
    name: 'Happy Hogan',
    post: 'Parking spot',
    description: 'commented: That is my spot.',
    avatarPath: 'https://api.dicebear.com/9.x/avataaars/png?seed=Happy',
  ),
  (
    name: 'Loki',
    post: 'Plot twist',
    description: 'reacted with a laugh.',
    avatarPath: null,
  ),
  (
    name: 'Vision',
    post: 'Sunset view',
    description: 'liked your post.',
    avatarPath: 'https://api.dicebear.com/9.x/avataaars/png?seed=Vision',
  ),
  (
    name: 'Shuri',
    post: 'New gadget demo',
    description: 'shared your post.',
    avatarPath: '',
  ),
  (
    name: 'Steve Rogers',
    post: 'Evening run',
    description: 'commented: Keep it up.',
    avatarPath: 'assets/images/steve_rogers.jpg',
  ),
];

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final n = _notifications[index];
          return NotificationWidget(
            name: n.name,
            post: n.post,
            description: n.description,
            avatarPath: n.avatarPath,
          );
        },
      ),
    );
  }
}