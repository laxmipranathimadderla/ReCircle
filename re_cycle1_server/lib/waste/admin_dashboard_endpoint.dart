
import 'package:serverpod/serverpod.dart';
import '../src/generated/protocol.dart';

class AdminDashboardEndpoint extends Endpoint {

  // Get Dashboard Statistics
  Future<AdminDashboard> getDashboardStats(
    Session session,
  ) async {
    final totalWaste = await Waste.db.count(session);

    final totalListings = await Marketplace.db.count(session);

    final totalRecyclers = await Recycler.db.count(session);

    final totalDustReadings =
        await DustReading.db.count(session);

    final dashboard = AdminDashboard(
      totalWasteReports: totalWaste,
      totalMarketplaceListings: totalListings,
      totalRecyclers: totalRecyclers,
      totalDustReadings: totalDustReadings,
      lastUpdated: DateTime.now(),
    );

    return dashboard;
  }
}
