
import 'package:serverpod/serverpod.dart';
import '../src/generated/protocol.dart';

class DustReadingEndpoint extends Endpoint {

  // 1. Add Dust Reading
  Future<DustReading> addReading(
    Session session,
    DustReading reading,
  ) async {
    return await DustReading.db.insertRow(session, reading);
  }

  // 2. Get All Dust Readings
  Future<List<DustReading>> getAllReadings(
    Session session,
  ) async {
    return await DustReading.db.find(session);
  }

  // 3. Get Readings By Site
  Future<List<DustReading>> getReadingsBySite(
    Session session,
    String siteName,
  ) async {
    return await DustReading.db.find(
      session,
      where: (t) => t.siteName.equals(siteName),
    );
  }

  // 4. Delete Dust Reading
  Future<bool> deleteReading(
    Session session,
    int readingId,
  ) async {
    final reading = await DustReading.db.findById(
      session,
      readingId,
    );

    if (reading == null) return false;

    await DustReading.db.deleteRow(session, reading);
    return true;
  }
}
