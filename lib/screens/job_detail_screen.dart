import 'package:flutter/material.dart';
import 'package:mini_job_portal/models/job.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class JobDetailScreen extends StatefulWidget{
  final Job job;
  const JobDetailScreen({super.key, required this.job});
  @override
  State<JobDetailScreen> createState() => _JobDetailScreenState();
}

class _JobDetailScreenState extends State<JobDetailScreen>{
  bool _saved = false;

  @override
  void initState(){
    super.initState();
    _checkSaved();
  }

  Future<void> _checkSaved() async{
    final prefs = await SharedPreferences.getInstance();
    final s = prefs.getStringList('saved_jobs') ?? [];
    _saved = s.contains(widget.job.id.toString());
    setState((){});
  }

  Future<void> _toggleSave() async{
    final prefs = await SharedPreferences.getInstance();
    final s = prefs.getStringList('saved_jobs') ?? [];
    final idstr = widget.job.id.toString();
    if(s.contains(idstr)) {
      s.remove(idstr);
    } else {
      s.add(idstr);
    }
    await prefs.setStringList('saved_jobs', s);
    setState(()=> _saved = s.contains(idstr));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_saved ? 'Saved' : 'Removed')));
  }

  @override
  Widget build(BuildContext context){
    final job = widget.job;
    return Scaffold(
      appBar: AppBar(title: Text(job.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(job.company ?? '', style: const TextStyle(fontSize:18, fontWeight: FontWeight.bold)),
            const SizedBox(height:8),
            Text('Location: \${job.location}'),
            const SizedBox(height:8),
            Text('Salary: \${job.salary}'),
            const SizedBox(height:12),
            Expanded(child: SingleChildScrollView(child: Text(job.description ?? 'No description'))),
            ElevatedButton.icon(
              onPressed: _toggleSave,
              icon: Icon(_saved ? Icons.bookmark : Icons.bookmark_border),
              label: Text(_saved ? 'Saved' : 'Apply / Save'),
            )
          ],
        ),
      ),
    );
  }
}
