[![Uplink plugin kit · View the latest CI results](https://raw.githubusercontent.com/UplinkMessenger/Uplink/project-status/uplink-plugin-kit.svg)](https://uplinkmessenger.com/tests/?repo=uplink-plugin-kit)

Build a portable Uplink plugin with Dart or JSON.

**[Quick start](https://uplinkmessenger.com/docs/plugin-quick-start/)  ·  [Examples](example/)  ·  [CLI guide](GUIDE.md)**

```sh
dart pub get
dart run bin/uplink_plugin.dart init standup standup.json
dart run bin/uplink_plugin.dart build standup.json standup.uplinkplugin
```

Open **Settings → Developer → Plugins in development** in Uplink and load `standup.uplinkplugin`.
