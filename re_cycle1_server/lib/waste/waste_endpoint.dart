
import 'package:serverpod/serverpod.dart';
import '../src/generated/protocol.dart';

class WasteEndpoint extends Endpoint {
  Future<String> test(Session session) async {
    return 'Waste endpoint working successfully!';
  }

  // Create Waste
  Future<Waste> createWaste(
    Session session,
    Waste waste,
  ) async {
    return await Waste.db.insertRow(session, waste);
  }

  // Get All Wastes
  Future<List<Waste>> getAllWastes(
    Session session,
  ) async {
    return await Waste.db.find(session);
  }

  // Update Waste Status
  Future<Waste?> updateWasteStatus(
    Session session,
    int wasteId,
    String newStatus,
  ) async {
    final waste = await Waste.db.findById(session, wasteId);

    if (waste == null) return null;

    waste.status = newStatus;
    return await Waste.db.updateRow(session, waste);
  }

  // Delete Waste
  Future<bool> deleteWaste(
    Session session,
    int wasteId,
  ) async {
    final waste = await Waste.db.findById(session, wasteId);

    if (waste == null) return false;

    await Waste.db.deleteRow(session, waste);
    return true;
  }
}
