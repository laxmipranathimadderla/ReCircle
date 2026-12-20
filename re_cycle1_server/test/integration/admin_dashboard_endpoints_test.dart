
import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Admin Dashboard Tests',
    (sessionBuilder, endpoints) {
      test('Get Dashboard Statistics', () async {
        final result =
            await endpoints.adminDashboard.getDashboardStats(
          sessionBuilder,
        );

        expect(result.totalWasteReports, greaterThanOrEqualTo(0));
        expect(result.totalMarketplaceListings, greaterThanOrEqualTo(0));
        expect(result.totalRecyclers, greaterThanOrEqualTo(0));
        expect(result.totalDustReadings, greaterThanOrEqualTo(0));
      });
    },
  );
}
