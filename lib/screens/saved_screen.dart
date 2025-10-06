import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mini_job_portal/models/job.dart';
import 'package:mini_job_portal/services/api_service.dart';
import 'job_detail_screen.dart';

class SavedScreen extends StatefulWidget{
  const SavedScreen({super.key});
  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen>{
  List<int> savedIds = [];
  List<Job> jobs = [];
  bool loading = true;

  @override
  void initState(){
    super.initState();
    _loadSaved();
  }

  Future<void> _loadSaved() async{
    final prefs = await SharedPreferences.getInstance();
    final s = prefs.getStringList('saved_jobs') ?? [];
    savedIds = s.map((e)=> int.tryParse(e) ?? 0).toList();
    // Fetch all jobs and filter
    final all = await ApiService.fetchJobs();
    jobs = all.where((j)=> savedIds.contains(j.id)).toList();
    setState(()=> loading = false);
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Jobs')),
      body: loading ? const Center(child: CircularProgressIndicator()) :
      jobs.isEmpty ? const Center(child: Text('No saved jobs')) :
      ListView.builder(
        itemCount: jobs.length,
        itemBuilder: (context, idx){
          final job = jobs[idx];
          return ListTile(
            title: Text(job.title),
            subtitle: Text(job.company ?? ''),
            onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (_)=> JobDetailScreen(job: job))),
          );
        },
      ),
    );
  }
}
