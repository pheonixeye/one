extension DeepMapEquality<T, E> on Map<T, E> {
  bool isMapDeeplyEqualTo(Map<T, E> original) {
    if (length != original.length) {
      return false;
    }
    bool isEqual = true;
    for (var i = 0; i < original.length; i++) {
      isEqual =
          keys.elementAt(i) == original.keys.elementAt(i) &&
          values.elementAt(i) == original.values.elementAt(i) &&
          this[i] == original[i];
    }
    return isEqual;
  }
}
