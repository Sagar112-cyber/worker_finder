import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:worker_finder/features/auth/presentation/addworkscreen.dart';
import 'package:worker_finder/features/auth/presentation/role_selection_screen.dart';

class Workerhomescreen extends StatelessWidget {
  const Workerhomescreen({super.key});

  Future<void> logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    if (!context.mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const RoleSelectionScreen()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Worker Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => logout(context),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Welcome, Worker!'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_)=>AddPostScreen()));
              },
              child: const Text('Add / Edit Profile'),
            ),
          ],
        ),
      ),
    );
  }
}
