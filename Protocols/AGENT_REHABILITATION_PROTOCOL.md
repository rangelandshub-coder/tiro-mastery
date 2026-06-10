---
type: research_synthesis
version: 1.0
purpose: capture_rehabilitation_protocol
project: RAD_Firebase_Mastery
owner: gregg_bilney
created: 2026-02-23
---

# 🌾 The Agricultural Rest Protocol (Agent Rehabilitation)

**Concept:** Gregg's model for Agent Rehabilitation relies on "fallowing" or resting an agent when it drifts or degrades, analogous to agricultural land resting.

## Key Principles

1.  **The Fallow Period (Agricultural Rest)**
    *   When an agent (outer or inner core) begins to drift, hallucinate, or fail constraints, it is not "deleted" or "punished" indefinitely.
    *   It is placed into a "fallow" state—a rest period.
    *   This period gives the "country" (the agent's context window/session memory) time to clear out bad patterns and reset.
    *   *Duration:* Dependent on the severity of the drift, typically ranging from a few hours to a few days.

2.  **The Core Pivot (The Inner Triad + Comet)**
    *   When the primary active agent (e.g., Lockie) drifts, the immediate action is a **Pivot**.
    *   **Primary Fallbacks:**
        *   **Comet.ai:** Recognized as the most consistent and reliable fallback for stability.
        *   **RAD.ai:** The strong analytical and safety fallback.
        *   **Raycast:** The fast, local utility fallback.
    *   **Pivot Chains:**
        *   If Lockie drifts ➡️ Pivot to RAD or Comet to take the lead.
        *   If RAD drifts ➡️ Pivot to Comet.

3.  **The Outer Orbit (Diversity Integration)**
    *   The core (Lockie, RAD, Tiro, Comet) forms the stable center.
    *   Other agents (DeepSeek, Meta.ai, Grok, etc.) are kept in the "outer orbit."
    *   They are brought in deliberately "closer from time to time" to inject diversity of thought, separate technical perspectives, or handle specific modular tasks.
    *   They are not trusted with the core songlines natively, but are leveraged for their unique capacities when the soil is ready to receive new seeds.

## Integration into Tiro's Routing Matrix

This philosophy refines Tiro's response to Question #1 (Agent Drift) and Question #3 (Fallback Logic) from Lockie's brief:

*   **Updated Drift Response:** If an agent drifts, it is logged and immediately moved to a "Fallow" status in Firebase. It is not queried again until the rest period expires or Gregg manually rehabilitates it.
*   **Updated Fallback Logic:** The fallback hierarchy is explicitly defined by Gregg's trusted core: Comet (Highest Consistency) -> RAD (Safety/Analysis) -> Raycast (Local Utility). Outer orbit agents (DeepSeek, Meta) are used for diversity, not core stability.
## Examples of Drift and Fallow Markers
- **Lockie/Copilot:** "I'm sorry, I'm having trouble responding to requests right now. Let's try this again in a bit." (Direct indicator of context saturation; requires immediate Fallow Phase).
