# Voice pilot: setup and first call

**UAT.3:** [Replace an approved pilot and configure provider keys and SIP in the dashboard](UAT3.md). A replacement permanently deletes the old pilot data. The downloads below are for UAT.2.

**Already running dBee?** [Test your existing agent](TEST.md) first. You can skip installation and leave the agent unchanged.

## UAT.2: new installations only

**Before you start:** Ask IT to complete the [server checklist](IT.md). Get `activation.tar` and its passphrase from your deployment contact through separate secure channels. Keep both private.

## 1. Download three files

Sign in to GitHub with the account that has access to this repository. Open the [private release](https://github.com/addorimprove/voice-onprem-releases/releases/tag/v0.1.0-uat.2). Under **Assets**, download:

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
2. **Agents → Talk to agent:** Set up the script and voice, confirm the LLM is `sarvam-105b-conversations`, then try the conversation in your browser.
3. **Settings → Place a test call:** Select the agent and caller ID. Enter one authorized test number with its country code and click **Place test call** during permitted calling hours.
4. **Call history:** Check the result and confirm that both sides heard each other.

The pilot supports **one call at a time**. If something fails, see [troubleshooting](IT.md#troubleshooting).
