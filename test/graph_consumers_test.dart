import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:morphix/src/ci/ci_config.dart';

void main() {
  test('root pub get resolves checkout for Azure', () {
    final config = File('.dart_tool/package_config.json');
    final packages = jsonDecode(config.readAsStringSync())['packages'] as List;
    final checkout = packages.singleWhere((p) => p['name'] == 'checkout');
    expect(
      Directory.fromUri(config.absolute.uri.resolve(checkout['rootUri'])).uri,
      Directory('apps/checkout').absolute.uri,
    );
  });

  for (final path in ['morphix.yaml', 'morphix-azure.yaml']) {
    test('$path includes checkout in the impact graph', () {
      final graph = MorphixCiConfig.load(path).graph;
      expect(graph.enabled, isTrue);
      expect(graph.consumers, contains('apps/checkout'));
    });
  }
}
