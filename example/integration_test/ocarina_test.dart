import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ocarina/ocarina.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('loads and plays asset audio', (WidgetTester tester) async {
    final player = OcarinaPlayer(asset: 'assets/Loop-Menu.wav', loop: false);
    await player.load();
    expect(player.isLoaded(), isTrue);

    await player.play();
    await Future<void>.delayed(const Duration(milliseconds: 600));
    final pos = await player.position();
    expect(pos, isNotNull);
    expect(pos, greaterThan(0));

    await player.pause();
    await player.stop();
    await player.dispose();
  });
}
