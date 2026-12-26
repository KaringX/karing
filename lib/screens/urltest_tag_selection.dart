/// Keep saved tags which the picker could not show because their profile is
/// disabled. A tag also present in an enabled profile remains editable.
List<String> preserveDisabledProfileTags(
  Iterable<String> original,
  Iterable<String> selected,
  Set<String> enabledTags,
  Set<String> disabledTags,
) {
  final result = selected.toSet();
  for (final tag in original) {
    if (disabledTags.contains(tag) && !enabledTags.contains(tag)) {
      result.add(tag);
    }
  }
  return result.toList();
}
