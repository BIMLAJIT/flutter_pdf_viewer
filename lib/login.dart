import 'package:demo_app/register_screen.dart';
import 'package:flutter/material.dart';

// void main() {
//   runApp(const LoginApp());
// }

class LoginApp extends StatefulWidget {
  const LoginApp({super.key});
  @override
  State<LoginApp> createState() => LoginAppstate();
}

class LoginAppstate extends State<LoginApp> {
  @override
  Widget build(BuildContext context) {
    return  
      
      
      Scaffold(
        // appBar: AppBar(title: Text("Login Page")),
        body:
        
         Center(
          child: Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Logo',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 20),
                Form(
                  child: Flexible(
                    child: Container(
                      // height: 400,
                      // width: 300,
                      padding: EdgeInsets.all(20),
                      // decoration: BoxDecoration(
                      //   color: Colors.grey[200],
                      //   borderRadius: BorderRadius.circular(10),
                      // ),
                    
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Welcome",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "enter your details below",
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                    
                          SizedBox(height: 20),
                          TextFormField(
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              labelText: 'Email',
                              hintText: "Enter your email",
                              prefixIcon: Icon(Icons.email),
                              border: OutlineInputBorder(),
                            ),
                            onChanged: (String value) {
                              print(value);
                            },
                            validator: (value) {
                              return value!.isEmpty
                                  ? "Email can't be empty"
                                  : null;
                            },
                          ),
                          SizedBox(height: 20),
                          TextFormField(
                            keyboardType: TextInputType.visiblePassword,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              hintText: "Enter your password",
                              prefixIcon: Icon(Icons.password),
                              border: OutlineInputBorder(),
                            ),
                            onChanged: (String value) {
                              print(value);
                            },
                            validator: (value) {
                              return value!.isEmpty
                                  ? "Email can't be empty"
                                  : null;
                            },
                          ),
                          SizedBox(height: 20),
                          OutlinedButton(
                            onPressed: () {
                              print("Login button pressed");
                            },
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                            ),
                            child: Text("Login"),
                          ),
                          SizedBox(height: 15),
                    
                          Text(
                            "Forgot your password?",
                            style: TextStyle(color: Colors.blue, fontSize: 14),
                          ),
                          TextButton(onPressed: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterScreen()));
                          }, child: Text("Dont have a account ,Register"))
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      
    );
  }
}
