import 'package:material_ui/material_ui.dart';

import 'connected_modules.dart';

import 'package:re_cycle1_client/re_cycle1_client.dart'
    as backend;

const serverUrl = String.fromEnvironment('SERVER_URL', defaultValue: 'https://re-cycle1.api.serverpod.space/');
final recircleClient = backend.Client(serverUrl);
void main() {
  runApp(const ReCircleApp());
}

const Color emerald = Color(0xFF23845A);
const Color sage = Color(0xFFDDEBDD);
const Color canvas = Color(0xFFF7F8F5);

class ReCircleApp extends StatelessWidget {
  const ReCircleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ReCircle',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(seedColor: emerald),
      ),
      home: const ReCircleWorkspace(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good afternoon 👋',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Your Circular City',
                        style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const CircleAvatar(
                  backgroundColor: sage,
                  child: Icon(Icons.person, color: emerald),
                ),
              ],
            ),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF176B49), Color(0xFF32966A)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'TURN WASTE INTO VALUE',
                          style: TextStyle(
                            color: Colors.white70,
                            letterSpacing: 1.5,
                            fontSize: 11,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'A cleaner city starts\nwith one smart action.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Report • Recover • Reuse • Recycle',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.recycling, size: 85, color: Colors.white70),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'Recovery Overview',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            SavedReports(client: recircleClient, showRecords: false),
            const SizedBox(height: 28),
            const Text(
              'Your Recovery Network',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.radar, color: emerald, size: 28),
                      SizedBox(width: 10),
                      Text(
                        'Circular Recovery Radar',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 18),
                  Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Waste hotspots'),
                      Spacer(),
                      Icon(Icons.recycling, color: emerald),
                      SizedBox(width: 8),
                      Text('Recovery centres'),
                    ],
                  ),
                  SizedBox(height: 20),
                  Center(
                    child: Text(
                      'Open Map from the navigation to explore sample recovery locations.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                  SizedBox(height: 8),
                  Center(
                    child: Text(
                      'Sample dashboard data',
                      style: TextStyle(color: Colors.grey, fontSize: 11),
                    ),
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

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 27),
          const SizedBox(height: 16),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}

class RecoveryNetworkScreen extends StatefulWidget {
  const RecoveryNetworkScreen({super.key});

  @override
  State<RecoveryNetworkScreen> createState() => _RecoveryNetworkScreenState();
}

class _RecoveryNetworkScreenState extends State<RecoveryNetworkScreen> {
  String selectedCategory = 'All';
  String searchText = '';

  final List<Map<String, String>> partners = [
    {
      'name': 'GreenBuild Recyclers',
      'type': 'Recycler',
      'material': 'Construction Waste',
      'location': 'Hyderabad',
      'description': 'Recovery of concrete, bricks and building materials.',
    },
    {
      'name': 'EcoTech Recovery',
      'type': 'Recovery Centre',
      'material': 'E-Waste',
      'location': 'Secunderabad',
      'description': 'Responsible electronic waste collection and recovery.',
    },
    {
      'name': 'Green Earth Foundation',
      'type': 'NGO',
      'material': 'Plastic',
      'location': 'Medchal',
      'description': 'Community recycling and plastic waste awareness.',
    },
    {
      'name': 'MetalCycle Industries',
      'type': 'Recycler',
      'material': 'Metal',
      'location': 'Hyderabad',
      'description': 'Metal scrap sorting and material recovery.',
    },
    {
      'name': 'PaperLoop Collectors',
      'type': 'Collector',
      'material': 'Paper',
      'location': 'Kompally',
      'description': 'Paper and cardboard collection for reuse.',
    },
    {
      'name': 'Clean City Initiative',
      'type': 'NGO',
      'material': 'Construction Waste',
      'location': 'Hyderabad',
      'description': 'Supporting responsible urban waste recovery.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredPartners = partners.where((partner) {
      final matchesCategory =
          selectedCategory == 'All' || partner['type'] == selectedCategory;

      final matchesSearch = partner.values.any(
        (value) => value.toLowerCase().contains(searchText.toLowerCase()),
      );

      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: canvas,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Find Your Recovery Partners',
              style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Connect with recyclers, NGOs and collection centres '
              'to give waste a second life.',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 22),

            TextField(
              onChanged: (value) {
                setState(() => searchText = value);
              },
              decoration: InputDecoration(
                hintText: 'Search partners, materials or locations...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Partner Categories',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 9,
              runSpacing: 9,
              children:
                  [
                    'All',
                    'Recycler',
                    'NGO',
                    'Collector',
                    'Recovery Centre',
                  ].map((category) {
                    final selected = selectedCategory == category;

                    return ChoiceChip(
                      label: Text(category),
                      selected: selected,
                      selectedColor: sage,
                      onSelected: (_) {
                        setState(() => selectedCategory = category);
                      },
                    );
                  }).toList(),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Available Partners',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${filteredPartners.length} partners',
                  style: const TextStyle(color: emerald),
                ),
              ],
            ),

            const SizedBox(height: 15),

            if (filteredPartners.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: Text('No matching partners found.'),
                ),
              ),

            ...filteredPartners.map((partner) {
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 15),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.black12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: sage,
                          child: Icon(
                            partner['type'] == 'NGO'
                                ? Icons.volunteer_activism
                                : partner['type'] == 'Collector'
                                ? Icons.local_shipping
                                : Icons.recycling,
                            color: emerald,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            partner['name']!,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 13),

                    Text(
                      partner['type']!,
                      style: const TextStyle(
                        color: emerald,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(partner['description']!),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 17,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 5),
                        Text(partner['location']!),
                      ],
                    ),

                    const SizedBox(height: 6),

                    Row(
                      children: [
                        const Icon(
                          Icons.category_outlined,
                          size: 17,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 5),
                        Text(partner['material']!),
                      ],
                    ),

                    const SizedBox(height: 15),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Demo: ${partner['name']} selected.',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.handshake_outlined),
                        label: const Text('Contact Partner'),
                      ),
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 10),

            const Center(
              child: Text(
                'Sample partner data – Demo only',
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ReportWasteScreen extends StatefulWidget {
  const ReportWasteScreen({super.key});

  @override
  State<ReportWasteScreen> createState() => _ReportWasteScreenState();
}

class _ReportWasteScreenState extends State<ReportWasteScreen> {
  String category = 'Construction Waste';
  bool isSubmitting = false;
  int reportVersion = 0;
  final quantityController = TextEditingController();
  final locationController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void dispose() {
    quantityController.dispose();
    locationController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 650),
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.recycling, color: emerald, size: 45),
                const SizedBox(height: 12),
                const Text(
                  'Give Waste a Second Life!',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Share your waste details to find the right recovery partner.',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 25),

                const Text('Waste Category'),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: category,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.category),
                  ),
                  items:
                      [
                        'Construction Waste',
                        'E-Waste',
                        'Plastic',
                        'Metal',
                        'Paper',
                        'Other',
                      ].map((item) {
                        return DropdownMenuItem(value: item, child: Text(item));
                      }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => category = value);
                    }
                  },
                ),

                const SizedBox(height: 18),
                const Text('Quantity (in kg)'),
                const SizedBox(height: 8),
                TextField(
                  controller: quantityController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    hintText: 'Example: 50',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.scale),
                  ),
                ),

                const SizedBox(height: 18),
                const Text('Waste Location'),
                const SizedBox(height: 8),
                TextField(
                  controller: locationController,
                  decoration: const InputDecoration(
                    hintText: 'Enter area / city',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.location_on_outlined),
                  ),
                ),

                const SizedBox(height: 18),
                const Text('Description'),
                const SizedBox(height: 8),
                TextField(
                  controller: descriptionController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Describe the waste material...',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: emerald,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.send),
                    label: const Text('Submit Waste Report'),

                    onPressed: isSubmitting
                        ? null
                        : () async {
                            final kg = double.tryParse(
                              quantityController.text.trim(),
                            );

                            if (kg == null ||
                                !kg.isFinite ||
                                kg <= 0 ||
                                locationController.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Enter valid quantity and location',
                                  ),
                                ),
                              );
                              return;
                            }

                            setState(() => isSubmitting = true);

                            try {
                              final report = await recircleClient.waste.createWaste(
  backend.Waste(
    siteName: locationController.text.trim(),
    wasteType: category,
    quantity: kg.toDouble(),
    unit: 'kg',
    description: descriptionController.text.trim(),
  ),
);

                              if (!context.mounted) return;

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: emerald,
                                  content: Text(
                                    'Waste report saved! Report ID: ${report.id}',
                                  ),
                                ),
                              );

                              quantityController.clear();
                              locationController.clear();
                              descriptionController.clear();
                              setState(() => reportVersion++);
                            } catch (e) {
                              if (!context.mounted) return;

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.red,
                                  content: Text('Submission failed: $e'),
                                ),
                              );
                            } finally {
                              if (mounted) {
                                setState(() => isSubmitting = false);
                              }
                            }
                          },
                  ),
                ),
                const SizedBox(height: 24),
                SavedReports(key: ValueKey(reportVersion), client: recircleClient),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Shared top navigation. IndexedStack keeps demo forms and lists alive
