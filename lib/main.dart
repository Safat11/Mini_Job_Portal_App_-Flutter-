import 'package:flutter/material.dart';
import 'package:mini_job_portal/screens/login_screen.dart';
import 'package:mini_job_portal/screens/home_screen.dart';
import 'package:mini_job_portal/screens/saved_screen.dart';
import 'package:mini_job_portal/screens/profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final loggedIn = prefs.getBool('loggedIn') ?? false;
  runApp(MyApp(startLoggedIn: loggedIn));
}

class MyApp extends StatelessWidget {
  final bool startLoggedIn;
  const MyApp({super.key, required this.startLoggedIn});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Job Portal',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: startLoggedIn ? HomeScreen() : LoginScreen(),
      routes: {
        '/home': (_) => HomeScreen(),
        '/saved': (_) => SavedScreen(),
        '/profile': (_) => ProfileScreen(),
        '/login': (_) => LoginScreen(),
      },
    );
  }
}
