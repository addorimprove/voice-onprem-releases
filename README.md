# Voice pilot: setup and first call

**Before you start:** Ask IT to complete the [server checklist](IT.md). Get `activation.tar` and its passphrase from your deployment contact through separate secure channels. Keep both private.

## 1. Download three files

Sign in to GitHub with the account that has access to this repository. Open the [private release](https://github.com/addorimprove/voice-onprem-releases/releases/tag/v0.1.0-uat.1). Under **Assets**, download:

- `install.sh` — setup script
- `voice-linux-amd64.tar.age` — encrypted software (1.23 GB)
- `voice-linux-amd64.tar.age.sha256` — file checksums

Skip the **Source code** links. Copy the three downloads and `activation.tar` into the same private folder on the Linux server. Leave all four files unopened.

## 2. Install

Open a terminal in that folder and run:

```bash
chmod 600 activation.tar
sha256sum -c voice-linux-amd64.tar.age.sha256 && sudo bash install.sh activation.tar
```

Both checks should say **OK**. If `sudo` asks for a password, enter your Linux password. At **Configuration passphrase**, enter the passphrase from your deployment contact.

Wait for **all services healthy**. Save the **Admin UI** address and release directory path. No calls start automatically.

## 3. Sign in

Ask IT to [trust the server certificate](IT.md#trust-the-server-certificate). Open the **Admin UI** address and sign in as `admin`. Your server administrator can retrieve the initial password from `/opt/dbee/deploy/secrets/admin_password`. Change it after signing in.

## 4. Make one test call

1. **Numbers → Settings:** Add the approved caller ID, then set it as the default outbound number.
2. **Agents → Talk to agent:** Set up the script and voice, then try the conversation in your browser.
3. **Campaigns:** Select the agent and caller ID. Add one authorized test number and start the campaign during permitted calling hours.
4. **Call history:** Check the result and confirm that both sides heard each other.

The pilot supports **one call at a time**. If something fails, see [troubleshooting](IT.md#troubleshooting).
