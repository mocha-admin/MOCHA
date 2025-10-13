class UpgradeHelper {
  static bool isFreeTrialExpired({required DateTime startedAt, int days = 14}) {
    final now = DateTime.now();
    return now.difference(startedAt).inDays >= days;
  }
}
