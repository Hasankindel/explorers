import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:explorersdials1/Navigation%20Screen/NavigationBar.dart';
import 'package:explorersdials1/Signup%20and%20Login/signup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../google login/google logins.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final AuthService _authService = AuthService();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _loading = false;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  Future<void> _saveUserToPrefs(String uid, String email, String? name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('userId', uid);
    await prefs.setString('userEmail', email);
    await prefs.setString('userName', name ?? 'Guest');
  }
  Future<void> _login() async {
    setState(() => _loading = true);

    final email = _emailController.text.trim().toLowerCase();
    final password = _passwordController.text.trim();

    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = userCredential.user!;
      final name = user.displayName ?? 'Guest';

      await _saveUserToPrefs(user.uid, user.email ?? '', name);

      Fluttertoast.showToast(msg: "Login Successful");

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => NavigationbarScreen()),
      );
    } on FirebaseAuthException catch (e) {
      String message = getFriendlyErrorMessage(e.code);
      print("❌ Firebase error: ${e.code} - ${e.message}");
      Fluttertoast.showToast(msg: message);
    } catch (e) {
      print("❌ UNKNOWN ERROR: $e");
      Fluttertoast.showToast(msg: "Unexpected error occurred.");
    } finally {
      setState(() => _loading = false);
    }
  }

  String getFriendlyErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No user found with this email.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'invalid-email':
        return 'Invalid email address.';
      case 'network-request-failed':
        return 'No internet connection.';
      case 'too-many-requests':
        return 'Too many attempts. Try again later.';
      default:
        return 'Login failed. Please try again.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.deepOrange),
      body: Center(
        child: Container(
          width: 350,
          height: 500,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
          child: Column(
            children: [
              Image.asset("assets/images/exp.png", width: 100, height: 100),
              Text("Login", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
              Text("Enter the credentials to login", style: TextStyle(fontSize: 15)),
              SizedBox(height: 10),

              // Email
              SizedBox(
                width: 250,
                child: TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: "Enter Email",
                    labelText: "Email",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
              SizedBox(height: 10),

              // Password
              SizedBox(
                width: 250,
                child: TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Enter Password",
                    labelText: "Password",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
              SizedBox(height: 15),

              // Login Button
              _loading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(130, 50),
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.red,
                  elevation: 5,
                ),
                onPressed: _login,
                child: Text("Login"),
              ),

              // Google login
              ElevatedButton.icon(
                icon: Icon(Icons.login),
                label: Text("Sign in with Google"),
                onPressed: () async {
                  final user = await _authService.signInWithGoogle();

                  if (user != null) {
                    final userDoc = FirebaseFirestore.instance.collection('users').doc(user.uid);
                    final docSnapshot = await userDoc.get();

                    if (!docSnapshot.exists) {
                      await userDoc.set({
                        'uid': user.uid,
                        'name': user.displayName ?? 'Guest',
                        'email': user.email,
                        'photoURL': user.photoURL,
                        'timestamp': FieldValue.serverTimestamp(),
                      });
                    }
                    await _saveUserToPrefs(user.uid, user.email ?? '', user.displayName);

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => NavigationbarScreen()),
                    );
                  }
                },
              ),

              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account?"),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => SignupScreen()));
                    },
                    child: Text("Sign Up", style: TextStyle(color: Colors.deepOrange)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
