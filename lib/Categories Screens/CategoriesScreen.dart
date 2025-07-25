import 'package:explorersdials1/Categories%20Screens/Analog%20Watches.dart';
import 'package:explorersdials1/Categories%20Screens/Chronograph%20Watches.dart';
import 'package:explorersdials1/Categories%20Screens/Digital%20Watches.dart';
import 'package:explorersdials1/Categories%20Screens/Leather%20Strap%20Watches.dart';
import 'package:explorersdials1/Categories%20Screens/Stainless%20Steel%20Watches.dart';
import 'package:flutter/material.dart';
import 'package:explorersdials1/Categories Screens/Categories List.dart';

class Categoriesscreen extends StatefulWidget {
  @override
  State<Categoriesscreen> createState() => _CategoriesscreenState();
}

class _CategoriesscreenState extends State<Categoriesscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Shop by Category")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.9, // taller tile to fit name under image
          ),
          itemBuilder: (context, index) {
            return Column(
               children: [
                 GestureDetector(
                   onTap:(){
    String category = categories[index]['title']!;
    if (category == "Analog Watches") {
    Navigator.push(context, MaterialPageRoute(builder: (_) => AnalogScreen()));
    } else if (category == "Chronograph Watches") {
    Navigator.push(context, MaterialPageRoute(builder: (_) => ChronographScreen()));
    } else if (category == "Digital Watches") {
    Navigator.push(context, MaterialPageRoute(builder: (_) => DigitalScreen()));
    }
    else if (category == "Leather Strap Watches") {
    Navigator.push(context, MaterialPageRoute(builder: (_) => LeatherStapScreen()));
    }
    else if (category == "Stainless Steel Watches")
        {
    Navigator.push(context, MaterialPageRoute(builder: (_) => StrainlessScreen()));
    }
    else {
    // Default or unknown category
    ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text("Page not available")),
    );
    }},

                   child: Container(
    width: double.infinity,
    height: 150,
    decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(10),
    image: DecorationImage(image: AssetImage(categories[index]['image']!),fit: BoxFit.cover),


    boxShadow: [
      BoxShadow(color: Colors.black12, blurRadius: 4),
    ],

    ),
    ),
    ),


    SizedBox(height: 10,),


    Container(
    width: double.infinity,
    height: 30,
    child: Text(
    categories[index]['title']!,
    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600,),
    textAlign: TextAlign.center,
    ),),

    ],
            );
          },
        ),
      ),
    );
  }
}