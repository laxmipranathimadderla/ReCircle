
import 'package:test/test.dart';
import 'package:re_cycle1_server/src/generated/protocol.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Marketplace endpoint', (sessionBuilder, endpoints) {

    test('Create marketplace listing successfully', () async {
      final listing = Marketplace(
        wasteId: 1,
        sellerId: 'builder_1',
        price: 5000.0,
        description: 'Concrete waste available',
        status: 'available',
        createdAt: DateTime.now(),
      );

      final result = await endpoints.marketplace.createListing(
        sessionBuilder,
        listing,
      );

      expect(result.id, isNotNull);
      expect(result.sellerId, 'builder_1');
    });

    test('Get available listings successfully', () async {
      final listings = await endpoints.marketplace.getAvailableListings(
        sessionBuilder,
      );

      expect(listings, isA<List<Marketplace>>());
    });

    test('Request waste successfully', () async {
      final listing = Marketplace(
        wasteId: 1,
        sellerId: 'builder_1',
        price: 5000.0,
        status: 'available',
        createdAt: DateTime.now(),
      );

      final created = await endpoints.marketplace.createListing(
        sessionBuilder,
        listing,
      );

      final requested = await endpoints.marketplace.requestWaste(
        sessionBuilder,
        created.id!,
        'recycler_1',
      );

      expect(requested?.status, 'requested');
      expect(requested?.buyerId, 'recycler_1');
    });
  });
}
