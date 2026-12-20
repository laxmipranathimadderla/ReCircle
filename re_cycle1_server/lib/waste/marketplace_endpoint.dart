
import 'package:serverpod/serverpod.dart';
import '../src/generated/protocol.dart';

class MarketplaceEndpoint extends Endpoint {

  // 1. Create Marketplace Listing
  Future<Marketplace> createListing(
    Session session,
    Marketplace listing,
  ) async {
    return await Marketplace.db.insertRow(
      session,
      listing,
    );
  }

  // 2. Get Available Listings
  Future<List<Marketplace>> getAvailableListings(
    Session session,
  ) async {
    return await Marketplace.db.find(
      session,
      where: (t) => t.status.equals('available'),
    );
  }

  // 3. Request Waste
  Future<Marketplace?> requestWaste(
    Session session,
    int listingId,
    String buyerId,
  ) async {
    final listing = await Marketplace.db.findById(
      session,
      listingId,
    );

    if (listing == null || listing.status != 'available') {
      return null;
    }

    listing.buyerId = buyerId;
    listing.status = 'requested';

    return await Marketplace.db.updateRow(
      session,
      listing,
    );
  }
}
