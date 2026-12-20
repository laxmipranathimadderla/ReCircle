import 'package:material_ui/material_ui.dart';

class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});
  @override
  State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  static const green = Color(0xFF399778);
  static final listings = <Map<String, String>>[];
  final formKey = GlobalKey<FormState>();
  final material = TextEditingController();
  final quantity = TextEditingController();
  final price = TextEditingController();
  final location = TextEditingController();
  String offer = 'Sell';
  String filter = 'All';

  @override
  void dispose() {
    for (final c in [material, quantity, price, location]) { c.dispose(); }
    super.dispose();
  }

  Widget field(String label, TextEditingController controller, String hint, {bool required = true}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(labelText: label, hintText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
        validator: (v) => required && (v == null || v.trim().isEmpty) ? 'Enter $label' : null,
      ),
    );
  }

  void addListing() {
    if (!formKey.currentState!.validate()) return;
    setState(() {
      listings.insert(0, {'material': material.text.trim(), 'quantity': quantity.text.trim(),
        'price': offer == 'Sell' ? price.text.trim() : '', 'location': location.text.trim(), 'offer': offer});
      filter = 'All';
      for (final c in [material, quantity, price, location]) { c.clear(); }
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Material listed in demo marketplace.')));
  }

  @override
  Widget build(BuildContext context) {
    final visible = listings.where((item) => filter == 'All' || item['offer'] == filter);
    final editor = Card(
      color: Colors.white,
      child: Padding(padding: const EdgeInsets.all(24), child: Form(key: formKey,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          field('Material', material, 'e.g. 40 used bricks'),
          DropdownButtonFormField<String>(initialValue: offer,
            decoration: InputDecoration(labelText: 'Offer type', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
            items: ['Sell', 'Exchange', 'Donate'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
            onChanged: (v) => setState(() => offer = v!)),
          const SizedBox(height: 14),
          field('Quantity', quantity, 'e.g. 40 pcs'),
          if (offer == 'Sell') field('Price (if selling)', price, 'Optional', required: false),
          field('Location', location, 'Enter area / city'),
          Align(alignment: Alignment.centerLeft, child: FilledButton(
            style: FilledButton.styleFrom(backgroundColor: green), onPressed: addListing, child: const Text('List material'))),
        ]),
      )),
    );
    final results = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Wrap(spacing: 8, runSpacing: 8, children: ['All', 'Sell', 'Exchange', 'Donate'].map((v) => ChoiceChip(
        label: Text(v), selected: filter == v, selectedColor: green,
        labelStyle: TextStyle(color: filter == v ? Colors.white : Colors.black87),
        onSelected: (_) => setState(() => filter = v))).toList()),
      const SizedBox(height: 16),
      if (visible.isEmpty) Container(padding: const EdgeInsets.all(32), decoration: BoxDecoration(
        border: Border.all(color: Colors.black12), borderRadius: BorderRadius.circular(16)),
        child: const Center(child: Text('Nothing listed yet.'))),
      ...visible.map((item) => Card(color: Colors.white, child: ListTile(
        leading: const Icon(Icons.recycling, color: green),
        title: Text(item['material']!),
        subtitle: Text('${item['quantity']} â€¢ ${item['location']}\n${item['offer']}${item['price']!.isEmpty ? '' : ' â€¢ â‚¹${item['price']}'}'),
        isThreeLine: true))),
    ]);
    return Scaffold(backgroundColor: const Color(0xFFF8F9F4),
      appBar: AppBar(backgroundColor: Colors.white, title: const Text('ReCircle | Marketplace')),
      body: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Center(child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1100), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('MODULE 3', style: TextStyle(color: green, letterSpacing: 2, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text('Reuse & sell marketplace', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
          const Text('Give materials a second life.', style: TextStyle(color: Colors.grey, fontSize: 16)),
          const SizedBox(height: 24),
          LayoutBuilder(builder: (context, constraints) => constraints.maxWidth >= 720
            ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: editor), const SizedBox(width: 24), Expanded(child: results)])
            : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [editor, const SizedBox(height: 24), results])),
          const SizedBox(height: 40),
          const Center(child: Text('ReCircle Â· Yugmora Hackathon Â· Problem Statement 4 Â· In-memory demo', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey))),
        ]),
      ))),
    );
  }
}
