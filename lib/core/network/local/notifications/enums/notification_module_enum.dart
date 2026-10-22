enum NotificationModuleEnum {
  sponsorshipTransfer('sponsorshipTransfer'),
  laborLeasing('laborLeasing'),
  recruitment('recruitment');

  const NotificationModuleEnum(this.value);

  final String value;

  static NotificationModuleEnum? fromValue(String? value) {
    for (final module in values) {
      if (module.value == value) return module;
    }
    return null;
  }
}
