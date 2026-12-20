
import 'package:material_ui/material_ui.dart';
import 'package:re_cycle1_client/re_cycle1_client.dart' as backend;

const _green = Color(0xFF23845A);
const _sage = Color(0xFFDDEBDD);

class ConnectedModule extends StatefulWidget {
  final backend.Client client;
  final String kind;

  const ConnectedModule({
    super.key,
    required this.client,
    required this.kind,
  });

  @override
  State<ConnectedModule> createState() => _ConnectedModuleState();
}

class _ConnectedModuleState extends State<ConnectedModule> {
  final form = GlobalKey<FormState>();

  final title = TextEditingController();
  final qty = TextEditingController();
  final location = TextEditingController();
  final details = TextEditingController();
  final price = TextEditingController();

  final pm25 = TextEditingController();
  final pm10 = TextEditingController();
  final temperature = TextEditingController();
  final humidity = TextEditingController();

  DateTime? date;
  late String option;
  String filter = 'All';
  bool saving = false;

  late Future<List<backend.Waste>> wastes;
  late Future<List<backend.Marketplace>> listings;
  late Future<List<backend.DustReading>> readings;

  bool get market => widget.kind == 'marketplace';
  bool get pickup => widget.kind == 'pickup';
  bool get hotspot => widget.kind == 'hotspot';

  List<String> get options => market
      ? ['Sell', 'Exchange', 'Donate']
      : pickup
          ? [
              'Construction Waste',
              'E-Waste',
              'Plastic',
              'Metal',
              'Paper',
              'Other',
            ]
          : ['Low', 'Medium', 'High'];

  @override
  void initState() {
    super.initState();
    option = options.first;
    refreshData();
  }

  void refreshData() {
    wastes = widget.client.waste.getAllWastes();
    listings = widget.client.marketplace.getAvailableListings();
    readings = widget.client.dustReading.getAllReadings();
  }

  void refresh() {
    setState(refreshData);
  }

