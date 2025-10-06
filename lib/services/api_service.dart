import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mini_job_portal/models/job.dart';

class ApiService{
  static Future<List<Job>> fetchJobs() async{
    final url = Uri.parse('https://dummyjson.com/products'); // placeholder
    final resp = await http.get(url);
    if(resp.statusCode == 200){
      final j = json.decode(resp.body);
      final list = (j['products'] as List).map((e)=> Job.fromJson(e)).toList();
      return list;
    }else{
      throw Exception('Failed to load jobs');
    }
  }
}
