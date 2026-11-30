abstract class SeedImportCheckpoint {
  const SeedImportCheckpoint();

  Future<void> flush();
}

class DirectSeedImportCheckpoint extends SeedImportCheckpoint {
  const DirectSeedImportCheckpoint();

  @override
  Future<void> flush() async {}
}
