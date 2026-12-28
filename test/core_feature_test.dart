import 'package:test/test.dart';
import 'package:uplink_plugin_kit/sdk.dart';

void main() {
  const declaration = {
    'id': 'torrents',
    'developer': 'matt',
    'format': coreFormat,
    'name': 'Torrents',
    'minApp': '0.17.2',
    'permissions': ['core.torrents'],
    'rules': {'core': 'torrents'},
  };

  test('only the fixed team declaration may request Torrents', () {
    expect(CoreFeature.parse(declaration), CoreFeature.torrents);
    for (final change in [
      {'developer': 'another'},
      {'name': 'Other'},
      {'minApp': '0.17.1'},
      {'format': 'ghost-plugin/1'},
      {'permissions': ['core.torrents', 'files']},
      {'rules': {'core': 'torrents', 'run': 'download'}},
      {'links': []},
      {'settings': []},
    ]) {
      expect(() => CoreFeature.parse({...declaration, ...change}), throwsFormatException);
    }
  });
}
