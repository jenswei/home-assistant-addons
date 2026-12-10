# oPODSync

oPODSync is a self-hosted, GPodder-compatible podcast synchronization server packaged as a Home Assistant add-on.

This add-on allows podcast clients supporting the GPodder Sync API to synchronize subscriptions, episode states and listening progress through your own Home Assistant environment.

## Upstream Version

This add-on currently packages oPODSync version 0.6.0 from the official upstream project.

The upstream version is intentionally pinned to a specific release to ensure predictable upgrades.

## Features

- GPodder-compatible synchronization server
- Based on the official oPODSync project
- Persistent data storage using Home Assistant add-on storage
- Automatic database persistence across upgrades
- Optional subscription management
- FrankenPHP-based runtime
- Multi-architecture support:
  - amd64
  - armv7
  - aarch64

## Installation

1. Open **Settings → Add-ons → Add-on Store**.
2. Open the menu in the upper-right corner.
3. Select **Repositories**.
4. Add:

   ```
   https://github.com/jenswei/home-assistant-addons
   ```

5. Install **oPODSync**.
6. Start the add-on.

## Configuration

Example:

```yaml
enable_subscriptions: false
```

### enable_subscriptions

Enable or disable subscription management features provided by oPODSync.

```yaml
enable_subscriptions: true
```

Default:

```yaml
enable_subscriptions: false
```

## Network

| Port | Description |
|------|-------------|
| 8080 | Web interface and GPodder Sync API |

The Home Assistant Web UI link opens the oPODSync interface.

## Data Storage

All application data is stored in the Home Assistant add-on configuration storage and survives:

- Add-on restarts
- Add-on upgrades
- Home Assistant restarts

Stored data includes:

- User accounts
- Podcast subscriptions
- Episode state information
- Synchronization database

## Usage

After starting the add-on, open the Web UI and create a user account.

Supported clients include:

- AntennaPod
- gPodder
- Other clients implementing the GPodder Sync protocol

## Security

The add-on blocks direct access to internal application files and persistent data.

Protected resources include:

- Database files
- Session data
- Cache data
- Application internals
- Hidden and backup files

## Support

Issues and feature requests:

https://github.com/jenswei/home-assistant-addons/issues

## Upstream Project

https://fossil.kd2.org/opodsync
