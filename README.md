# Homebrew packages of Quantum Sequrity

For macOS 11 or newer, and for Linux on 64-bit Intel, AMD and ARM.

| Package | What it does |
|---|---|
| [qnsqy-cbom](https://github.com/quantumsequrity/qnsqy-cbom) | Finds out where classical cryptography is being used in your systems, and what to use instead. It writes a Cryptography Bill of Materials (CBOM), fully offline. |

```sh
brew install quantumsequrity/tap/qnsqy-cbom
qnsqy-cbom scan .
```

Homebrew downloads the archive of the [signed release](https://github.com/quantumsequrity/qnsqy-cbom/releases) and compares its SHA-256 with the one in this repository.

The tool also comes through npm, Scoop, apt and dnf, and as a container image: [all ways to install it](https://github.com/quantumsequrity/qnsqy-cbom#install).

Apache-2.0
