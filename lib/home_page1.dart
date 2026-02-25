import 'package:demo_app/user_details.dart';
import 'package:demo_app/user_model.dart';
import 'package:flutter/material.dart';
import 'api_service.dart';
import 'post_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("API Data")),
      body: FutureBuilder<List<User>>(
        future: ApiService.fetchUsers(),
        builder: (context, snapshot) {
          
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final users = snapshot.data!;

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal:   8.0),
                child: Card(
                  child: ListTile(
                    onTap: () {
                     Navigator.push( context, MaterialPageRoute( builder: (context) => UserDetailPage(user: users[index]),),
                    );
                     },
                    title: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(users[index].firstName ?? 'Unknown'),
                       Text("${users[index].age ?? 0}")
                      ],
                    ),
                    trailing:Text("${users[index].birthDate ?? ""}") ,
                    // subtitle:  Text("${users[index].age ?? 0}"),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}