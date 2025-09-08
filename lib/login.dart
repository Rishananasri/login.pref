import 'package:flutter/material.dart';
import 'package:pref/home.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login"), backgroundColor: Colors.green),
      backgroundColor: const Color.fromARGB(255, 115, 219, 169),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: namecontroller,
              decoration: InputDecoration(
                labelText: "name",
                border: OutlineInputBorder(),
                fillColor: const Color.fromARGB(255, 222, 251, 234),
                filled: true,
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: emailcontroller,
              decoration: InputDecoration(
                labelText: "email",
                border: OutlineInputBorder(),
                fillColor: const Color.fromARGB(255, 222, 251, 234),
                filled: true,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                String name = namecontroller.text.trim();
                String email = emailcontroller.text.trim();
                if ("$name@gmail.com" == email) {
                  SharedPreferences pref =
                      await SharedPreferences.getInstance();
                  pref.setString("name", name);
                  pref.setString("email", email);
                  pref.setBool("isLoggedIn", true);

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Home()),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("invalied username or email!")),
                  );
                }
              },
              child: Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
