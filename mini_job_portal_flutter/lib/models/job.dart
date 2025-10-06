class Job{
  final int id;
  final String title;
  final String? company;
  final String? location;
  final String? salary;
  final String? description;

  Job({required this.id, required this.title, this.company, this.location, this.salary, this.description});

  factory Job.fromJson(Map<String,dynamic> j){
    return Job(
      id: j['id'] ?? 0,
      title: j['title']?.toString() ?? 'No title',
      company: j['brand']?.toString() ?? 'Company',
      location: j['category']?.toString() ?? 'Location',
      salary: j['price']?.toString(),
      description: j['description']?.toString() ?? '',
    );
  }

  Map<String,dynamic> toJson() => {
    'id': id,
    'title': title,
    'company': company,
    'location': location,
    'salary': salary,
    'description': description,
  };
}
