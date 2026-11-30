import 'package:cowchain_farm_alert/soroban_events_handler.dart';
import 'package:test/test.dart';

void main() {
  group('firstRunStartLedger', () {
    test('steps back from the latest ledger', () {
      expect(firstRunStartLedger(1000), 950);
    });

    test('never returns a negative ledger', () {
      expect(firstRunStartLedger(10), 0);
    });

    test('honors a custom offset', () {
      expect(firstRunStartLedger(1000, offset: 200), 800);
    });
  });
}
