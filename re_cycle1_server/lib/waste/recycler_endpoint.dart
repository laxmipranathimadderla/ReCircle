
import 'package:serverpod/serverpod.dart';
import '../src/generated/protocol.dart';

class RecyclerEndpoint extends Endpoint {

  // Register Recycler / NGO
  Future<Recycler> registerRecycler(
    Session session,
    Recycler recycler,
  ) async {
    return await Recycler.db.insertRow(session, recycler);
  }

  // Get All Recyclers
  Future<List<Recycler>> getAllRecyclers(
    Session session,
  ) async {
    return await Recycler.db.find(session);
  }

  // Get Verified Recyclers
  Future<List<Recycler>> getVerifiedRecyclers(
    Session session,
  ) async {
    return await Recycler.db.find(
      session,
      where: (t) => t.isVerified.equals(true),
    );
  }

  // Verify Recycler
  Future<Recycler?> verifyRecycler(
    Session session,
    int recyclerId,
  ) async {
    final recycler = await Recycler.db.findById(
      session,
      recyclerId,
    );

    if (recycler == null) return null;

    recycler.isVerified = true;

    return await Recycler.db.updateRow(session, recycler);
  }

  // Delete Recycler
  Future<bool> deleteRecycler(
    Session session,
    int recyclerId,
  ) async {
    final recycler = await Recycler.db.findById(
      session,
      recyclerId,
    );

    if (recycler == null) return false;

    await Recycler.db.deleteRow(session, recycler);
    return true;
  }
}
