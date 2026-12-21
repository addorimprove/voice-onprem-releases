# Server checklist

Complete these checks before [installing the voice pilot](README.md).

- [ ] Dedicated Linux x86_64 server, synchronized clock, 4 vCPUs, 8 GB RAM. Reserve 20 GB free for Docker, 5 GB for setup and extra space for recordings.
- [ ] Docker Engine 24+ and Compose plugin 2.24+. No existing `voice` Compose project or `/opt/dbee` installation.
- [ ] Admin hostname resolves to the server. The carrier can reach the configured SIP and media address.
- [ ] The carrier accepts outbound SIP calls, supports PCMU or PCMA and permits the chosen caller ID. Disable SIP ALG.
- [ ] External processing is approved: Deepgram processes audio; DeepInfra processes prompts and transcripts. Restrict root and Docker access because these users can read service credentials.

On Ubuntu 24.04 with Docker installed, run:

```bash
sudo apt-get update
sudo apt-get install -y age openssl iproute2
sudo docker version
sudo docker compose version
```

For other distributions, check that Bash, GNU coreutils, tar, gzip, age, openssl, awk, sed and ss are installed.

## Firewall

Apply these rules to the host and Docker forwarding before installation.

| Traffic | Allow only |
| --- | --- |
| TCP 443 and 80 | Admin workstations |
| UDP 5060 | Approved SIP signaling peers |
| UDP 20000–20999 | Approved voice media peers |
| Outbound | DNS, approved SIP and media peers, HTTPS to `api.deepgram.com` and `api.deepinfra.com` |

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
| GitHub shows 404 | Sign in with the invited account and accept the repository invitation. Ask the deployment contact for access if needed. |
| Checksum failed | Stop. Download all three files from the same release and check again. |
| Decryption failed | Confirm that the activation file and passphrase match this release. |
| Call rejected | Check the carrier's permitted source IP, credentials, number format and caller ID. The field labeled Plivo should contain your assigned SIP host. |
| Audio in one direction | Check the advertised IP, NAT, media ports and SIP ALG. |

Keep the release directory and data volumes. If setup stopped after creating `/opt/dbee/deploy/.env`, fix the reported error, then retry:

```bash
sudo /opt/dbee/deploy/scripts/install.sh --bundle /opt/dbee/images.tar.gz
sudo sh -c 'cd /opt/dbee/deploy && docker compose ps'
```

For support, share only the timestamp, service name and redacted error. Keep activation files, passwords, phone numbers, recordings and raw logs private.
