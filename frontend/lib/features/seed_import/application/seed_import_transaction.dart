abstract class SeedImportTransaction {
  const SeedImportTransaction();

  bool get handlesRollback;

  Future<void> run(Future<void> Function() action);
}

class DirectSeedImportTransaction extends SeedImportTransaction {
  const DirectSeedImportTransaction();

  @override
  bool get handlesRollback => false;

  @override
  Future<void> run(Future<void> Function() action) => action();
}
