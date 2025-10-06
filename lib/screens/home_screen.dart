import 'package:flutter/material.dart';
import 'package:mini_job_portal/services/api_service.dart';
import 'package:mini_job_portal/models/job.dart';
import 'package:mini_job_portal/screens/job_detail_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>{
  late Future<List<Job>> _jobs;

  @override
  void initState(){
    super.initState();
    _jobs = ApiService.fetchJobs();
  }

  Future<void> _logout() async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('loggedIn', false);
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job List'),
        actions: [
          IconButton(icon: const Icon(Icons.save), onPressed: ()=> Navigator.pushNamed(context, '/saved')),
          IconButton(icon: const Icon(Icons.person), onPressed: ()=> Navigator.pushNamed(context, '/profile')),
          IconButton(icon: const Icon(Icons.logout), onPressed: _logout),
        ],
      ),
      body: FutureBuilder<List<Job>>(
        future: _jobs,
        builder: (context, snap){
          if(snap.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
          if(snap.hasError) return Center(child: Text('Error: \${snap.error}'));
          final jobs = snap.data ?? [];
          return ListView.builder(
            itemCount: jobs.length,
            itemBuilder: (context, idx){
              final job = jobs[idx];
              return Card(
                child: ListTile(
                  title: Text(job.title),
                  subtitle: Text(job.company ?? 'Company'),
                  trailing: Text('\$${job.salary ?? 'N/A'}'),
                  onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (_)=> JobDetailScreen(job: job))),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
