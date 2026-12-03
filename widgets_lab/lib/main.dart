import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Profile Page', home: ProfileCard());
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 210, 228, 236),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 45, 49, 46),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Profile Card'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/images/image.png'),
            ),
            SizedBox(height: 12),
            Text(
              'MAO Visal',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Developer',
              style: TextStyle(fontSize: 18, color: Colors.blueGrey),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ProfileState(label: 'Posts', value: '152'),
                SizedBox(width: 16),
                ProfileState(label: 'Followers', value: '1.5K'),
                SizedBox(width: 16),
                ProfileState(label: 'Following', value: '160'),
              ],
            ),
            SizedBox(height: 20),
            FollowButton(), // បន្ថែមប៊ូតុងចូលក្នុងអេក្រង់
          ],
        ),
      ),
    );
  }
}

class ProfileState extends StatelessWidget {
  final String label;
  final String value;

  const ProfileState({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 10),
        Text(label),
      ],
    );
  }
}

// ប្តូរពី StatelessWidget ទៅ StatefulWidget
class FollowButton extends StatefulWidget {
  const FollowButton({super.key});

  @override
  State<FollowButton> createState() => _FollowButtonState();
}

class _FollowButtonState extends State<FollowButton> {
  bool isFollowing = false;

  void toggleFollow() {
    setState(() {
      isFollowing = !isFollowing;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: toggleFollow,
      child: Text(isFollowing ? 'Unfollow' : 'Follow'),
    );
  }
}
