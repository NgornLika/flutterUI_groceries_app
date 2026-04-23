import 'package:flutter/material.dart';

class FiltersView extends StatefulWidget {
  const FiltersView({super.key});

  @override
  _FiltersViewState createState() => _FiltersViewState();
}

class _FiltersViewState extends State<FiltersView> {
  Map<String, bool> categories = {
    "Eggs": true,
    "Noodles & Pasta": false,
    "Chips & Crisps": false,
    "Fast Food": false,
  };

  Map<String, bool> brands = {
    "Individual Collection": false,
    "Cocola": true,
    "Ifad": false,
    "Kazi Farmas": false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text(
            "Filters",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              children: [
                const Text("Categories", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ...categories.keys.map((key) => CheckboxListTile(
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    key,
                    style: TextStyle(color: categories[key]! ? Colors.green : Colors.black),
                  ),
                  value: categories[key],
                  activeColor: Colors.green,
                  onChanged: (value) {
                    setState(() {
                      categories[key] = value!;
                    });
                  },
                )),
                const SizedBox(height: 10),
                const Text("Brand", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ...brands.keys.map((key) => CheckboxListTile(
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    key,
                    style: TextStyle(color: brands[key]! ? Colors.green : Colors.black),
                  ),
                  value: brands[key],
                  activeColor: Colors.green,
                  onChanged: (value) {
                    setState(() {
                      brands[key] = value!;
                    });
                  },
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
