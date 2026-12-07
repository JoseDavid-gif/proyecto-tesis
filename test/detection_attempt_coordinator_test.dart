import 'package:flutter_test/flutter_test.dart';
import 'package:spothole_app/services/detection_attempt_coordinator.dart';

void main() {
  test('un intento invalidado permite iniciar un nuevo bucle', () {
    final coordinator = DetectionAttemptCoordinator();
    final first = coordinator.startLoop()!;

    coordinator.invalidate();
    final second = coordinator.startLoop();

    expect(coordinator.isCurrent(first), isFalse);
    expect(second, isNotNull);
    expect(coordinator.isCurrent(second!), isTrue);
  });

  test('un resultado anterior no finaliza el intento nuevo', () {
    final coordinator = DetectionAttemptCoordinator();
    final first = coordinator.startLoop()!;
    coordinator.invalidate();
    final second = coordinator.startLoop()!;

    coordinator.complete(first);

    expect(coordinator.isCurrent(second), isTrue);
  });

  test('varios reinicios consecutivos no dejan el bucle bloqueado', () {
    final coordinator = DetectionAttemptCoordinator();

    for (var i = 0; i < 5; i++) {
      coordinator.startLoop();
      coordinator.invalidate();
    }

    final current = coordinator.startLoop();
    expect(current, isNotNull);
    expect(coordinator.loopActive, isTrue);
  });

  test('no permite dos bucles simultáneos', () {
    final coordinator = DetectionAttemptCoordinator();
    final first = coordinator.startLoop();
    final duplicate = coordinator.startLoop();

    expect(first, isNotNull);
    expect(duplicate, isNull);
  });
}
