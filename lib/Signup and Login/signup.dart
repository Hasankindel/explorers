import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'LoginScreen.dart';

class SignupScreen extends StatefulWidget {
  @override
  _SignupScreenState createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _Username= TextEditingController();
  final _Address= TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  Future<void> _registerUser() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      UserCredential userCredential =  await _auth.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      // 2. Get UID
      String uid = userCredential.user!.uid;

      // 3. Store data in Firestore
      await _firestore.collection('users').doc(uid).set({
        'name': _Username.text.trim(),
        'email': _emailController.text.trim(),
        'address': _Address.text.trim(),
        'contact': '', // Add this
        'city': '',    // And this

        'createdAt': FieldValue.serverTimestamp(),
      });

      Fluttertoast.showToast(msg: "Signup successful!");
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => Loginscreen()),
            (route) => false, // remove all previous routes
      );    } on FirebaseAuthException catch (e) {
      Fluttertoast.showToast(msg: e.message ?? "Signup failed");
    } catch (e) {
      Fluttertoast.showToast(msg: "Something went wrong");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Signup"), automaticallyImplyLeading: false,backgroundColor: Colors.deepOrange

      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Center(child: Container(width: 100,height: 100, decoration: BoxDecoration(image: DecorationImage(image:  AssetImage("assets/images/exp.png"),fit: BoxFit.contain),))),
              Center(child: Container(child: Text("SignUp",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),)),
              SizedBox(height: 6,),
              Center(child: Container(child: Text("Let's create your account"),)),

              SizedBox(height: 40),
              SizedBox(
                width: 300,
                child: TextFormField(
                  controller: _Username,
                  decoration: InputDecoration(
                    hintText: "Enter Full Name",
                    labelText: "Full Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: 300,
                child: TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    hintText: "Enter Email",
                    labelText: "Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (val) =>
                  val == null || !val.contains("@") ? "Enter a valid email" : null,
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: 300,
                child: TextFormField(
                  controller: _Address,
                  decoration: InputDecoration(
                    hintText: "Enter your Address",
                    labelText: "Address",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: 300,
                child: TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Enter Password",
                    labelText: "Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (val) =>
                  val == null || val.length < 6 ? "Min 6 characters" : null,
                ),
              ),
              SizedBox(height: 20),
              _isLoading
                  ? Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(130, 50),
                  foregroundColor: Colors.white, backgroundColor: Colors.red, // text color
                  elevation: 5,
                ),
                onPressed: _registerUser,
                child: Text("Sign Up",),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
