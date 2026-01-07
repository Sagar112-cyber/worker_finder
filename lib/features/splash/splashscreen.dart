import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:worker_finder/features/auth/presentation/homescreen.dart';
import 'package:worker_finder/features/auth/presentation/role_selection_screen.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    await Future.delayed(const Duration(seconds: 5));

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _goToRoleSelection();
      return;
    }

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    final role = doc.data()?['role'];
    final bool isworker = role == 'worker';

    if (!mounted) return;
    _goToHome(isworker);
  }

  void _goToHome(bool isworker) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomeScreen(),
      ),
    );
  }

  void _goToRoleSelection() {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const RoleSelectionScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/findworker.png'),
            ),
            SizedBox(height: 10),
            Text(
              'Find the workers',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
