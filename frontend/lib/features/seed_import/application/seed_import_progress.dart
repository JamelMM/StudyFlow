class SeedImportProgress {
  const SeedImportProgress({
    required this.processedItems,
    required this.totalItems,
    required this.currentStep,
  });

  final int processedItems;
  final int totalItems;
  final String currentStep;

  double get fraction => totalItems == 0 ? 1 : processedItems / totalItems;
}

class SeedImportResult {
  const SeedImportResult({
    required this.createdItems,
    required this.skippedItems,
  });

  final int createdItems;
  final int skippedItems;
}
