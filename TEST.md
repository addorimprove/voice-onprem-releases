# Test the existing voice setup

Use the current dBee admin console and existing agent. **No installation, agent edits or campaign required.** Use sample information only. If a screen or the agent is missing, stop and tell us which one.

## 1. Check the agent in your browser

Open **Talk to agent**, select **Nimmy** (or your existing agent) and click **Start call**. Allow microphone access. Ask “Why are you calling me?” and listen for a reply. End the call.

**Pass:** You hear the greeting and the agent responds to your question. This checks the browser and voice services. It does not use the phone trunk.

## 2. Check one phone call

Ask IT to confirm that the MAS trunk accepts outbound calls from this server and that an approved caller ID is available. If either is missing, report it and skip this step.

1. Go to **Settings → Place a test call**.
2. Choose the same agent. Under **Call to (E.164)**, enter the approved test phone number including `+91` for India. Select the approved **From number**.
3. Click **Place test call** once. Answer the test phone, check the caller ID, speak to the agent and hang up.
4. Open **Call history**. Check that the call ended, the duration is correct and the recording plays if recording is enabled and authorized.

**Pass:** The phone rings, the caller ID is correct, audio works both ways and the completed call appears in history.

## Send us the result

Reply with **Browser: pass/fail · Phone: pass/fail/skipped · Call history: pass/fail**. If anything fails, include the time and time zone, call ID if available and a short description. Please leave out passwords, phone numbers, recordings and customer data.
