# Privacy notice

Aspenik beta · version 2 · 28 November 2026

**The short version:** your messages, files, contacts and agent live on your devices. We don't have them, can't read them, and don't collect analytics.

## What stays on your devices

- Your identity keys, recovery words and the names you give yourself and your devices.
- Messages, files, groups, Personal Spaces and Work Enclave content, end-to-end encrypted between your devices and the people you talk to.
- Your agent, its model, its memory and its settings.

## What the shared services see

- **Relay access service:** your device's public key and identity log when it asks for a relay token, and your IP address. It keeps rate-limit counters and a deny list, not a log of who asked.
- **Relays:** encrypted traffic between devices that can't reach each other directly, and IP addresses. They can't read the traffic.
- **Name server:** your handle and the public key it points to are published so people can find you. Availability checks and claims are rate limited by IP address.
- **Person check:** a page run with Cloudflare Turnstile, which sees what any web page sees (such as your IP address and browser) to tell people from bots. We keep nothing from it beyond a signed pass on your device.

## Who sees your network address

Your network address (IP address) can show roughly where you are and which network you're on.

- **Trusted contacts.** When you and a contact both mark each other as trusted, your devices connect directly for messages, files and calls. Each side then sees the other's network address. Your own linked devices connect the same way.
- **Group calls.** When you join a call in a group or channel, the members who join that same call see your network address. People who don't join the call don't.
- **Everyone else** (acquaintances, strangers and group members you don't call with) reaches you only through a relay and never sees your address.
- You can turn direct connections off for this Mac in Your Devices. Then files and calls stop working, and messages go through the relay.
- Aspenik never opens ports on your router.

## What we don't do

- No analytics, telemetry, ads or tracking.
- No contact upload or address-book scanning.
- No selling or sharing of data, because we don't have it.

## Things you choose to share

- **Third-party services** you connect (for example a model provider or an enterprise agent) receive what you or your agent send them. Aspenik shows what is shared.
- **Bug reports** contain only what you paste into them.
- **Work Enclaves** follow the policies of the organisation that runs them.

## Your choices

You can change what your profile shows, release your handle, delete chats and spaces, remove the agent's model, or delete Aspenik and its data from your Mac at any time.

## Contact

- Help: support@aspenik.com
- Feedback: feedback@aspenik.com
- Public questions and bug reports: github.com/Anvaya-Inc/aspenik-beta
- Security problems: private vulnerability reporting on that page
