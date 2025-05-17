import 'package:flutter/material.dart';
import 'dart:io';

void main() async {
  final dir = Directory("lib");
  final files = await dir
      .list(recursive: true)
      .where((f) => f.path.endsWith(".dart"))
      .toList();
  const importStatement = "import 'package:flutter/material.dart';";
  final importRegex = RegExp(
      r'''^import\s+['"]package:flutter/material\.dart['"];?''',
      multiLine: true);

  final replacements = {
    RegExp(r'\bEdgeInsets\.only\(\s*left\s*:'):
        'EdgeInsetsDirectional.only(start:',
    RegExp(r'\bEdgeInsets\.only\(\s*right\s*:'):
        'EdgeInsetsDirectional.only(end:',
    RegExp(r'\bEdgeInsets\.symmetric\(\s*horizontal\s*:'):
        'EdgeInsetsDirectional.symmetric(horizontal:',
    RegExp(r'\bAlignment\.centerLeft\b'): 'AlignmentDirectional.centerStart',
    RegExp(r'\bAlignment\.centerRight\b'): 'AlignmentDirectional.centerEnd',
    RegExp(r'\bTextAlign\.left\b'): 'TextAlign.start',
    RegExp(r'\bTextAlign\.right\b'): 'TextAlign.end',
  };

  final replacementCounts = <String, int>{};
  var totalModifiedFiles = 0;

  for (final entity in files) {
    if (entity is! File) continue;

    try {
      String content = await entity.readAsString();
      bool modified = false;

      if (!importRegex.hasMatch(content)) {
        content = '$importStatement\n$content';
        modified = true;
        replacementCounts['imports'] = (replacementCounts['imports'] ?? 0) + 1;
      }

      for (final pattern in replacements.keys) {
        final matches = pattern.allMatches(content);
        if (matches.isNotEmpty) {
          replacementCounts[pattern.pattern] =
              (replacementCounts[pattern.pattern] ?? 0) + matches.length;
          content = content.replaceAll(pattern, replacements[pattern]!);
          modified = true;
        }
      }

      if (modified) {
        await entity.writeAsString(content);
        totalModifiedFiles++;
        print('✅ Updated: ${entity.path}');
      }
    } catch (e) {
      print('Error processing ${entity.path}: $e');
    }
  }

  print('\n Changes over!');
  print('All changed files: $totalModifiedFiles');
  replacementCounts.forEach((key, value) {
    print('${key.replaceAll(r'\', '')}: $value');
  });
}
