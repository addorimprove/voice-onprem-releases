# On-prem voice pilot · Linux x86_64

[Download the encrypted installer](https://github.com/addorimprove/voice-onprem-releases/releases/download/v0.1.0-uat.1/voice-linux-amd64.tar.age) · [Release files](https://github.com/addorimprove/voice-onprem-releases/releases/tag/v0.1.0-uat.1)

This pilot runs the dialer, voice engine, admin console, database and recording storage on your server. The installer starts no calls. The pilot allows **one concurrent call**.

**Before downloading:** request `activation.tar` from your deployment contact and receive the passphrase through a separate secure channel. Keep the file private. It contains the release decryption key and your encrypted site configuration. Never attach it to a support ticket.

## 1. Prepare a dedicated server

- Linux x86_64, 4 vCPU, 8 GB RAM, synchronized clock, 20 GB free under the Docker data directory plus 5 GB for installation and space for recordings.
- Docker Engine 24+ with Compose plugin 2.24+, Bash, GNU coreutils, tar, gzip, curl, age, openssl, awk, sed and ss. On Ubuntu 24.04 with Docker already installed:

```bash
sudo apt-get update
sudo apt-get install -y age curl openssl iproute2
sudo docker version
sudo docker compose version
```

Confirm the admin DNS name resolves to the server and that the configured SIP address is reachable from your trunk. Keep the host free of existing `voice` Compose projects. Apply firewall rules including Docker forwarding rules before setup:

| Traffic | Allow only |
| --- | --- |
| TCP 443 and redirect port 80 | Admin workstations |
| UDP 5060 | Approved SIP signaling peers |
| UDP 20000–20999 | Approved RTP media peers |
| Outbound | DNS, the authorized SIP and media peers, HTTPS to `api.deepgram.com` and `api.deepinfra.com` |

Disable SIP ALG. Confirm that the trunk accepts outbound INVITEs, supports PCMU or PCMA, and permits your caller ID. Confirm authorization for external processing: audio goes to Deepgram and prompts and transcripts go to DeepInfra. The installer includes container images; calling requires provider connectivity.

## 2. Download and install

Place `activation.tar` in a private directory and open a terminal there. The following commands download the three public files. For an isolated server, transfer them from a connected workstation.

```bash
umask 077
chmod 600 activation.tar
base=https://github.com/addorimprove/voice-onprem-releases/releases/download/v0.1.0-uat.1
for f in install.sh voice-linux-amd64.tar.age voice-linux-amd64.tar.age.sha256; do
  curl -fL --retry 3 -o "$f" "$base/$f" || break
done
sha256sum -c voice-linux-amd64.tar.age.sha256
```

Proceed only after both files pass verification. Confirm the checksum file with your deployment contact through a trusted channel. Review `install.sh`, then run:

```bash
sudo bash install.sh activation.tar
```

Enter the activation passphrase when prompted. Wait for **all services healthy**. Save the release directory path printed by the installer. Keep that directory for recovery. The server retains service credentials in root-only `/opt/dbee/deploy/.env` and the protected secrets directory. Root and Docker administrators can access them.

## 3. Sign in

Export the local CA certificate on the server. Transfer it securely to authorized admin workstations, confirm its fingerprint with the server administrator and trust it using your organization's certificate procedure.

```bash
sudo sh -c 'cd /opt/dbee/deploy && docker compose exec -T caddy cat /data/caddy/pki/authorities/local/root.crt' > voice-root-ca.crt
openssl x509 -in voice-root-ca.crt -noout -fingerprint -sha256
```

Open the HTTPS address printed by the installer. Use `admin` and retrieve the initial password privately from `/opt/dbee/deploy/secrets/admin_password` as root. Change it after signing in.

## 4. Test one authorized call

1. In **Numbers**, add the approved outbound caller ID. In **Settings**, set the default outbound number. The legacy Plivo trunk field should point to your assigned SIP host.
2. In **Agents**, configure the approved script and Deepgram voice. Check the script under **Talk to agent**.
3. In **Campaigns**, select the agent and caller ID. Use a single authorized test number in the format agreed with your carrier. Start the test during permitted calling hours.
4. Check **Live calls** and **Call history**. Confirm caller ID, two-way audio, hangup and the recorded result. Verify busy and no-answer handling before expanding the pilot.

## Recovery

If the checksum fails, discard the download and fetch it again. If decryption fails, verify the release version and request the matching activation file. If installation stopped after writing `.env`, fix the reported problem and retry:

```bash
sudo /opt/dbee/deploy/scripts/install.sh --bundle /opt/dbee/images.tar.gz
sudo sh -c 'cd /opt/dbee/deploy && docker compose ps'
```

For one-way audio check the advertised address, NAT, RTP rules and SIP ALG. For a rejected call ask the carrier to check the source IP, authentication, destination format and caller ID. Share only the timestamp, redacted error and service name with support. Keep passwords, phone numbers, logs and recordings private. Do not delete volumes during troubleshooting.
