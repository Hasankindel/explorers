import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:explorersdials1/Help & Support/helpsupport.dart';
import '../Privacy  Policy/PrivacyPolicy.dart';
import '../Signup and Login/LoginScreen.dart';
import 'package:explorersdials1/MY ORDERS/myorders.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  Future<Map<String, dynamic>?> getUserData() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;

    final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
    return doc.exists ? doc.data() : null;
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: FutureBuilder<Map<String, dynamic>?>(
        future: getUserData(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final user = FirebaseAuth.instance.currentUser;
          final data = snapshot.data!;
          final name = data['name'] ?? 'Guest';
          final email = data['email'] ?? user?.email ?? 'guest@example.com';
          final photo = data['photoURL'] ?? null;

          return ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: Colors.deepOrange),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: photo != null
                          ? NetworkImage(photo)
                          : AssetImage("assets/images/exp.png") as ImageProvider,
                    ),
                    SizedBox(height: 10),
                    Text("Welcome, $name", style: TextStyle(color: Colors.white, fontSize: 18)),
                    Text(email, style: TextStyle(color: Colors.white70, fontSize: 14)),
                  ],
                ),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text("Home"),
                onTap: () => Navigator.pushNamed(context, '/home'),
              ),
              ListTile(
                leading: Icon(Icons.shopping_bag),
                title: Text("My Orders"),
                onTap: () => Navigator.push(context,MaterialPageRoute(builder: (context)=>MyOrdersPage()) ),
              ),
              ListTile(
                leading: Icon(Icons.help),
                title: Text("Help & Support"),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context)=>HelpSupportPage())),
              ),
              ListTile(
                leading: Icon(Icons.lock),
                title: Text("Privacy Policy"),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context)=>ExplorersPrivacyPolicyPage())),
              ),
              ListTile(
                leading: Icon(Icons.close),
                title: Text("Logout"),
                onTap: () async {
                  // 1. Sign out from Firebase
                  await FirebaseAuth.instance.signOut();

                  // 2. Clear SharedPreferences
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.clear(); // Clears isLoggedIn, userId, etc.

                  // 3. Navigate to Login Screen
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Loginscreen()),
                  );
                },
              ),

            ],
          );
        },
      ),
    );
  }
}
