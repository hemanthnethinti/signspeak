import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'user_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final Color mainBlue = const Color(0xFF2563C8);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<UserProvider>(context, listen: false).fetchUserData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: mainBlue,
        elevation: 0,
        title: const Text(
          "Profile",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          if (userProvider.isLoading) {
            return Center(child: CircularProgressIndicator(color: mainBlue));
          }
          if (userProvider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(userProvider.error!, style: const TextStyle(color: Colors.red)),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () => userProvider.fetchUserData(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
            child: Column(
              children: [
                Hero(
                  tag: "profileAvatar",
                  child: CircleAvatar(
                    radius: 48,
                    backgroundColor: mainBlue.withOpacity(0.12),
                    child: Icon(Icons.person, size: 64, color: mainBlue, semanticLabel: 'User Avatar'),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  userProvider.userName,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                  semanticsLabel: 'User Name',
                ),
                const SizedBox(height: 6),
                Text(
                  userProvider.email,
                  style: const TextStyle(fontSize: 16, color: Colors.black54),
                  semanticsLabel: 'User Email',
                ),
                const SizedBox(height: 2),
                Text(
                  userProvider.city,
                  style: TextStyle(fontSize: 15, color: mainBlue, fontWeight: FontWeight.w500),
                  semanticsLabel: 'User City',
                ),
                const SizedBox(height: 22),
                Row(
                  children: const [
                    Text(
                      "USAGE",
                      style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black87),
                      semanticsLabel: 'Usage Section',
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: UsageCard(
                        title: "Translations",
                        value: userProvider.translations.toString(),
                        icon: Icons.bar_chart_rounded,
                        color: mainBlue,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: UsageCard(
                        title: "Sessions",
                        value: "42", // Replace with dynamic data if available
                        icon: Icons.history_rounded,
                        color: Colors.teal,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Row(
                  children: const [
                    Text(
                      "PREFERENCES",
                      style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black87),
                      semanticsLabel: 'Preferences Section',
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                PreferenceTile(
                  title: "Preferred sign language",
                  value: userProvider.preferredSignLanguage,
                  toggleValue: true,
                  onToggle: (v) {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Select Sign Language'),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              title: const Text('ASL'),
                              onTap: () {
                                userProvider.updateSignLanguage('ASL');
                                Navigator.pop(context);
                              },
                            ),
                            ListTile(
                              title: const Text('BSL'),
                              onTap: () {
                                userProvider.updateSignLanguage('BSL');
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                PreferenceTile(
                  title: "Voice",
                  value: "",
                  toggleValue: userProvider.voiceEnabled,
                  onToggle: (value) => userProvider.toggleVoice(value),
                ),
                const SizedBox(height: 28),
                Row(
                  children: const [
                    Text(
                      "ACHIEVEMENTS",
                      style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black87),
                      semanticsLabel: 'Achievements Section',
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: () => _showAchievementDialog(context, 'First Translation', 'Completed your first translation!'),
                      child: AchievementIcon(icon: Icons.emoji_events, color: mainBlue),
                    ),
                    GestureDetector(
                      onTap: () => _showAchievementDialog(context, 'Community Helper', 'Helped 10 users with translations.'),
                      child: const AchievementIcon(icon: Icons.volunteer_activism, color: Colors.purple),
                    ),
                    GestureDetector(
                      onTap: () => _showAchievementDialog(context, 'Star User', 'Achieved 100 translations.'),
                      child: const AchievementIcon(icon: Icons.star, color: Colors.amber),
                    ),
                    GestureDetector(
                      onTap: () => _showAchievementDialog(context, 'Global Communicator', 'Used multiple sign languages.'),
                      child: const AchievementIcon(icon: Icons.language, color: Colors.teal),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }

  static void _showAchievementDialog(BuildContext context, String title, String description) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(description),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

class UsageCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const UsageCard({
    Key? key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 32, semanticLabel: title),
          const SizedBox(width: 12),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.black87, fontSize: 15)),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: color),
                semanticsLabel: '$title: $value',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PreferenceTile extends StatelessWidget {
  final String title;
  final String value;
  final bool toggleValue;
  final void Function(bool) onToggle;

  const PreferenceTile({
    Key? key,
    required this.title,
    required this.value,
    required this.toggleValue,
    required this.onToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 2, horizontal: 0),
      title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      subtitle: value.isNotEmpty ? Text(value, style: const TextStyle(color: Colors.black54)) : null,
      trailing: Switch(
        value: toggleValue,
        onChanged: onToggle,
        activeColor: const Color(0xFF2563C8),
      ),
    );
  }
}

class AchievementIcon extends StatelessWidget {
  final IconData icon;
  final Color color;

  const AchievementIcon({Key? key, required this.icon, required this.color}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 26,
      backgroundColor: color.withOpacity(0.12),
      child: Icon(icon, color: color, size: 28, semanticLabel: 'Achievement Icon'),
    );
  }
}
