# Voice pilot UAT.3: replacement and first call

**Complete reset of an approved, dedicated `0.1.0-mascallnet` pilot only.** This permanently deletes the previous installation, database, recordings, agents, settings, certificates and metrics. No backup is made. If you need to keep anything, stop here. For a routine test, follow the [test steps](TEST.md).

## 1. Prepare the server

Ask IT to confirm:

- Linux x86_64 with systemd, 4 vCPUs, 8 GB RAM, synchronized time, Docker Engine 24+ and Compose 2.24+. Allow 20 GB free for Docker, 5 GB for setup and extra space for recordings. The original `voice` project must be running. `/opt/dbee` must be unused.
- Schedule downtime, block new calls, finish active calls and pause campaigns. Confirm there are no production sites, shared routes or unrelated files in the old installation. Have approved Deepgram and Sarvam API keys ready.
- Restrict TCP 80 and 443 to admin workstations on the private network. Allow UDP 5060 and UDP 20000–20999 both ways only with approved SIP and media peers. Apply the same restrictions to Docker forwarding. Disable SIP ALG.
- Allow outbound DNS and HTTPS to `api.deepgram.com` and `api.sarvam.ai` from both the server and the Docker `voice-egress` network. Obtain approval for external processing of audio, prompts and transcripts.

## 2. Install

Use the command supplied for your host by your deployment contact. It downloads [the Linux installer](https://github.com/addorimprove/voice-onprem-releases/releases/download/v0.1.0-uat.3/mas-replace-linux-amd64), verifies the SHA-256 checksum and starts the replacement. No activation file is needed. Keep root and Docker access restricted.

1. Check the server name, dashboard IP, old directory and advertised SIP/RTP IP. If any are wrong, cancel. Type `ERASE MAS PILOT` only when authorized to delete the old data. This stops the old services.
2. Keep the terminal open. When the dashboard starts, ask IT to [trust the new server certificate](IT.md#trust-the-server-certificate). Sign in as `admin` using the initial password your administrator can retrieve from `/opt/dbee/deploy/secrets/admin_password` in a second terminal. Change it immediately.
3. In **Settings → AI provider keys**, enter both keys and select **Verify and save keys**. Deepgram generates and transcribes a short greeting. Sarvam answers a sample prompt. Charges may apply. If verification fails, correct the issue and retry here. Saved keys are hidden. Host and Docker administrators can access them.
4. Once the keys and services pass verification, the installer deletes the old data. Wait for the terminal to confirm completion. If the terminal closed while waiting for keys, run the same command again to resume cleanup.

If startup fails after the old services stop, leave the directories and volumes intact and contact support. Recovery is manual. Do not prune Docker.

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
