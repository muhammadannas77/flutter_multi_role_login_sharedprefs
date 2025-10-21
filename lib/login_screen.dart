import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled2/home_screen_1.dart';
import 'package:untitled2/student_screen.dart';
import 'package:untitled2/teacher_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final ageController = TextEditingController();

  String selectedUserType = 'Student';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sign Up'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20,),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextFormField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: 'Email',
              ),
            ),
            const SizedBox(height: 20,),
            TextFormField(
              controller: passwordController,
              decoration: InputDecoration(
                hintText: 'Password',
              ),
            ),
            const SizedBox(height: 20,),
            TextFormField(
              controller: ageController,
              decoration: InputDecoration(
                hintText: 'age',
              ),
            ),
            const SizedBox(height: 20),

            DropdownButton<String>(
              value: selectedUserType,
              items: ['Teacher', 'Student', 'Admin'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  selectedUserType = newValue!;
                });
              },
            ),
            const SizedBox(height: 20,),
            InkWell(
                onTap: () async {
                  SharedPreferences sp = await SharedPreferences.getInstance();

                  sp.setString('email', emailController.text);
                  sp.setString('password', passwordController.text);
                  sp.setString('age', ageController.text);
                  sp.setString('userType', selectedUserType);
                  sp.setBool('isLogin', true);

                  if (selectedUserType == 'Teacher') {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (context) => TeacherScreen()));
                  } else if (selectedUserType == 'Student') {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (context) => StudentScreen()));
                  } else {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (context) => HomeScreen1()));
                  }
                },
              child: Container(
                height: 50,
                width: double.infinity,
                color: Colors.deepOrange,
                child: Center(
                  child: Text('Sign Up'),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }


}

// Practise

// Future<void> muhAnnas() async{
//   await Future.delayed(Duration(seconds: 4));
//   print('delayed');
// }

// muhAnnas();
// SharedPreferences sp = await SharedPreferences.getInstance();
// sp.setString('name', 'Annas');
// sp.setInt('age', 21);
// sp.setBool('isLogin', true);
//
// print(sp.getString('name'));
// print(sp.getInt('age'));
// print(sp.getBool('isLogin').toString());
//
// sp.remove('name');
//
// print(sp.getString('name'));