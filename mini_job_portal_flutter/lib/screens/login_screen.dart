import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget{
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>{
  final _formKey = GlobalKey<FormState>();
  final _emailCtl = TextEditingController();
  final _passCtl = TextEditingController();
  bool isLogin = true;

  Future<void> _submit() async{
    if(!_formKey.currentState!.validate()) return;
    final prefs = await SharedPreferences.getInstance();
    if(isLogin){
      // simple local check: compare with stored credentials
      final savedEmail = prefs.getString('email');
      final savedPass = prefs.getString('password');
      if(savedEmail == _emailCtl.text && savedPass == _passCtl.text){
        await prefs.setBool('loggedIn', true);
        Navigator.pushReplacementNamed(context, '/home');
      }else{
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid credentials')));
      }
    }else{
      // Sign up: store locally
      await prefs.setString('email', _emailCtl.text);
      await prefs.setString('password', _passCtl.text);
      await prefs.setBool('loggedIn', true);
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Login / Sign Up')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _emailCtl,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (v)=> v!=null && v.contains('@') ? null : 'Enter valid email',
              ),
              TextFormField(
                controller: _passCtl,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
                validator: (v)=> v!=null && v.length>=4 ? null : 'Min 4 chars',
              ),
              const SizedBox(height:20),
              ElevatedButton(onPressed: _submit, child: Text(isLogin ? 'Login' : 'Sign Up')),
              TextButton(
                onPressed: ()=> setState(()=> isLogin = !isLogin),
                child: Text(isLogin ? 'Create account' : 'Have account? Login'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
