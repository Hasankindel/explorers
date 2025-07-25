import 'Analog Watches.dart';
import 'Chronograph Watches.dart';
import 'Digital Watches.dart';
import 'Leather Strap Watches.dart';
import 'Stainless Steel Watches.dart';

final List<Map<String, String>> categories = [
  {"title": "Analog Watches", "image": "assets/images/analog1.jpg"},
  {"title": "Chronograph Watches", "image": "assets/images/chronograph.jpg"},
  {"title": "Digital Watches", "image": "assets/images/digital1.jpg"},
  {"title": "Leather Strap Watches", "image": "assets/images/leather1.jpg"},
  {"title": "Stainless Steel Watches", "image": "assets/images/stainless s.jpg"},
];

final List<Map<String, dynamic>> CategoriesSwitch = [
  {
    'name': 'Analog Watches',
    'image': 'assets/images/analog1.jpg',
    'screen': AnalogScreen(),
  },
  {
    'name': 'Chronograph',
    'image': 'assets/images/chronograph.jpg',
    'screen': ChronographScreen(),
  },
  {
    'name': 'Category 3',
    'image': 'assets/images/digital1.jpg',
    'screen': DigitalScreen(),
  },
  {
    'name': 'Category 4',
    'image': 'assets/images/leather1.jpg',
    'screen': LeatherStapScreen(),
  },
  {
    'name': 'Category 4',
    'image': 'assets/images/stainless s.jpg',
    'screen': StrainlessScreen(),
  },
];
