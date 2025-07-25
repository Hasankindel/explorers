import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:explorersdials1/Profile%20Screenn/Profile%20edit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
class Profilescreen extends StatefulWidget {
  const Profilescreen({super.key});

  @override
  State<Profilescreen> createState() => _ProfilescreenState();
}

class _ProfilescreenState extends State<Profilescreen> {
  final _emailController = TextEditingController();
  final _Username= TextEditingController();
  final _Address= TextEditingController();
  final _PhoneNumber= TextEditingController();
  final _city = TextEditingController();
  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      if (doc.exists) {
        final data = doc.data()!;
        _Username.text = data['name'] ?? '';
        _emailController.text = data['email'] ?? '';
        _Address.text = data['address'] ?? '';
        _PhoneNumber.text = data['contact'] ?? '';
        _city.text = data['city'] ?? '';

      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 60),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40, // size of the circle
                  backgroundImage: AssetImage('assets/images/la.jpg'),
                ),

                GestureDetector(onTap:(){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Profileedit()));
                },child: Text("Edit Your Profile")),

                SizedBox(height: 20,),

                Container(
                  child: Column(
                    children: [
                      SizedBox(
                        width: 300,
                        height: 50,

                        // Your Full Namea

                        child: TextField(
                         controller: _Username,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            hintText: "Your Full Name",
                            labelText: "User Name",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20,),


                      // User Email field
                      SizedBox(
                        width: 300,
                        height: 50,
                        child: TextField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            hintText: "Your Email",
                            labelText: "Email",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20,),

                      SizedBox(
                        width: 300,
                        height: 50,

                        child: TextField(
                          controller: _PhoneNumber,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            hintText: "Your Contact Number",
                            labelText: "Contact",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20,),

                    //  Street Address of user

                      SizedBox(
                        width: 300,
                        height: 50,

                        child: TextField(
                                 controller: _Address,
                          keyboardType: TextInputType.streetAddress,
                          decoration: InputDecoration(
                            hintText: "Your Address",
                            labelText: "Address",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20,),

                      //  Street Address of user

                      SizedBox(
                        width: 300,
                        height: 50,

                        child: TextField(
                          controller: _city,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            hintText: "Your City",
                            labelText: "City",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                )

              ],
            ),
          ),
        ],
      )
    );
  }
}

