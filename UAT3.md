# Voice pilot UAT.3: installation and first call

**New installations only.** If dBee is already running, leave the installation in place and follow the [test steps](TEST.md).

## 1. Prepare the server

Ask IT to confirm:

- A fresh Linux x86_64 server with systemd, 4 vCPUs, 8 GB RAM, synchronized time, Docker Engine 24+ and Compose 2.24+. Allow 20 GB free for Docker, 5 GB for setup and extra space for recordings. The server must have no existing `/opt/dbee` directory or `voice` Compose project.
- The admin hostname resolves to the server. Give your deployment contact the hostname and the server IP reachable from MAS before requesting the installer.
- Restrict TCP 80 and 443 to admin workstations. Allow UDP 5060 and UDP 20000–20999 both ways only with approved SIP and media peers. Apply the same restrictions to Docker forwarding. Disable SIP ALG.
- Allow outbound DNS and HTTPS to `api.deepgram.com` and `api.sarvam.ai`. Obtain approval for external processing of audio, prompts and transcripts.

## 2. Install

Get `mas-install` directly from your deployment contact through the agreed secure channel. Get the SHA-256 checksum separately. The installer contains service credentials. Keep it private and restrict root and Docker access.

In the folder containing the installer, run:

```bash
sha256sum mas-install
```

Compare the entire checksum. **Stop if it differs.** If it matches, run:

```bash
chmod 700 mas-install
sudo ./mas-install
```

Optional checks before installation: `./mas-install --check` verifies the package. `sudo ./mas-install --preflight` also checks the host.

Wait for the services to become healthy. Save the admin URL. Ask IT to [trust the server certificate](IT.md#trust-the-server-certificate). Sign in as `admin` with the initial password held by your administrator in `/opt/dbee/deploy/secrets/admin_password`. Change the password immediately.

## 3. Test in the browser

Phone calling starts off. In **Agents**, configure your approved script and voice. Confirm the model is `sarvam-105b-conversations`. Open **Talk to agent** and try a short conversation using sample information.

## 4. Connect MAS in the dashboard

Confirm that MAS accepts calls from this server, supports PCMU or PCMA and has approved your caller ID. Pause campaigns, finish calls and save other edits first.

1. Open **Settings → SIP trunk**. Enter the trunk hostname or IPv4 address without a port. Signaling uses UDP 5060.
2. Select **IP allowlist** if MAS has authorized the server IP, or **Digest** and enter the SIP username and password. Re-enter the password whenever you apply Digest settings.
3. Select **Apply SIP settings**. The dashboard may briefly disconnect while the API and voice engine restart. Wait for Settings to reload and check the saved host. To disconnect later, select **Off → Disable phone calling**.
4. Add the approved caller ID in **Numbers**. In **Settings**, select it as the default caller ID and save.
5. Follow the [authorized phone test](TEST.md#2-check-one-phone-call). Verify caller ID, two-way audio and call history. The pilot supports one call at a time.

If installation or a SIP update fails, stop and contact support. Share the time, time zone and redacted error. Keep passwords, phone numbers, recordings and raw logs private.
