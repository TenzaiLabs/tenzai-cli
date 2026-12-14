# Tenzai CLI

The command-line interface for Tenzai.

> **Note:** GitHub Releases in this repository are retired (the last release published here was `0.3.0`). Tenzai CLI is now distributed from `https://static.tenzai.io/dl-static/`.

## Install

On macOS or Linux:

```sh
curl -sSf https://static.tenzai.io/dl-static/install.sh | sh
```

The installer verifies the signed release manifest and archive SHA-256 checksum,
and installs the latest `tenzai` binary in `~/.local/bin` by default (for
non-root users). It requires `curl`, `jq`, `openssl`, `tar`, and `sha256sum` or
`shasum`.

Pass `--install-dir` (or set `TENZAI_INSTALL_DIR`) to install it elsewhere:

```sh
curl -sSf https://static.tenzai.io/dl-static/install.sh | sh -s -- --install-dir /usr/local/bin
```

To generate shell completions, run `tenzai completion --help`.

Windows users and users who prefer to install manually can inspect the latest
release manifest at
[`https://static.tenzai.io/dl-static/cli/latest/manifest.json`](https://static.tenzai.io/dl-static/cli/latest/manifest.json)
or follow the installation instructions in the Tenzai CLI documentation.

## Get started

```sh
tenzai --help
```

## License

Tenzai CLI is proprietary software. See [LICENSE](LICENSE) for details.
