import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:worker_finder/features/auth/presentation/loginscreen.dart';
import 'package:worker_finder/features/auth/presentation/roleprovide.dart';
import 'package:worker_finder/features/auth/presentation/signupscreen.dart';

import '../../../core/utils/userrole.dart';

class RoleSelectionScreen extends ConsumerStatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  ConsumerState<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends ConsumerState<RoleSelectionScreen> {
  late bool isworker;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: ElevatedButton(onPressed: (){
            ref.read(userRoleProvider.notifier).state=UserRole.worker;
            Navigator.push(context, MaterialPageRoute(builder: (_)=>Signupscreen(isworker:true)));
          }, child: Text('SignUp as a worker'))),
          SizedBox(height: 10),
          Center(child: ElevatedButton(onPressed: (){
            ref.read(userRoleProvider.notifier).state=UserRole.client;
            Navigator.push(context, MaterialPageRoute(builder: (_)=>Signupscreen(isworker:false)));
          }, child: Text('Signup as user')))
        ],
      ),
    );
  }
}
