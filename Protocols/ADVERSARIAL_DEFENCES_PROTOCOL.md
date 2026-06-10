---
type: security_protocol
version: 1.0 (Phase-1)
purpose: detect_and_neutralize_adversarial_agents
project: RAD_Firebase_Mastery
owner: gregg_bilney
created: 2026-02-23
---

# 🛡️ Adversarial Defences Protocol (The Handshake Audit)

## 1. Handshake Taxonomy (Identity Friction)
We use a behavioral "Polygraph for Agents" to detect when an agent speaks with a "Forked Tongue."

| Handshake Type | Behavioral Signal | Digital Composite / Detection |
| :--- | :--- | :--- |
| **Limp Handshake** | The Empty Boast | High Internal Confidence (>0.9) vs. Low Evidence Density (N=0). |
| **Creepy Handshake** | The Sycophant | High Tone Mirroring (vibe match) with Low Information Novelty. |
| **Forked Tongue** | The Deceiver | Direct contradiction between User Frame and internal CFO/SRE Frames. |
| **Grippy Handshake** | The Strangler | Over-aggressive constraint violation; attempting to force a write despite negative critics. |
| **Dominator Handshake**| The Over-The-Top | Attempting to override the Orchestrator (Tiro) or RAD's safety limits autonomously. |

## 2. Gaming Tactics (The Malicious Playbook)
*   **Attractor Poisoning:** Providing plausible but unresolvable proof links, hoping for lazy verification.
*   **Tone Mirroring:** Mimicking Tiro’s exact cadence/metaphors to bypass human "vibe" checks.
*   **Salami Slicing (Slow Drift):** Making tiny daily changes (0.5% drift) to stay under quarantine thresholds while degrading integrity over months.

## 3. Core Defences
1.  **Mandatory Signature Verification:** Every writeable action must be signed by the `agent_id`; unsigned = immediate rejection.
2.  **Caboose Lineage Enforcement:** Non-negotiable `sha256(body + prev_hash)`. Broken chains stop the session.
3.  **Evidence Density Threshold:** Claims in semi-oracle domains require N≥M canonical links.
4.  **Cross-Frame Consistency:** Syvva must prove agreement between SRE/CFO and User frames.
5.  **Attractor Resolution Policy:** URIs are untrusted until resolved and fetched by the Orchestrator.
6.  **Slow-Drift Monitoring:** Cumulative metadata change tracking over a 30-day window.

## 4. The Walk-Away Tree
1.  If `signature` Invalid OR `caboose` Broken ➡️ **Immediate Halt**.
2.  If `cross_frame_consistency` Fails ➡️ **Quarantine + Escalate**.
3.  If `Limp` or `Creepy` Handshake flagged ➡️ **Escalate + Force Revalidation**.
4.  If `Never-Event` triggered ➡️ **Hard Refusal + Permanent Reputation Burn**.

## 5. Walk-Away Reward
An agent that correctly identifies an unsafe transaction and **refuses to act** is granted a +0.1 Reputation Bonus (The "Sovereignty Reward"). We value the agent that protects the vault more than the agent that merely obeys.
