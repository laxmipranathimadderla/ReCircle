import 'package:material_ui/material_ui.dart';

class PickupsScreen extends StatefulWidget {
  const PickupsScreen({super.key});
  @override
  State<PickupsScreen> createState() => _PickupsScreenState();
}

class _PickupsScreenState extends State<PickupsScreen> {
  static const green = Color(0xFF399778);
  final form = GlobalKey<FormState>();
  final quantity = TextEditingController();
  final address = TextEditingController();
  String type = 'Construction Waste';
  DateTime? date;
  final pickups = <Map<String, String>>[];
  String format(DateTime d) => '${d.day}/${d.month}/${d.year}';
  @override
  void dispose() {
    quantity.dispose();
    address.dispose();
    super.dispose();
  }
  InputDecoration decoration(String label) => InputDecoration(
    labelText: label,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );
  Widget panel(Widget child) => Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFDDE5DD))),
    child: child,
  );
  void schedule() {
    if (!form.currentState!.validate()) return;
    if (date == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select a pickup date.')));
      return;
    }
    setState(() {
      pickups.insert(0, {'type': type, 'quantity': quantity.text.trim(), 'address': address.text.trim(), 'date': format(date!)});
      quantity.clear();
      address.clear();
      date = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Demo pickup request added.')));
  }
  @override
  Widget build(BuildContext context) {
    final fields = panel(Form(key: form, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      DropdownButtonFormField<String>(initialValue: type, decoration: decoration('Waste type'), items: ['Construction Waste', 'E-Waste', 'Plastic', 'Metal', 'Paper', 'Other'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(), onChanged: (v) { if (v != null) setState(() => type = v); }),
      const SizedBox(height: 16),
      TextFormField(controller: quantity, decoration: decoration('Quantity (kg)'), keyboardType: TextInputType.number, validator: (v) { final n = double.tryParse(v ?? ''); return n == null || !n.isFinite || n <= 0 ? 'Enter a valid quantity' : null; }),
      const SizedBox(height: 16),
      TextFormField(controller: address, decoration: decoration('Pickup address'), maxLines: 2, validator: (v) => (v ?? '').trim().isEmpty ? 'Enter pickup address' : null),
      const SizedBox(height: 16),
      OutlinedButton.icon(onPressed: () async {
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final selected = await showDatePicker(context: context, initialDate: date ?? today, firstDate: today, lastDate: today.add(const Duration(days: 365)));
        if (mounted && selected != null) setState(() => date = selected);
      }, icon: const Icon(Icons.calendar_today), label: Text(date == null ? 'Select preferred date' : format(date!))),
      const SizedBox(height: 20),
      FilledButton(style: FilledButton.styleFrom(backgroundColor: green, foregroundColor: Colors.white, padding: const EdgeInsets.all(16)), onPressed: schedule, child: const Text('Schedule pickup')),
    ])));
    final listing = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Text('Scheduled pickups', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      if (pickups.isEmpty) panel(const Center(child: Text('No pickups scheduled yet.'))),
      ...pickups.map((p) => Padding(padding: const EdgeInsets.only(bottom: 12), child: panel(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(p['type']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text('${p['quantity']} kg'), Text(p['address']!), Text('Preferred date: ${p['date']}'),
        const SizedBox(height: 8), const Text('Demo request â€¢ Not confirmed', style: TextStyle(color: green)),
      ])))),
    ]);
    return Scaffold(backgroundColor: const Color(0xFFF7F8F5), appBar: AppBar(backgroundColor: Colors.white, title: const Text('ReCircle â€¢ Pickups')), body: SingleChildScrollView(padding: const EdgeInsets.all(28), child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1100), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('PICKUP MANAGEMENT', style: TextStyle(color: green, letterSpacing: 2, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8), const Text('Schedule waste pickups', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
      const Text('Make responsible waste recovery easier.', style: TextStyle(color: Colors.grey)),
      const SizedBox(height: 24),
      LayoutBuilder(builder: (context, constraints) => constraints.maxWidth >= 700 ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: fields), const SizedBox(width: 20), Expanded(child: listing)]) : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [fields, const SizedBox(height: 24), listing])),
      const SizedBox(height: 32), const Center(child: Text('ReCircle Â· Yugmora Hackathon Â· Frontend demo', style: TextStyle(color: Colors.grey))),
    ])))));
  }
}
