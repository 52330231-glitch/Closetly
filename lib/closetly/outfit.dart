import 'package:flutter/material.dart';

class Outfit extends StatefulWidget {
  const Outfit({super.key});

  @override
  State<Outfit> createState() => _OutfitState();
}

class _OutfitState extends State<Outfit> {
  List<String> outfitItems = ['Top', 'Bottom', 'Shoes'];

  String selectedStyle = 'Casual';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F1E6),
      appBar: AppBar(
        title: const Text(
          'My Outfit',
          style: TextStyle(
            color: Color(0xFF713B50),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFF7F1E6),
        foregroundColor: const Color(0xFF713B50),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Create Your Outfit',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF713B50),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Mix your favorite pieces and create your style.',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF776B64),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Choose Your Style',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF493B36),
              ),
            ),
            const SizedBox(height: 12),
            DropdownMenu<String>(
              initialSelection: selectedStyle,
              onSelected: (value) {
                setState(() {
                  selectedStyle = value!;
                });
              },
              dropdownMenuEntries: [
                'Casual',
                'Formal',
                'Sporty',
                'Elegant',
              ].map((style) {
                return DropdownMenuEntry(
                  value: style,
                  label: style,
                );
              }).toList(),
            ),
            const SizedBox(height: 25),
            const Text(
              'Your Combination',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF493B36),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: outfitItems.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.white,
                    child: ListTile(
                      leading: const Icon(
                        Icons.checkroom,
                        color: Color(0xFF713B50),
                      ),
                      title: Text(outfitItems[index]),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF713B50),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Back to My Closet'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}