import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:worker_finder/features/auth/presentation/role_selection_screen.dart';
import 'package:worker_finder/features/auth/presentation/userhomescreen.dart';
import 'package:worker_finder/features/auth/presentation/workerhomescreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    navigateAccordingToRole();
  }

  Future<void> navigateAccordingToRole() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        // No user logged in, send to RoleSelectionScreen
        if (!mounted) return;
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (_) => const RoleSelectionScreen()));
        return;
      }

      final uid = user.uid;
      final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (!mounted) return;

      final role = doc.data()?['role'];

      if (role == 'worker') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const Workerhomescreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const Userhomescreen()),
        );
      }
    } catch (e) {
      // Handle errors, maybe show a message or logout user
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error determining role: $e')),
      );
      // Optionally logout user or navigate to login
      await FirebaseAuth.instance.signOut();
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (_) => const RoleSelectionScreen()));
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false; // In case you want to show UI before navigation
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Simple loading screen while role is checked and navigation happens
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator()
            : const Text('Redirecting...'),
      ),
    );
  }
}
