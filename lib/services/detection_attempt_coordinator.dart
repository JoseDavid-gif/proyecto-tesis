class DetectionAttemptCoordinator {
  int _generation = 0;
  bool _loopActive = false;

  bool get loopActive => _loopActive;

  int? startLoop() {
    if (_loopActive) return null;
    _loopActive = true;
    return ++_generation;
  }

  bool isCurrent(int generation) => _loopActive && generation == _generation;

  void invalidate() {
    _generation++;
    _loopActive = false;
  }

  void complete(int generation) {
    if (generation == _generation) {
      _loopActive = false;
    }
  }
}
