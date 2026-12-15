extension TrueFalseNullStringHandler on String {
  String get handleBoolAndNull {
    return replaceAll(
          'true',
          '✓',
        )
        .replaceAll(
          'false',
          '✕',
        )
        .replaceAll(
          'null',
          ' - ',
        );
  }
}
