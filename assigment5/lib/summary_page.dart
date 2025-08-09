import 'package:flutter/material.dart';

class SummaryPage extends StatelessWidget {
  final String name;
  final String city;
  final String age;
  final String nationallity;
  final List<String> hobbies;

  SummaryPage({
    required this.name,
    required this.city,
    required this.age,
    required this.nationallity,
    required this.hobbies,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Summary Page')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Name: $name', style: TextStyle(fontSize: 18)),
            Text('City: $city', style: TextStyle(fontSize: 18)),
            Text('Age: $age', style: TextStyle(fontSize: 18)),
            Text('Nationality: $nationallity', style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            Text(
              'Hobbies:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            if (hobbies.isEmpty)
              Text('No hobbies added', style: TextStyle(color: Colors.grey)),
            if (hobbies.isNotEmpty)
              ...hobbies.map((hobby) => ListTile(
                    leading: Icon(Icons.check),
                    title: Text(hobby),
                  )),
          ],
        ),
      ),
    );
  }
}
