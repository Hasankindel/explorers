import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:explorersdials1/Product%20Description/Product%20Description.dart';
class FirebaseSearchPage extends StatefulWidget {
  const FirebaseSearchPage({super.key});

  @override
  State<FirebaseSearchPage> createState() => _FirebaseSearchPageState();
}

class _FirebaseSearchPageState extends State<FirebaseSearchPage> {
  TextEditingController _searchController = TextEditingController();
  List<DocumentSnapshot> _results = [];
  bool _isLoading = false;

  final List<String> collections = [
    'Stainless_products',
    'TrendingProducts',
    'analogProducts',
    'chronograhProducts',
    'digitalproducts',
    'leatherStrapProducts',
  ];

  Future<void> _searchProducts(String query) async {
    if (query.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
      _results.clear();
    });

    final lowerQuery = query.toLowerCase();
    List<DocumentSnapshot> matchedDocs = [];

    for (String collection in collections) {
      final snapshot = await FirebaseFirestore.instance.collection(collection).get();
      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        final title = (data['title'] ?? '').toString().toLowerCase();
        final desc = (data['description'] ?? '').toString().toLowerCase();

        if (title.contains(lowerQuery) || desc.contains(lowerQuery)) {
          matchedDocs.add(doc);
        }
      }
    }

    setState(() {
      _results = matchedDocs;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search Products")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              onChanged: _searchProducts,
              decoration: InputDecoration(
                hintText: "Search by name or description...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          _isLoading
              ? CircularProgressIndicator()
              : Expanded(
            child: _results.isEmpty
                ? Center(child: Text("No results found"))
                : ListView.builder(
              itemCount: _results.length,
              itemBuilder: (context, index) {
                final data = _results[index].data() as Map<String, dynamic>;
                return ListTile(
                  contentPadding: EdgeInsets.all(8),
                  leading: data['imageUrl'] != null && data['imageUrl'].isNotEmpty
                      ? Image.network(data['imageUrl'][0], width: 60, height: 60, fit: BoxFit.cover)
                      : Icon(Icons.image_not_supported),
                  title: Text(data['title'] ?? 'No title'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['description'] ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4),
                      Text("Rs. ${data['price'] ?? '0'}", style: TextStyle(color: Colors.green)),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDescriptionPage(
                          id: _results[index].id,
                          title: data['title'] ?? '',
                          imageUrl: List<String>.from(data['imageUrl'] ?? []),
                          price: data['price'] is int
                              ? (data['price'] as int).toDouble()
                              : (data['price'] ?? 0.0),
                          description: data['description'] ?? '',
                          stock: data['stock'],
                        ),
                      ),
                    );

                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
