
import 'package:flutter/material.dart';
import '../client.dart';
import 'package:re_cycle1_client/re_cycle1_client.dart';

class WasteTestScreen extends StatefulWidget {
  const WasteTestScreen({super.key});

  @override
  State<WasteTestScreen> createState() => _WasteTestScreenState();
}

class _WasteTestScreenState extends State<WasteTestScreen> {
  final siteController = TextEditingController();
  final typeController = TextEditingController();
  final quantityController = TextEditingController();
  final unitController = TextEditingController();
  final descriptionController = TextEditingController();

  List<Waste> wastes = [];
  String message = 'Add a waste report or fetch existing reports';
  bool isSaving = false;

  Future<void> fetchWastes() async {
    try {
      final result = await client.waste.getAllWastes();

      setState(() {
        wastes = result;
        message = 'Successfully connected! ${result.length} wastes found.';
      });
    } catch (e) {
      setState(() {
        message = 'Connection failed: $e';
      });
    }
  }

  Future<void> addWaste() async {
    final site = siteController.text.trim();
    final type = typeController.text.trim();
    final quantity = double.tryParse(quantityController.text.trim());
    final unit = unitController.text.trim();

    if (site.isEmpty || type.isEmpty || quantity == null ||
        quantity <= 0 || unit.isEmpty) {
      setState(() {
        message = 'Please enter valid details in all required fields.';
      });
      return;
    }

    setState(() {
      isSaving = true;
    });

    try {
      final waste = Waste(
        siteName: site,
        wasteType: type,
        quantity: quantity,
        unit: unit,
        description: descriptionController.text.trim().isEmpty
            ? null
            : descriptionController.text.trim(),
      );

      await client.waste.createWaste(waste);

      siteController.clear();
      typeController.clear();
      quantityController.clear();
      unitController.clear();
      descriptionController.clear();

      await fetchWastes();

      setState(() {
        message = 'Waste report added successfully!';
      });
    } catch (e) {
      setState(() {
        message = 'Failed to add waste: $e';
      });
    } finally {
      setState(() {
        isSaving = false;
      });
    }
  }

  @override
  void dispose() {
    siteController.dispose();
    typeController.dispose();
    quantityController.dispose();
    unitController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ReCycle Waste Management')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: siteController,
              decoration: const InputDecoration(
                labelText: 'Site Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: typeController,
              decoration: const InputDecoration(
                labelText: 'Waste Type',
                hintText: 'Example: Concrete, Wood, Metal',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: quantityController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Quantity',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: unitController,
              decoration: const InputDecoration(
                labelText: 'Unit',
                hintText: 'Example: kg, ton',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description (Optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: isSaving ? null : addWaste,
              child: Text(isSaving ? 'Saving...' : 'Add Waste Report'),
            ),

            ElevatedButton(
              onPressed: fetchWastes,
              child: const Text('Fetch Waste Reports'),
            ),

            const SizedBox(height: 10),
            Text(message),

            const Divider(),

            const Text(
              'Saved Waste Reports',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: wastes.length,
                itemBuilder: (context, index) {
                  final waste = wastes[index];

                  return ListTile(
                    title: Text(waste.siteName),
                    subtitle: Text(
                      '${waste.wasteType} - ${waste.quantity} ${waste.unit}',
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
