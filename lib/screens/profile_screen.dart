import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget{
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>{
  String? email;
  int savedCount = 0;

  @override
  void initState(){
    super.initState();
    _load();
  }

  Future<void> _load() async{
    final prefs = await SharedPreferences.getInstance();
    email = prefs.getString('email') ?? 'user@example.com';
    final s = prefs.getStringList('saved_jobs') ?? [];
    savedCount = s.length;
    setState((){});
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(radius:40, child: Icon(Icons.person,size:40)),
            const SizedBox(height:8),
            Text(email ?? ''),
            const SizedBox(height:8),
            Text('Total Saved Jobs: \$savedCount'),
          ],
        ),
      ),
    );
  }
}
