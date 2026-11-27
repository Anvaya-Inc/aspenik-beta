# Aspenik beta

Aspenik is a private, peer-to-peer messenger with a personal AI agent. Your own devices are your node: there is no central server and no data center. This repository is for **friendly beta testers**. It holds the beta releases, the install script, the docs and your feedback. It holds no source code.

## Install or update

On a Mac with Apple silicon (M1 or later) and macOS 14 Sonoma or later, run in Terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/Anvaya-Inc/aspenik-beta/main/install.sh | bash
```

Run the same command again to update. Read [`install.sh`](install.sh) first if you like: it downloads the latest release over HTTPS, checks its SHA-256, replaces `/Applications/Aspenik.app` and opens it. It never touches your identity, contacts or messages (`~/Aspenik` and your Keychain).

The beta isn't notarised by Apple yet. That's why it installs with a script rather than a download.

## First steps

1. **Create your identity.** Then save your **recovery kit** somewhere safe. Nobody, including us, can recover your account without it.
2. **Pick a handle**, like `sunny-crane-52.aspenik.id`, so friends can find you.
3. **Invite a friend** or knock on theirs.
4. **Optional:** set up your agent. It runs a model on your Mac; Aspenik checks what your Mac can run first.

More in [docs/getting-started.md](docs/getting-started.md).

## Feedback and bugs

- [Report a bug](../../issues/new?template=bug.yml) or [share feedback](../../issues/new?template=feedback.yml).
- **Never paste private messages, recovery words, keys or other people's details into an issue.** Issues are public.
- In the app, **Your Devices → Copy details** gives safe diagnostics to paste.

## What to expect

- It's a beta: things will break, and builds come often.
- [Known limitations](docs/known-limitations.md) · [Privacy](docs/privacy.md) · [Beta terms](docs/beta-terms.md)
