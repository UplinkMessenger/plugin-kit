import 'dart:convert';

import 'package:test/test.dart';
import 'package:uplink_plugin_kit/sdk.dart';

void main() {
  Map<String, dynamic> source() =>
      jsonDecode(jsonEncode(starterUsernames('namefinder')));
  PackParse check(Map<String, dynamic> m) => parsePackJson(m, appVersion: '');

  test(
    'a username handoff grants only the Messages header and a user input',
    () {
      final parsed = check(source());
      expect(parsed.issues, isEmpty);
      final pack = parsed.pack!;
      expect(pack.permissions, {PackPermission.tool, PackPermission.usernames});
      expect(pack.readsMessages, isFalse);
      expect(pack.tool!.slots, [ToolSlot.list]);
      expect(pack.tool!.usernameInput, 'name');
      final session = ToolSession(pack.tool!)..edit('name', ' @alice ');
      expect(session.lines['Search for'], '@alice');
      final reversed = source()
        ..['permissions'] = ['usernames.open', 'ui.tool'];
      expect(check(reversed).ok, isTrue);
      expect(
        parsePack(parsed.canonical!, appVersion: '').pack!.tool!.usernameInput,
        'name',
      );
    },
  );

  test(
    'a handoff cannot provide an endpoint, recipient, wallet action, hidden value or clipboard',
    () {
      for (final change in <void Function(dynamic, dynamic)>[
        (m, t) => t.remove('usernames'),
        (m, t) => t['usernames'] = null,
        (m, t) => t['usernames'] = {},
        (m, t) => t['usernames'] = {'input': 'unknown'},
        (m, t) => t['usernames'] = {
          'input': ['name'],
        },
        (m, t) => t['usernames']['url'] = 'https://example.org',
        (m, t) => t['usernames']['recipient'] = 'another wallet',
        (m, t) => t['usernames']['action'] = 'buy',
        (m, t) {
          t['state'] = {'other': 'alice'};
          t['usernames']['input'] = 'other';
        },
        (m, t) => t['slots'].add('conversation.composer'),
        (m, t) => t['slots'] = ['workspace.menu'],
        (m, t) => t.remove('lines'),
        (m, t) => m['permissions'].remove('usernames.open'),
        (m, t) => m['permissions'].add('wallet.sign'),
        (m, t) => m['permissions'].add('copy'),
        (m, t) => m['permissions'].add('usernames.open'),
        (m, t) {
          m['permissions'].add('copy');
          t['buttons'] = {
            'Copy': {
              'copy': ['text'],
            },
          };
        },
        (m, t) {
          m['permissions'].add('call.music');
          t['slots'] = ['call.controls'];
          t['music'] = {'provider': 'spotify'};
        },
        (m, t) => t['lines'] = {
          'Owner': [
            ['read', 'wallet.owner'],
          ],
        },
      ]) {
        final m = source();
        change(m, m['rules']['tool']);
        expect(check(m).ok, isFalse, reason: m.toString());
      }
    },
  );
}
