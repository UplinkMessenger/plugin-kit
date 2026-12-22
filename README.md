[![Uplink plugin kit · View the latest CI results](https://raw.githubusercontent.com/UplinkMessenger/Uplink/project-status/plugin-kit.svg)](https://uplinkmessenger.com/tests/?repo=plugin-kit)

[![Plugin kit CI](https://uplinkmessenger.com/ci-badges/plugin-kit.svg)](https://github.com/UplinkMessenger/plugin-kit/actions/workflows/test.yml?query=branch%3Amain)

Build a portable Uplink plugin with Dart or JSON.

**[Quick start](https://uplinkmessenger.com/docs/plugin-quick-start/)  ·  [Examples](example/)  ·  [CLI guide](GUIDE.md)**

```sh
dart pub get
dart run bin/uplink_plugin.dart init standup standup.json
dart run bin/uplink_plugin.dart build standup.json standup.uplinkplugin
```

Open **Settings → Developer → Plugins in development** in Uplink and load `standup.uplinkplugin`.

## MCP image providers

Use `const McpImagesBuilder().manifest(metadata)` for a provider supported by the host. Set the package ID to the provider ID. The builder requests only `mcp.images` and produces `rules.mcp` with that provider and the `generate_image` tool. The minimum Uplink version is 0.15.19.

Uplink handles sign-in, the connection, the image preview and the draft. The package receives no credentials, conversation data or tool results. Adding a provider requires a trusted host profile. A manifest cannot supply a URL, command, tool arguments or callbacks. Local development previews cannot authorize a generation.