  @override
  void dispose() {
    for (final c in [
      title,
      qty,
      location,
      details,
      price,
      pm25,
      pm10,
      temperature,
      humidity,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String formatDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Widget field(
    String label,
    TextEditingController controller, {
    bool required = true,
    int maxLength = 250,
    int lines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        maxLines: lines,
        maxLength: maxLength,
        enabled: !saving,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          counterText: '',
        ),
        validator: validator ??
            ((v) => required && (v ?? '').trim().isEmpty
                ? 'Enter $label'
                : null),
      ),
    );
  }

  String? positiveNumberValidator(String? value) {
    final n = double.tryParse(value ?? '');
    if (n == null || !n.isFinite || n < 0) {
      return 'Enter a valid number';
    }
    return null;
  }

  Future<void> saveEntry() async {
    if (saving || !form.currentState!.validate()) return;

    if (pickup && date == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Select a preferred pickup date.')),
      );
      return;
    }

    setState(() => saving = true);

    try {
      if (market) {
        await saveMarketplace();
      } else if (pickup) {
        await savePickup();
      } else {
        await saveHotspot();
      }

      if (!mounted) return;

      clearFields();

      setState(() {
        date = null;
        filter = 'All';
        refreshData();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: _green,
          content: Text('Successfully saved to database!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Save failed: $e')),
      );
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  Future<void> saveMarketplace() async {
    final quantity = double.parse(qty.text.trim());

    final enteredPrice = price.text.trim().isEmpty
        ? 0.0
        : double.parse(price.text.trim());

    final waste = await widget.client.waste.createWaste(
      backend.Waste(
        siteName: location.text.trim(),
        wasteType: title.text.trim(),
        quantity: quantity,
        unit: 'kg',
        description: ': ${details.text.trim()}',
        status: 'listed',
      ),
    );

    if (waste.id == null) {
      throw Exception('Waste record ID was not returned.');
    }

    await widget.client.marketplace.createListing(
      backend.Marketplace(
        wasteId: waste.id!,
        sellerId: 'demo-user',
        price: enteredPrice,
        description: ': ${details.text.trim()}',
      ),
    );
  }

  Future<void> savePickup() async {
    await widget.client.waste.createWaste(
      backend.Waste(
        siteName: location.text.trim(),
        wasteType: option,
        quantity: double.parse(qty.text.trim()),
        unit: 'kg',
        description:
            'Preferred pickup date: ${formatDate(date!)}. ${details.text.trim()}',
        status: 'pickup_requested',
      ),
    );
  }

  Future<void> saveHotspot() async {
    await widget.client.dustReading.addReading(
      backend.DustReading(
        siteName: location.text.trim(),
        pm25: double.parse(pm25.text.trim()),
        pm10: double.parse(pm10.text.trim()),
        temperature: double.parse(temperature.text.trim()),
        humidity: double.parse(humidity.text.trim()),
        airQualityStatus: option,
      ),
    );
  }

  void clearFields() {
    for (final c in [
      title,
      qty,
      location,
      details,
      price,
      pm25,
      pm10,
      temperature,
      humidity,
    ]) {
      c.clear();
    }
  }

  Widget panel(Widget child) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black12),
      ),
      child: child,
    );
  }

  Widget buildEditor() {
    return panel(
      Form(
        key: form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (market)
              field('Material name', title, maxLength: 120),

            DropdownButtonFormField<String>(
              initialValue: option,
              decoration: InputDecoration(
                labelText: market
                    ? 'Offer type'
                    : pickup
                        ? 'Waste type'
                        : 'Estimated severity',
                border: const OutlineInputBorder(),
              ),
              items: options
                  .map((v) => DropdownMenuItem(
                        value: v,
                        child: Text(v),
                      ))
                  .toList(),
              onChanged: saving
                  ? null
                  : (v) {
                      if (v != null) setState(() => option = v);
                    },
            ),

            const SizedBox(height: 12),

            if (market || pickup)
              field(
                'Quantity (kg)',
                qty,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (v) {
                  final n = double.tryParse(v ?? '');
                  return n == null || !n.isFinite || n <= 0
                      ? 'Enter a valid positive quantity'
                      : null;
                },
              ),

            if (market && option == 'Sell')
              field(
                'Price (INR)',
                price,
                required: false,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (v) {
                  if ((v ?? '').trim().isEmpty) return null;
                  final n = double.tryParse(v!);
                  return n == null || !n.isFinite || n < 0
                      ? 'Enter a valid price'
                      : null;
                },
              ),

            if (hotspot) ...[
              field(
                'PM2.5 reading',
                pm25,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: positiveNumberValidator,
              ),
              field(
                'PM10 reading',
                pm10,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: positiveNumberValidator,
              ),
              field(
                'Temperature (Â°C)',
                temperature,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                validator: (v) {
                  final n = double.tryParse(v ?? '');
                  return n == null || !n.isFinite
                      ? 'Enter a valid temperature'
                      : null;
                },
              ),
              field(
                'Humidity (%)',
                humidity,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (v) {
                  final n = double.tryParse(v ?? '');
                  return n == null || !n.isFinite || n < 0 || n > 100
                      ? 'Enter humidity between 0 and 100'
                      : null;
                },
              ),
            ],

            field(
              pickup ? 'Pickup area' : 'Location / area',
              location,
            ),

            field(
              'Description',
              details,
              required: false,
              maxLength: 1000,
              lines: 2,
            ),

            if (pickup)
              OutlinedButton.icon(
                onPressed: saving
                    ? null
                    : () async {
                        final now = DateTime.now();
                        final today =
                            DateTime(now.year, now.month, now.day);

                        final selected = await showDatePicker(
                          context: context,
                          initialDate: date ?? today,
                          firstDate: today,
                          lastDate: today.add(const Duration(days: 365)),
                        );

                        if (mounted && selected != null) {
                          setState(() => date = selected);
                        }
                      },
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  date == null
                      ? 'Select preferred date'
                      : formatDate(date!),
                ),
              ),

            const SizedBox(height: 12),

            FilledButton.icon(
              onPressed: saving ? null : saveEntry,
              icon: const Icon(Icons.send),
              label: Text(
                saving
                    ? 'Saving...'
                    : market
                        ? 'List material'
                        : pickup
                            ? 'Request pickup'
                            : 'Report hotspot',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildWasteRecords() {
    return FutureBuilder<List<backend.Waste>>(
      future: wastes,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return panel(const Center(child: CircularProgressIndicator()));
        }

        if (snapshot.hasError) {
          return panel(
            Column(
              children: [
                const Text('Unable to load waste records.'),
                TextButton(
                  onPressed: refresh,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final list = (snapshot.data ?? []).where((w) {
          if (market) return w.status == 'listed';
          return w.status == 'pickup_requested';
        }).where((w) {
          return filter == 'All' || w.wasteType == filter;
        }).toList();

        if (list.isEmpty) {
          return panel(const Text('No saved records found.'));
        }

        return Column(
          children: [
            for (final w in list)
              Card(
                color: Colors.white,
                child: ListTile(
                  leading: Icon(
                    market ? Icons.recycling : Icons.local_shipping,
                    color: _green,
                  ),
                  title: Text(w.wasteType),
                  subtitle: Text([
                    '${w.quantity} ${w.unit}',
                    w.siteName,
                    w.status,
                    if ((w.description ?? '').isNotEmpty) w.description!,
                    'ID: ${w.id}',
                  ].join(' â€¢ ')),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget buildMarketplaceRecords() {
    return FutureBuilder<List<backend.Marketplace>>(
      future: listings,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return panel(const Center(child: CircularProgressIndicator()));
        }

        if (snapshot.hasError) {
          return panel(
            Column(
              children: [
                const Text('Unable to load marketplace listings.'),
                TextButton(onPressed: refresh, child: const Text('Retry')),
              ],
            ),
          );
        }

        final list = snapshot.data ?? [];

        if (list.isEmpty) {
          return panel(const Text('No marketplace listings found.'));
        }

        return Column(
          children: [
            for (final item in list)
              Card(
                color: Colors.white,
                child: ListTile(
                  leading: const Icon(Icons.store, color: _green),
                  title: Text('Listing #${item.id}'),
                  subtitle: Text([
                    'Price: â‚¹${item.price}',
                    item.description ?? '',
                    'Waste ID: ${item.wasteId}',
                    'Status: ${item.status}',
                  ].where((s) => s.isNotEmpty).join(' â€¢ ')),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget buildHotspotRecords() {
    return FutureBuilder<List<backend.DustReading>>(
      future: readings,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return panel(const Center(child: CircularProgressIndicator()));
        }

        if (snapshot.hasError) {
          return panel(
            Column(
              children: [
                const Text('Unable to load dust readings.'),
                TextButton(onPressed: refresh, child: const Text('Retry')),
              ],
            ),
          );
        }

        final list = snapshot.data ?? [];

        if (list.isEmpty) {
          return panel(const Text('No hotspot readings found.'));
        }

        return Column(
          children: [
            for (final r in list)
              Card(
                color: Colors.white,
                child: ListTile(
                  leading: const Icon(
                    Icons.warning_amber_rounded,
                    color: _green,
                  ),
                  title: Text(r.siteName),
                  subtitle: Text(
                    'PM2.5: ${r.pm25} â€¢ PM10: ${r.pm10}\n'
                    'Temperature: ${r.temperature}Â°C â€¢ '
                    'Humidity: ${r.humidity}%\n'
                    'Severity: ${r.airQualityStatus} â€¢ ID: ${r.id}',
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget buildResults() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Saved records',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            IconButton(
              onPressed: refresh,
              icon: const Icon(Icons.refresh),
              tooltip: 'Refresh',
            ),
          ],
        ),

        if (!hotspot)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final f in ['All', ...options])
                ChoiceChip(
                  label: Text(f),
                  selected: filter == f,
                  selectedColor: _sage,
                  onSelected: (_) => setState(() => filter = f),
                ),
            ],
          ),

        const SizedBox(height: 12),

        if (market)
          buildMarketplaceRecords()
        else if (pickup)
          buildWasteRecords()
        else
          buildHotspotRecords(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final heading = market
        ? 'Reuse & sell marketplace'
        : pickup
            ? 'Schedule waste pickups'
            : 'Waste & Dust Hotspots';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                heading,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Connected to ReCircle database',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              LayoutBuilder(
                builder: (context, c) {
                  if (c.maxWidth > 720) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: buildEditor()),
                        const SizedBox(width: 22),
                        Expanded(child: buildResults()),
                      ],
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      buildEditor(),
                      const SizedBox(height: 22),
                      buildResults(),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SavedReports extends StatefulWidget {
  final backend.Client client;
  final bool showRecords;

  const SavedReports({
    super.key,
    required this.client,
    this.showRecords = true,
  });

  @override
  State<SavedReports> createState() => _SavedReportsState();
}

class _SavedReportsState extends State<SavedReports> {
  late Future<List<backend.Waste>> reports;

  @override
  void initState() {
    super.initState();
    reports = widget.client.waste.getAllWastes();
  }

  void refresh() {
    setState(() {
      reports = widget.client.waste.getAllWastes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.showRecords
                        ? 'Saved waste reports'
                        : 'Reported waste',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: refresh,
                  icon: const Icon(Icons.refresh),
                  tooltip: 'Refresh',
                ),
              ],
            ),

            FutureBuilder<List<backend.Waste>>(
              future: reports,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return const Text(
                    'Unable to retrieve database reports. Tap refresh to retry.',
                  );
                }

                final list = snapshot.data ?? [];

                final total = list.fold<double>(
                  0,
                  (n, r) => n + r.quantity,
                );

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      '${total.toStringAsFixed(1)} kg â€¢ ${list.length} reports',
                      style: const TextStyle(
                        fontSize: 25,
                        color: _green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'Reported waste quantity. '
                      'This does not represent verified recovery.',
                    ),
                    if (widget.showRecords)
                      for (final r in list)
                        ListTile(
                          leading: const Icon(
                            Icons.recycling,
                            color: _green,
                          ),
                          title: Text(
                            '${r.wasteType} â€¢ ${r.quantity} ${r.unit}',
                          ),
                          subtitle: Text(
                            '${r.siteName} â€¢ ${r.status}\n'
                            'Report ID: ${r.id}',
                          ),
                        ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
