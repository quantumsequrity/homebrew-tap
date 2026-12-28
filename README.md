# Homebrew packages of Quantum Sequrity

For Linux on 64-bit Intel, AMD and ARM.

| Package | What it does |
|---|---|
| [qnsqy-cbom](https://github.com/quantumsequrity/qnsqy-cbom) | Finds out where classical cryptography is being used in your systems, and what to use instead. It writes a Cryptography Bill of Materials (CBOM), fully offline. |

```sh
brew install quantumsequrity/tap/qnsqy-cbom
qnsqy-cbom scan .
```

Homebrew downloads the archive of the [signed release](https://github.com/quantumsequrity/qnsqy-cbom/releases) and compares its SHA-256 with the one in this repository.

There are also packages for apt, dnf and npm, and a container image: [all ways to install it](https://github.com/quantumsequrity/qnsqy-cbom#install).

Apache-2.0
