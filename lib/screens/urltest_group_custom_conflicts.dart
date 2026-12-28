// A pure-Dart helper that detects Custom Auto Select groups which
// share the same node while using different front proxy settings.
//
// The generated VPN configuration can give one shared node outbound
// only one front proxy, so such groups may not all behave as each
// group's own setting suggests. Callers use the result to warn at
// save time, as requested in karing issue #2466.

/// One Custom Auto Select group's input data.
class PreProxyGroupTags {
  final String remark;
  final String preProxy;
  final List<String> tags;

  const PreProxyGroupTags(this.remark, this.preProxy, this.tags);
}

/// One group's front proxy setting for a shared node.
class PreProxyGroupSetting {
  final String remark;
  final String preProxy;

  const PreProxyGroupSetting(this.remark, this.preProxy);
}

/// A node tag shared by groups whose front proxy settings differ.
class PreProxySharedNodeConflict {
  final String tag;
  final List<PreProxyGroupSetting> groups;

  const PreProxySharedNodeConflict(this.tag, this.groups);
}

/// Returns one [PreProxySharedNodeConflict] per node tag that is
/// included in two or more [groups] whose [PreProxyGroupTags.preProxy]
/// settings are not all identical. An empty preProxy (no front proxy)
/// counts as its own setting. Results are sorted by tag; each
/// conflict's groups are sorted by remark and then by preProxy.
List<PreProxySharedNodeConflict> findPreProxySharedNodeConflicts(
    List<PreProxyGroupTags> groups) {
  final Map<String, Map<String, List<String>>> byTag = {};
  for (final group in groups) {
    for (final tag in group.tags) {
      byTag
          .putIfAbsent(tag, () => {})
          .putIfAbsent(group.preProxy, () => [])
          .add(group.remark);
    }
  }

  final List<PreProxySharedNodeConflict> conflicts = [];
  final List<String> tags = byTag.keys.toList()..sort();
  for (final tag in tags) {
    final Map<String, List<String>> settings = byTag[tag]!;
    if (settings.length < 2) {
      continue;
    }
    final List<PreProxyGroupSetting> entries = [];
    for (final preProxy in settings.keys) {
      for (final remark in settings[preProxy]!) {
        entries.add(PreProxyGroupSetting(remark, preProxy));
      }
    }
    entries.sort((a, b) {
      int byRemark = a.remark.compareTo(b.remark);
      if (byRemark != 0) {
        return byRemark;
      }
      return a.preProxy.compareTo(b.preProxy);
    });
    conflicts.add(PreProxySharedNodeConflict(tag, entries));
  }
  return conflicts;
}

/// Formats conflicts as one line per shared node, for example:
/// `"tag": groupA(P), groupB(Q)`. An empty preProxy renders as `-`.
List<String> formatPreProxySharedNodeConflicts(
    List<PreProxySharedNodeConflict> conflicts) {
  final List<String> lines = [];
  for (final conflict in conflicts) {
    final List<String> parts = conflict.groups.map((group) {
      final String preProxy = group.preProxy.isEmpty ? "-" : group.preProxy;
      return "${group.remark}($preProxy)";
    }).toList();
    lines.add("\"${conflict.tag}\": ${parts.join(", ")}");
  }
  return lines;
}