// while the user switches between pages.
class ReCircleWorkspace extends StatefulWidget {
  const ReCircleWorkspace({super.key});
  @override
  State<ReCircleWorkspace> createState() => _ReCircleWorkspaceState();
}

class _ReCircleWorkspaceState extends State<ReCircleWorkspace> {
  int selected = 0;
  String name = 'Demo User';
  static const labels = [
    'Overview',
    'Report',
    'Partners',
    'Map',
    'Marketplace',
    'Pickups',
    'Hotspots',
    'Impact',
    'Profile',
  ];
  static const icons = [
    Icons.dashboard_outlined,
    Icons.add_circle_outline,
    Icons.groups_outlined,
    Icons.map_outlined,
    Icons.storefront_outlined,
    Icons.local_shipping_outlined,
    Icons.location_on_outlined,
    Icons.bar_chart,
    Icons.person_outline,
  ];

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const DashboardScreen(),
      const ReportWasteScreen(),
      const RecoveryNetworkScreen(),
      const RecoveryMapScreen(),
      ConnectedModule(client: recircleClient, kind: 'marketplace'),
      ConnectedModule(client: recircleClient, kind: 'pickup'),
      ConnectedModule(client: recircleClient, kind: 'hotspot'),
      const ImpactScreen(),
      DemoProfileScreen(
        name: name,
        onNameChanged: (value) {
          setState(() => name = value);
        },
      ),
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Material(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    const Icon(Icons.eco, color: emerald, size: 30),
                    const SizedBox(width: 8),
                    const Text(
                      'ReCircle',
                      style: TextStyle(
                        color: emerald,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(labels.length, (i) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 2,
                              ),
                              child: TextButton.icon(
                                onPressed: () => setState(() => selected = i),
                                style: TextButton.styleFrom(
                                  backgroundColor: selected == i
                                      ? sage
                                      : Colors.transparent,
                                  foregroundColor: selected == i
                                      ? emerald
                                      : Colors.black87,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 14,
                                  ),
                                ),
                                icon: Icon(icons[i], size: 18),
                                label: Text(labels[i]),
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: IndexedStack(index: selected, children: pages),
            ),
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(10),
              child: Text(
                'ReCircle • YUGMORA 26 • PS-4 • Frontend demo • $name',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Common layout for the newly added screens.
class ModulePage extends StatelessWidget {
  final String title;
  final String description;
  final List<Widget> children;
  const ModulePage({
    super.key,
    required this.title,
    required this.description,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: canvas,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 24),
                ...children,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DemoPanel extends StatelessWidget {
  final Widget child;
  const DemoPanel({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDDE5DD)),
      ),
      child: child,
    );
  }
}

class RecoveryMapScreen extends StatefulWidget {
  const RecoveryMapScreen({super.key});
  @override
  State<RecoveryMapScreen> createState() => _RecoveryMapScreenState();
}

class _RecoveryMapScreenState extends State<RecoveryMapScreen> {
  String filter = 'All';
  int selected = 0;
  static const places = [
    ('Kompally', 'Collector', 'Paper and cardboard', Alignment(-0.65, -0.65)),
    ('Secunderabad', 'Recovery Centre', 'E-Waste', Alignment(0.35, -0.30)),
    ('Hyderabad', 'Recycler', 'Construction waste', Alignment(-0.15, 0.36)),
    ('Medchal', 'Hotspot', 'Mixed construction debris', Alignment(0.63, -0.75)),
    ('City outskirts', 'Hotspot', 'Plastic waste', Alignment(0.65, 0.7)),
  ];

  Color colorFor(String type) =>
      type == 'Hotspot' ? Colors.deepOrange : emerald;
  bool visible(int i) =>
      filter == 'All' ||
      (filter == 'Hotspots'
          ? places[i].$2 == 'Hotspot'
          : places[i].$2 != 'Hotspot');

  @override
  Widget build(BuildContext context) {
    final place = places[selected];
    return ModulePage(
      title: 'Circular Recovery Map',
      description: 'Explore illustrative collection points, recovery centres and waste hotspots.',
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final option in ['All', 'Recovery partners', 'Hotspots'])
              ChoiceChip(
                label: Text(option),
                selected: filter == option,
                selectedColor: sage,
                onSelected: (_) => setState(() {
                  filter = option;
                  selected = List.generate(
                    places.length,
                    (i) => i,
                  ).firstWhere(visible);
                }),
              ),
          ],
        ),
        const SizedBox(height: 14),
        DemoPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Illustrative city map • Not live GPS',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 320,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CustomPaint(painter: DemoMapPainter()),
                    for (int i = 0; i < places.length; i++)
                      if (visible(i))
                        Align(
                          alignment: places[i].$4,
                          child: Tooltip(
                            message: places[i].$1,
                            child: IconButton.filled(
                              style: IconButton.styleFrom(
                                backgroundColor: colorFor(places[i].$2),
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () => setState(() => selected = i),
                              icon: Icon(
                                places[i].$2 == 'Hotspot'
                                    ? Icons.warning_amber_rounded
                                    : Icons.location_on,
                                size: selected == i ? 30 : 22,
                              ),
                            ),
                          ),
                        ),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              const Wrap(
                spacing: 20,
                runSpacing: 8,
                children: [
                  Text('● Recovery partner', style: TextStyle(color: emerald)),
                  Text(
                    '● Waste hotspot',
                    style: TextStyle(color: Colors.deepOrange),
                  ),
                ],
              ),
            ],
          ),
        ),
        DemoPanel(
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.place, color: colorFor(place.$2)),
            title: Text(
              place.$1,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('${place.$2} • ${place.$3}\nSample location only'),
          ),
        ),
        for (int i = 0; i < places.length; i++)
          if (visible(i))
            Card(
              child: ListTile(
                leading: Icon(Icons.location_on, color: colorFor(places[i].$2)),
                title: Text(places[i].$1),
                subtitle: Text(places[i].$2),
                selected: selected == i,
                onTap: () => setState(() => selected = i),
              ),
            ),
      ],
    );
  }
}

class DemoMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFE8F0E5),
    );
    final blocks = Paint()..color = const Color(0xFFD2E2CF);
    for (int x = 0; x < 5; x++) {
      for (int y = 0; y < 4; y++) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(
              x * size.width / 5 + 7,
              y * size.height / 4 + 7,
              size.width / 5 - 14,
              size.height / 4 - 14,
            ),
            const Radius.circular(8),
          ),
          blocks,
        );
      }
    }
    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..moveTo(0, size.height * 0.72)
      ..quadraticBezierTo(size.width * 0.42, 0, size.width, size.height * 0.6);
    canvas.drawPath(path, road);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ImpactScreen extends StatelessWidget {
  const ImpactScreen({super.key});
  @override
  Widget build(BuildContext context) => ModulePage(
    title: 'Environmental Impact',
    description: 'Database-reported waste volumes. Actual recovery, CO₂ savings and dust reduction have not yet been measured.',
    children: [
      SavedReports(client: recircleClient, showRecords: false),
      const DemoPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Material Journey Passport', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        SizedBox(height: 12),
        Text('Illustrative example only: RC-DEMO-001'),
        ListTile(leading: Icon(Icons.assignment, color: emerald), title: Text('Reported')),
        ListTile(leading: Icon(Icons.local_shipping, color: emerald), title: Text('Collected')),
        ListTile(leading: Icon(Icons.fact_check_outlined, color: emerald), title: Text('Sorted')),
        ListTile(leading: Icon(Icons.recycling, color: emerald), title: Text('Reused')),
        Text('This is not an actual journey or verified recovery record.'),
      ])),
    ],
  );
}

