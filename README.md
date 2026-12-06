# .dotfiles

Cross-platform shell, editor, terminal, and user-tool configuration.

## Linux development VM

System packages and services are installed by the `kittycloud` Ansible profile. After cloning this repository to `~/.dotfiles`, run:

```bash
./setup-dev.sh --profile full
```

This applies the Stow packages and installs the runtime/tool versions in `.config/mise/config.toml`. Use `--profile dotfiles` to apply links only. The Ansible profile handles system-level optional profiles such as containers, cloud/IaC, browser testing, and Claude Code. The script does not copy credentials or authenticate to providers; sign-in is done interactively on the VM.

Mise follows project `.java-version` and `.nvmrc` files. The global defaults are Java 25, Node 26.14.0, pnpm 11.1.1, and OpenCode 2.2.5. Project `.java-version` and `.nvmrc` files override the Java and Node defaults. Ansible installs Claude Code from its signed Ubuntu package repository; authenticate interactively after provisioning.

The existing `setup.sh` remains available for the previous cross-platform package bootstrap. New Linux VM provisioning should use Ansible for system packages, then `setup-dev.sh` for user configuration and runtimes.
