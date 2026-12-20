
import 'package:test/test.dart';
import 'package:re_cycle1_server/src/generated/protocol.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Waste endpoint', (sessionBuilder, endpoints) {

    // 1. Create Waste
    test('Create waste successfully', () async {
      final waste = Waste(
        siteName: 'Hyderabad Construction Site',
        wasteType: 'Concrete',
        quantity: 10.0,
        unit: 'Tons',
        description: 'Concrete waste for recycling',
        status: 'pending',
        uploadedBy: 'test_user',
        createdAt: DateTime.now(),
      );

      final result = await endpoints.waste.createWaste(
        sessionBuilder,
        waste,
      );

      expect(result.id, isNotNull);
      expect(result.siteName, 'Hyderabad Construction Site');
    });

    // 2. Get All Wastes
    test('Get all wastes successfully', () async {
      final wastes = await endpoints.waste.getAllWastes(
        sessionBuilder,
      );

      expect(wastes, isA<List<Waste>>());
    });

    // 3. Update Waste Status
    test('Update waste status successfully', () async {
      final waste = Waste(
        siteName: 'Test Site',
        wasteType: 'Concrete',
        quantity: 5.0,
        unit: 'Tons',
        status: 'pending',
        createdAt: DateTime.now(),
      );

      final created = await endpoints.waste.createWaste(
        sessionBuilder,
        waste,
      );

      final updated = await endpoints.waste.updateWasteStatus(
        sessionBuilder,
        created.id!,
        'approved',
      );

      expect(updated?.status, 'approved');
    });

    // 4. Delete Waste
    test('Delete waste successfully', () async {
      final waste = Waste(
        siteName: 'Delete Test Site',
        wasteType: 'Wood',
        quantity: 5.0,
        unit: 'Tons',
        status: 'pending',
        createdAt: DateTime.now(),
      );

      final created = await endpoints.waste.createWaste(
        sessionBuilder,
        waste,
      );

      final deleted = await endpoints.waste.deleteWaste(
        sessionBuilder,
        created.id!,
      );

      expect(deleted, isTrue);
    });
  });
}
