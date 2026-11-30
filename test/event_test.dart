import 'dart:convert';

import 'package:cowchain_farm_alert/cowchain_farm_alert.dart';
import 'package:test/test.dart';

void main() {
  group('CowchainFarmEvent', () {
    test('round trips through JSON', () {
      final CowchainFarmEvent original = CowchainFarmEvent(
        event: 'auction',
        cowId: 'cow-1',
        cowName: 'daisy',
        owner: 'GADMIN',
        lastFedLedger: 100,
        nextFedLedger: 4420,
        auctionId: 'auction-1',
        bidder: 'GBIDDER',
        price: '15000',
        auctionLimitLedger: 200,
      );

      final Map<String, dynamic> encoded = original.toJson();
      final CowchainFarmEvent decoded = CowchainFarmEvent.fromJson(
        jsonDecode(jsonEncode(encoded)) as Map<String, dynamic>,
      );

      expect(decoded.event, original.event);
      expect(decoded.cowId, original.cowId);
      expect(decoded.cowName, original.cowName);
      expect(decoded.owner, original.owner);
      expect(decoded.nextFedLedger, original.nextFedLedger);
      expect(decoded.auctionId, original.auctionId);
      expect(decoded.bidder, original.bidder);
      expect(decoded.price, original.price);
      expect(decoded.auctionLimitLedger, original.auctionLimitLedger);
    });

    test('setting last fed ledger recalculates the next feeding ledger', () {
      final CowchainFarmEvent event = CowchainFarmEvent.zero();

      event.setLastFedLedger = 500;

      expect(event.lastFedLedger, 500);
      expect(event.nextFedLedger, 4820);
    });
  });
}
