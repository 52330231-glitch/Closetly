import 'package:flutter/material.dart';
import 'closetly/outfit.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> clothes = [];

  List<String> categories = ['All', 'Tops', 'Pants', 'Dresses'];

  String selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F1E6),
      appBar: AppBar(
        title: const Text(
          'Closetly',
          style: TextStyle(
            color: Color(0xFF713B50),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFF7F1E6),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your wardrobe, your style.',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF713B50),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Organize your clothes and create your favorite looks.',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF776B64),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'My Wardrobe',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF493B36),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: categories.map((category) {
                return Padding(
                  padding: const EdgeInsets.only(right: 7),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: selectedCategory == category,
                    selectedColor: const Color(0xFF713B50),
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: selectedCategory == category
                          ? Colors.white
                          : const Color(0xFF713B50),
                    ),
                    onSelected: (value) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
            Expanded(
              child: clothes.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.checkroom,
                            size: 65,
                            color: Color(0xFF713B50),
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Your wardrobe starts here!',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF493B36),
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Add your clothes and start organizing.',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF776B64),
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: clothes.length,
                      itemBuilder: (context, index) {
                        return Card(
                          color: Colors.white,
                          child: ListTile(
                            leading: const Icon(
                              Icons.checkroom,
                              color: Color(0xFF713B50),
                            ),
                            title: Text(clothes[index]),
                          ),
                        );
                      },
                    ),
            ),
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF713B50),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                icon: const Icon(Icons.add),
                label: const Text('Add New Item'),
                onPressed: () {
                  TextEditingController controller =
                      TextEditingController();
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text('Add New Item'),
                        content: TextField(
                          controller: controller,
                          decoration: const InputDecoration(
                            hintText: 'Enter clothing name',
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              if (controller.text.isNotEmpty) {
                                setState(() {
                                  clothes.add(controller.text);
                                });
                              }
                              Navigator.pop(context);
                            },
                            child: const Text('Add'),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Outfit(),
                    ),
                  );
                },
                child: const Text(
                  'Create My Outfit',
                  style: TextStyle(
                    color: Color(0xFF713B50),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}