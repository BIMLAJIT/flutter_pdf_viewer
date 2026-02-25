import 'package:flutter/material.dart';
import 'user_model.dart';

class UserDetailPage extends StatefulWidget {
  final User user;

  const UserDetailPage({super.key, required this.user});

  @override
  State<UserDetailPage> createState() => _UserDetailPageState();
}

class _UserDetailPageState extends State<UserDetailPage> {
  bool showMore = false;

  @override
  Widget build(BuildContext context) {
    final user = widget.user;

    return Scaffold(
      appBar: AppBar(title: Text(user.firstName ?? "User")),
      body: SingleChildScrollView(
        child: Center(
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            // margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
          
                  Text(
                    "${user.firstName ?? ''} ${user.lastName ?? ''}",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          
                  const SizedBox(height: 10),
          
                  /// BASIC INFO
                  Text("Age: ${user.age ?? ''}"),
                  Text("Email: ${user.email ?? ''}"),
                  Text("Phone: ${user.phone ?? ''}"),
          
                  const SizedBox(height: 10),
          
                 
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        showMore = !showMore;
                      });
                    },
                    child: Text(
                      showMore ? "Show Less" : "Show More",
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
          
                  
                  if (showMore) ...[
                    const SizedBox(height: 15),
                    const Divider(),
          
                    Text("City: ${user.address?.city ?? 'Not Available'}"),
                    Text("State: ${user.address?.state ?? 'Not Available'}"),
                    Text("Country: ${user.address?.country ?? 'Not Available'}"),
                    Text("Gender: ${user.gender ?? ''}"),
                    Text("Blood Group: ${user.bloodGroup ?? ''}"),
                    Text("University: ${user.university ?? ''}"),
                  ]
          
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
