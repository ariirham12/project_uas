import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/haircut_model.dart';
import 'haircut_detail.dart';

class HaircutDetail extends StatefulWidget {
  @override
  _HaircutDetailState createState() => _HaircutDetailState();
}

class _HaircutDetailState extends State<HaircutDetail> {
  final Color darkGreen = const Color(0xFF1B3B2F);
  final Color background = const Color(0xFFD6D6D6);

  List<HaircutModel> haircutModels = [];
  List<HaircutModel> filteredHaircuts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchHaircutData();
  }

  Future<void> fetchHaircutData() async {
    try {
      final response = await http.get(Uri.parse('http:localhost:3000/products'));

      if (response.statusCode == 200) {
        // Decode JSON
        final data = json.decode(response.body) as Map<String, dynamic>;
        final productList = data['products'] as List<dynamic>;

        // Ubah ke List<HaircutModel>
        final items = productList
            .map((item) => HaircutModel.fromJson(item as Map<String, dynamic>))
            .toList();

        setState(() {
          haircutModels = items;
          filteredHaircuts = items;
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      print('>> Error during fetch: $e');
      setState(() => isLoading = false);
    }
  }

  void filterSearch(String query) {
    setState(() {
      filteredHaircuts = haircutModels
          .where((model) => model.modelName.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: darkGreen,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Hair Cut', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hair Cut Model',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Cari model rambut...',
                  prefixIcon: Icon(Icons.search, color: darkGreen),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                onChanged: filterSearch,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.6,
                  ),
                  itemCount: filteredHaircuts.length,
                  itemBuilder: (context, index) {
                    final model = filteredHaircuts[index];
                    print('>> Building card: ${model.modelName}');

                    return HaircutModelGridCard(
                      model: model,
                      greenAesthetic: darkGreen,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HaircutModelDetail(haircut: model),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HaircutModelGridCard extends StatelessWidget {
  final HaircutModel model;
  final VoidCallback onTap;
  final Color greenAesthetic;

  const HaircutModelGridCard({
    Key? key,
    required this.model,
    required this.onTap,
    required this.greenAesthetic,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        clipBehavior: Clip.hardEdge,
        color: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: greenAesthetic.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: AspectRatio(
                aspectRatio: 1,
                child: Image.network(
                  model.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    print('>> Image failed to load: $error');
                    return const Icon(Icons.broken_image);
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    model.modelName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: greenAesthetic,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Rp ${model.price.toStringAsFixed(0)}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        model.rating.toString(),
                        style: const TextStyle(fontSize: 17),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}