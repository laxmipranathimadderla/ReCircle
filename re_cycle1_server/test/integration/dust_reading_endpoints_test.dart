
import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';
import 'package:re_cycle1_server/src/generated/protocol.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Dust Reading Endpoint Tests',
      (sessionBuilder, endpoints) {

    group('Dust Monitoring Tests', () {

      test('Add Dust Reading', () async {
        final reading = DustReading(
          siteName: 'Construction Site A',
          pm25: 35.5,
          pm10: 70.2,
          temperature: 30.0,
          humidity: 65.0,
          airQualityStatus: 'Moderate',
        );

        final result = await endpoints.dustReading.addReading(
          sessionBuilder,
          reading,
        );

        expect(result.siteName, 'Construction Site A');
      });

      test('Get All Dust Readings', () async {
        final result = await endpoints.dustReading.getAllReadings(
          sessionBuilder,
        );

        expect(result, isA<List<DustReading>>());
      });

      test('Get Readings By Site', () async {
        final reading = DustReading(
          siteName: 'Site B',
          pm25: 20.0,
          pm10: 40.0,
          temperature: 28.0,
          humidity: 60.0,
          airQualityStatus: 'Good',
        );

        await endpoints.dustReading.addReading(
          sessionBuilder,
          reading,
        );

        final result = await endpoints.dustReading.getReadingsBySite(
          sessionBuilder,
          'Site B',
        );

        expect(result, isNotEmpty);
        expect(result.first.siteName, 'Site B');
      });

      test('Delete Dust Reading', () async {
        final reading = DustReading(
          siteName: 'Site C',
          pm25: 45.0,
          pm10: 85.0,
          temperature: 32.0,
          humidity: 70.0,
          airQualityStatus: 'Poor',
        );

        final created = await endpoints.dustReading.addReading(
          sessionBuilder,
          reading,
        );

        final result = await endpoints.dustReading.deleteReading(
          sessionBuilder,
          created.id!,
        );

        expect(result, true);
      });

    });
  });
}
