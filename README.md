# Aspenik beta

Aspenik is a private, peer-to-peer messenger with a personal AI agent. Your own devices are your node: there is no central server and no data center. This repository is for **friendly beta testers**. It holds the beta releases, the install script, the docs and your feedback. It holds no source code.

## Install or update

On a Mac with Apple silicon (M1 or later) and macOS 14 Sonoma or later, run in Terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/Anvaya-Inc/aspenik-beta/main/install.sh | bash
```

Run the same command again to update. Read [`install.sh`](install.sh) first if you like: it downloads the latest release over HTTPS, checks its SHA-256, replaces `/Applications/Aspenik.app` and opens it. It never touches your identity, contacts or messages (`~/Aspenik` and your Keychain).

The beta isn't notarised by Apple yet. That's why it installs with a script rather than a download. In the app, **You › About & help › Check for updates** runs the same command for you.

## Uninstall

```bash
curl -fsSL https://raw.githubusercontent.com/Anvaya-Inc/aspenik-beta/main/uninstall.sh | bash
```

It asks before deleting anything. It removes the app **and everything Aspenik keeps on this Mac**: your identity, messages and files here, downloaded AI models, Keychain keys and the login item. Your other devices aren't affected, and your 24 recovery words bring your identity back on any Mac.

## First steps

1. **Agree to the terms.**
2. **Create your identity** and save your **24 recovery words**: print them or save them as a PDF kept offline. Nobody, including us, can recover your identity without them.
3. **Stay reachable:** keep Aspenik in the menu bar and allow notifications.
4. **Pick a handle**, like `sunny-crane-52.aspenik.id`, so friends can find you.
5. **Optional:** set up your agent. Aspenik checks what your Mac can run first, and works fully as a messenger without it.
6. **Invite a friend:** the invite message includes the install command.

Aspenik is a network, so it's empty until someone you know joins. Start together with a friend or two. If you have a Mac that's often on, make it your anchor: it holds your messages while your other devices sleep.

More in [docs/getting-started.md](docs/getting-started.md).

## Feedback and bugs

- [Report a bug](../../issues/new?template=bug.yml) or [share feedback](../../issues/new?template=feedback.yml).
- **Never paste private messages, recovery words, keys or other people's details into an issue.** Issues are public.
- In the app, **You › About & help** has the same links, and **Your Devices → Copy details** gives safe diagnostics to paste.
- **Need help?** Email **support@aspenik.com**.
- **Rather not use GitHub, or it's private?** Email **feedback@aspenik.com**. Email isn't end-to-end encrypted, so still leave out recovery words and keys.
- **Security problems:** report them privately with **Report a vulnerability** on the [Security tab](../../security), not in an issue.

## What to expect

- It's a beta: things will break, and builds come often.
- [Known limitations](docs/known-limitations.md) · [Licence (EULA)](docs/eula.md) · [Terms of Use](docs/terms.md) · [Privacy](docs/privacy.md)
