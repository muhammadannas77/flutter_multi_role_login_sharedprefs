import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_screen.dart';

class StudentScreen extends StatefulWidget {
  const StudentScreen({super.key});

  @override
  State<StudentScreen> createState() => _StudentScreenState();
}

class _StudentScreenState extends State<StudentScreen> {
  String email = '', age = ''; final type = '';
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }

  loadData() async{
    SharedPreferences sp = await SharedPreferences.getInstance();
    email = sp.getString('email') ?? '';
    age = sp.getString('age') ?? '';
   final type = sp.getString('userType') ?? '';
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // automaticallyImplyLeading: true,
        title: Text('Student View'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('STUDENT SCREEN'),
            const SizedBox(height: 20),
            Row(
              children: [
                Text('Email'),
                Text(age.toString()),
              ],
            ),
            const SizedBox(height: 20,),
            Row(
              children: [
                Text('Age'),
                Text(age.toString()),
              ],
            ),
            const SizedBox(height: 20,),
            Row(
              children: [
                Text('User Type'),
                Text(type.toString()),
              ],
            ),
            const SizedBox(height: 20,),
            InkWell(
              onTap: () async{
                SharedPreferences sp = await SharedPreferences.getInstance();
                sp.clear();
                Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
              },
              child: Container(
                height: 50,
                width: double.infinity,
                color: Colors.deepOrange,
                child: Center(
                  child: Text('LogOut'),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
