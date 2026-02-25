import 'dart:convert';
import 'package:demo_app/user_model.dart';
import 'package:http/http.dart' as http;
import 'post_model.dart';

class ApiService {
  

  static Future<List<Post>> fetchPosts() async {
     const url = "https://jsonplaceholder.typicode.com/posts";
    print(" api call started ");
    final response = await http.get(Uri.parse(url ),  headers: {
    "User-Agent": "Mozilla/5.0",
    "Accept": "application/json",
    "Connection": "keep-alive",
  },);

    if (response.statusCode == 200) {
      print(" status code   ${response.statusCode}");
      print(" status body  ${response.body}");
      List jsonData = jsonDecode(response.body);
      print("jsonData :::: $jsonData");
      return jsonData.map((e) => Post.fromJson(e)).toList();
    } else {
      print(response.body);
        print(" status code else block   ${response.statusCode}");
      throw Exception("Failed to load data");
    }
  }


  static Future<List<User>> fetchUsers() async {
     const url = "https://dummyjson.com/users";
    print(" api call started ");
    final response = await http.get(Uri.parse(url ),  headers: {
    "User-Agent": "Mozilla/5.0",
    "Accept": "application/json",
    "Connection": "keep-alive",
  },);

    if (response.statusCode == 200) {
      print(" status code   ${response.statusCode}");
      print(" status body  ${response.body}");
      var data = jsonDecode(response.body);
      List jsonData = data["users"];
      print("jsonData :::: $jsonData");
      return jsonData.map((e) => User.fromJson(e)).toList();
    } else {
      print(response.body);
        print(" status code else block   ${response.statusCode}");
      throw Exception("Failed to load data");
    }
  }
}