// A frontend-only session preview, not authentication.
class DemoProfileScreen extends StatefulWidget {
  final String name;
  final ValueChanged<String> onNameChanged;
  const DemoProfileScreen({
    super.key,
    required this.name,
    required this.onNameChanged,
  });
  @override
  State<DemoProfileScreen> createState() => _DemoProfileScreenState();
}

class _DemoProfileScreenState extends State<DemoProfileScreen> {
  final form = GlobalKey<FormState>();
  final nameController = TextEditingController();
  String role = 'Waste Generator';
  bool signedIn = false;

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ModulePage(
      title: signedIn ? 'Your demo profile' : 'Welcome to ReCircle',
      description:
          'Demo session only. Real authentication will use the backend.',
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 470),
            child: DemoPanel(
              child: Form(
                key: form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(Icons.eco, size: 54, color: emerald),
                    const SizedBox(height: 20),
                    if (signedIn) ...[
                      Text(
                        widget.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(role, textAlign: TextAlign.center),
                      const SizedBox(height: 20),
                      OutlinedButton(
                        onPressed: () {
                          setState(() {
                            signedIn = false;
                            nameController.clear();
                          });
                          widget.onNameChanged('Demo User');
                        },
                        child: const Text('End demo session'),
                      ),
                    ] else ...[
                      TextFormField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          labelText: 'Display name',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) =>
                            (v ?? '').trim().isEmpty ? 'Enter a name' : null,
                      ),
                      const SizedBox(height: 14),
                      DropdownButtonFormField<String>(
                        initialValue: role,
                        decoration: const InputDecoration(
                          labelText: 'Your role',
                          border: OutlineInputBorder(),
                        ),
                        items:
                            [
                                  'Waste Generator',
                                  'Recycler',
                                  'NGO',
                                  'Collector',
                                  'Recovery Centre',
                                ]
                                .map(
                                  (v) => DropdownMenuItem(
                                    value: v,
                                    child: Text(v),
                                  ),
                                )
                                .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => role = v);
                        },
                      ),
                      const SizedBox(height: 20),
                      FilledButton(
                        onPressed: () {
                          if (!form.currentState!.validate()) return;
                          setState(() => signedIn = true);
                          widget.onNameChanged(nameController.text.trim());
                        },
                        child: const Text('Enter demo session'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

