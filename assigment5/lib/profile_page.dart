import 'package:assigment5/summary_page.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController userCityController = TextEditingController();
  TextEditingController userAgeController = TextEditingController();
  TextEditingController userNationallityController = TextEditingController();

  // push the hobby to a list
  List<String> hobbies = [];

  // Controller for adding hobbies
  TextEditingController hobbyController = TextEditingController();

  void addHobby() {
    final hobby = hobbyController.text.trim();
    if (hobby.isNotEmpty) {
      setState(() {
        hobbies.add(hobby);
      });
      hobbyController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile Page')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(labelText: 'The user name'),
                controller: userNameController,
              ),
              TextField(
                decoration: InputDecoration(labelText: 'The user city'),
                controller: userCityController,
              ),
              TextField(
                decoration: InputDecoration(labelText: 'The user age'),
                keyboardType: TextInputType.number,
                controller: userAgeController,
              ),
              TextField(
                decoration: InputDecoration(labelText: 'The user nationality'),
                controller: userNationallityController,
              ),

              SizedBox(height: 20),

              // Text field + button to add hobbies
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: hobbyController,
                      decoration: InputDecoration(
                        labelText: 'Enter a hobby',
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: addHobby,
                    child: Text('Add'),
                  ),
                ],
              ),

              SizedBox(height: 10),

              // Show the list of hobbies
              Wrap(
                spacing: 8,
                children: hobbies
                    .map((hobby) => Chip(
                          label: Text(hobby),
                          deleteIcon: Icon(Icons.close),
                          onDeleted: () {
                            setState(() {
                              hobbies.remove(hobby);
                            });
                          },
                        ))
                    .toList(),
              ),

              SizedBox(height: 50),

              ElevatedButton(
                child: Text('Save'),
                onPressed: () {
                  final userName = userNameController.text.trim();
                  final userCity = userCityController.text.trim();
                  final userAge = userAgeController.text.trim();
                  final userNationallity =
                      userNationallityController.text.trim();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SummaryPage(
                        name: userName,
                        city: userCity,
                        age: userAge,
                        nationallity: userNationallity,
                        hobbies: hobbies, // Pass actual hobbies
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
