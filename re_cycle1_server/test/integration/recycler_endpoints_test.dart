
import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';
import 'package:re_cycle1_server/src/generated/protocol.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Recycler Endpoint Tests', (sessionBuilder, endpoints) {
    group('Recycler Tests', () {

      test('Register Recycler', () async {
        final recycler = Recycler(
          organizationName: 'Green NGO',
          contactPerson: 'Ravi',
          email: 'green@example.com',
          phone: '9876543210',
          address: 'Hyderabad',
          organizationType: 'NGO',
        );

        final result = await endpoints.recycler.registerRecycler(
          sessionBuilder,
          recycler,
        );

        expect(result.organizationName, 'Green NGO');
      });

      test('Get All Recyclers', () async {
        final result = await endpoints.recycler.getAllRecyclers(
          sessionBuilder,
        );

        expect(result, isA<List<Recycler>>());
      });

      test('Verify Recycler', () async {
        final recycler = Recycler(
          organizationName: 'Eco Recyclers',
          contactPerson: 'Sita',
          email: 'eco@example.com',
          phone: '9876543211',
          address: 'Hyderabad',
          organizationType: 'Company',
        );

        final created = await endpoints.recycler.registerRecycler(
          sessionBuilder,
          recycler,
        );

        final result = await endpoints.recycler.verifyRecycler(
          sessionBuilder,
          created.id!,
        );

        expect(result?.isVerified, true);
      });

      test('Delete Recycler', () async {
        final recycler = Recycler(
          organizationName: 'Test NGO',
          contactPerson: 'John',
          email: 'test@example.com',
          phone: '9876543212',
          address: 'Hyderabad',
          organizationType: 'NGO',
        );

        final created = await endpoints.recycler.registerRecycler(
          sessionBuilder,
          recycler,
        );

        final result = await endpoints.recycler.deleteRecycler(
          sessionBuilder,
          created.id!,
        );

        expect(result, true);
      });
    });
  });
}
