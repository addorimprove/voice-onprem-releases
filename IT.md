# Server checklist

Complete these checks before [installing the voice pilot](README.md).

- [ ] Dedicated Linux x86_64 server, synchronized clock, 4 vCPUs, 8 GB RAM. Reserve 20 GB free for Docker, 5 GB for setup and extra space for recordings.
- [ ] Docker Engine 24+ and Compose plugin 2.24+. For a [UAT.3 replacement](UAT3.md), leave the original `voice` project running and verify `/opt/dbee` is unused. UAT.2 requires a fresh host.
- [ ] Admin hostname resolves to the server. The carrier can reach the configured SIP and media address.
- [ ] The carrier accepts outbound SIP calls, supports PCMU or PCMA and permits the chosen caller ID. Disable SIP ALG.
- [ ] External processing is approved: Deepgram processes audio; Sarvam processes prompts and transcripts. Restrict root and Docker access because these users can read service credentials.

On Ubuntu 24.04 with Docker installed, run:

```bash
sudo apt-get update
sudo apt-get install -y age openssl iproute2
sudo docker version
sudo docker compose version
```

For UAT.3, check that systemd, curl, Bash, GNU coreutils, gzip, openssl, awk, sed and ss are installed. Only UAT.2 requires age.

## Firewall

Apply these rules to the host and Docker forwarding before installation.

| Traffic | Allow only |
| --- | --- |
| TCP 443 and 80 | Admin workstations |
| UDP 5060 | Approved SIP signaling peers |
| UDP 20000–20999 | Approved voice media peers |
| Outbound from server and Docker `voice-egress` | DNS, approved SIP and media peers, HTTPS to `api.deepgram.com` and `api.sarvam.ai` |

## Trust the server certificate

After setup, run on the server:

```bash
sudo sh -c 'cd /opt/dbee/deploy && docker compose exec -T caddy cat /data/caddy/pki/authorities/local/root.crt' > voice-root-ca.crt
openssl x509 -in voice-root-ca.crt -noout -fingerprint -sha256
```

Send `voice-root-ca.crt` securely to authorized admin workstations. Verify the fingerprint with the administrator through a separate channel and install the certificate using your organization's trust procedure.

## Troubleshooting

| Problem | What to do |
| --- | --- |
| GitHub shows 404 | Check the release link with your deployment contact. |
| Checksum failed | Stop. Download the file again and verify the release and checksum. |
| Key check failed | Verify outbound HTTPS, quota and model access. Re-enter both keys in Settings. |
| UAT.2 decryption failed | Confirm that the activation file and passphrase match this release. |
| Call rejected | Check the carrier's permitted source IP, SIP host, credentials, number format and caller ID. |
| Audio in one direction | Check the advertised IP, NAT, media ports and SIP ALG. |

Keep the release directory and data volumes. For UAT.3, follow the [replacement steps](UAT3.md) and contact support if services fail to start.

**UAT.2 only:** If setup stopped after creating `/opt/dbee/deploy/.env`, fix the reported error, then retry:

```bash
sudo /opt/dbee/deploy/scripts/install.sh --bundle /opt/dbee/images.tar.gz
sudo sh -c 'cd /opt/dbee/deploy && docker compose ps'
```

For support, share only the timestamp, service name and redacted error. Keep activation files, passwords, phone numbers, recordings and raw logs private.
