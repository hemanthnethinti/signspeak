import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'user_provider.dart';

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color mainBlue;

  const ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.mainBlue,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [mainBlue.withOpacity(0.1), mainBlue.withOpacity(0.05)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: mainBlue.withOpacity(0.1),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: mainBlue, size: 36, semanticLabel: label),
            SizedBox(height: 10),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: mainBlue,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final Color mainBlue = const Color(0xFF2563C8);
  late AnimationController _controller;
  late Animation<double> _fadeInAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );
    _fadeInAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<UserProvider>(context, listen: false).fetchUserData();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: FadeTransition(
        opacity: _fadeInAnimation,
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Consumer<UserProvider>(
            builder: (context, userProvider, child) {
              if (userProvider.isLoading) {
                return Center(child: CircularProgressIndicator(color: mainBlue));
              }
              if (userProvider.error != null) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(userProvider.error!, style: TextStyle(color: Colors.red)),
                      SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () => userProvider.fetchUserData(),
                        child: Text('Retry'),
                      ),
                    ],
                  ),
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'SignSpeak',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 32,
                          color: Color(0xFF133064),
                          letterSpacing: 0.5,
                        ),
                        semanticsLabel: 'SignSpeak Logo',
                      ),
                      Spacer(),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/profile');
                        },
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Hero(
                              tag: "profileAvatar",
                              child: CircleAvatar(
                                radius: 28,
                                backgroundColor: mainBlue.withOpacity(0.14),
                                child: Icon(Icons.person, size: 36, color: mainBlue),
                              ),
                            ),
                            Positioned(
                              right: 4,
                              top: 4,
                              child: Container(
                                width: 12,
                                height: 12,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  shape: BoxShape.circle,
                                  border: Border.all(width: 2, color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 18),
                  Text(
                    "Hello, ${userProvider.userName} 👋",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: mainBlue,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Ready to bridge the gap?\nChoose how you want to translate today:",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 32),
                  GridView.count(
                    shrinkWrap: true,
                    crossAxisCount: 2,
                    mainAxisSpacing: 22,
                    crossAxisSpacing: 22,
                    childAspectRatio: 1.11,
                    physics: NeverScrollableScrollPhysics(),
                    children: [
                      ActionButton(
                        icon: Icons.camera_alt_rounded,
                        label: 'Sign to Text',
                        mainBlue: mainBlue,
                        onTap: () {
                          Navigator.pushNamed(context, '/sign_to_text');
                        },
                      ),
                      ActionButton(
                        icon: Icons.mic_rounded,
                        label: 'Voice to Sign',
                        mainBlue: mainBlue,
                        onTap: () {
                          Navigator.pushNamed(context, '/voice_to_sign');
                        },
                      ),
                      ActionButton(
                        icon: Icons.text_fields_rounded,
                        label: 'Text to Sign',
                        mainBlue: mainBlue,
                        onTap: () {
                          Navigator.pushNamed(context, '/text_to_sign');
                        },
                      ),
                      ActionButton(
                        icon: Icons.settings,
                        label: 'Sign to Speak',
                        mainBlue: mainBlue,
                        onTap: () {
                          Navigator.pushNamed(context, '/settings');
                        },
                      ),
                    ],
                  ),
                  Spacer(),
                  Center(
                    child: ScaleTransition(
                      scale: Tween<double>(begin: 0.95, end: 1.0).animate(
                        CurvedAnimation(
                          parent: _controller,
                          curve: Interval(0.5, 1.0, curve: Curves.easeOut),
                        ),
                      ),
                      child: ElevatedButton.icon(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text('Choose Translation Mode'),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  ListTile(
                                    title: Text('Sign to Text'),
                                    onTap: () {
                                      Navigator.pop(context);
                                      Navigator.pushNamed(context, '/sign_to_text');
                                    },
                                  ),
                                  ListTile(
                                    title: Text('Voice to Sign'),
                                    onTap: () {
                                      Navigator.pop(context);
                                      Navigator.pushNamed(context, '/voice_to_sign');
                                    },
                                  ),
                                  ListTile(
                                    title: Text('Text to Sign'),
                                    onTap: () {
                                      Navigator.pop(context);
                                      Navigator.pushNamed(context, '/text_to_sign');
                                    },
                                  ),
                                ],
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text('Cancel'),
                                ),
                              ],
                            ),
                          );
                        },
                        icon: Icon(Icons.play_arrow_rounded, size: 26),
                        label: Text(
                          "Start Translation",
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: mainBlue,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(horizontal: 36, vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          elevation: 4,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}