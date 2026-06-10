#!/usr/bin/env antigravity-spec
# Anti-Gravity / Tiro — 2026 Design Spine
# North star: Third-harmonic honesty — agents increase calibration & provenance, not polished hallucination.

# 1. ROUTER & MODES
# Classifier router
# - Label each query: CONSTRAINED | EXPLORATORY | ACTIONABLE_WRITE.
# - Implement as light intent + domain-schema matcher or small classifier model (RAD owns first pass).

# Mode semantics
# - CONSTRAINED (semi-oracle): canonical sources only; deterministic validators; strict recursion & corroboration.
# - EXPLORATORY: broad sources; lighter validators; explicit uncertainty UI.
# - ACTIONABLE_WRITE: tiered by risk; requires corroboration + approvals per tier.

# 2. CONSTRAINED PATH (SEMI-ORACLE)
# Source & validator whitelist
# - Canonical sources: org docs, schemas, canonical APIs, governed MCP servers.
# - Deterministic validators: schema checks, unit tests, static analyzers, canonical API queries.

# Attractor tests (gate semi-oracle promotion)
# - Must pass: schema validation + unit tests + canonical API check (where applicable).
# - Rule: failing any attractor test forbids “semi-oracle” label.

# N-source corroboration
# - HIGH-confidence claims require ≥3 independent confirmations.
# - At least one confirmation must be org-owned or schema-validated.

# Dual-voice output & provenance
# - Primary: concise answer + confidence band.
# - Critic: different frame and/or model, must corroborate or explicitly disagree.
# - Provenance panel: sources, timestamps, tests passed/failed, per-source confidence.

# 3. RECURSION, DAMPING & GAIN CONTROL
# Recursion policy
# - Max 2–3 verification passes on constrained queries.
# - Each pass must reduce uncertainty metric U; if U rises, trigger damping + possible escalation.

# Damping schedule
# - On rising disagreement: next-pass gain × 0.5.
# - Stop after 3 disagreement increases or net U increase → escalate to human.

# Gain budget (per-query)
# - Cap the maximum confidence change any new source/pass can contribute.
# - Lyapunov-style: only allow steps that demonstrably reduce U; otherwise damp or escalate.

# 4. MODE ISOLATION & ESCALATION
# Frame embeddings
# - Compute embeddings for required frames (e.g., SRE, CFO, Architect).
# - Mode-mixing detector: if per-frame similarity < 0.65 while confidence is high → mark MODE_MIXING + escalate.

# Escalation policies (examples)
# - missing_corroboration  → notify oncall_engineer + owner; require human_review.
# - mode_mixing            → notify team_lead; require human_review.
# - high_risk_write_request→ notify oncall_engineer + ops_manager; require human_approval.

# 5. GOVERNANCE & ACTION TIERS
# Action tiers
# - READ: no write risk.
# - LOW_RISK_WRITE: ≥1 canonical confirmation + human approval per policy.
# - HIGH_RISK_WRITE: ≥3 canonical confirmations + explicit human approval.

# Policy principles
# - No destructive action without corroboration + human approval.
# - Provenance-first: every serious claim must expose sources + test results.

# 6. OBSERVABILITY & LOGGING
# Minimal log schema
# - provenance: source_id, source_type, timestamp.
# - pass_metrics: pass_number, uncertainty_U, disagreement_metric, tokens_used.
# - tests: test_name, pass_fail.
# - outputs: primary_answer, critic_answer, per_frame_embeddings.
# - escalation: reason, time, human_action.

# Core metrics
# - precision, recall, uncertainty_reduction_per_pass, escalation_rate, latency, human_override_rate.

# 7. RAD IMPLEMENTATION PRIORITIES
# 1) Implement classifier router (CONSTRAINED | EXPLORATORY | ACTIONABLE_WRITE).
# 2) Build constrained path: canonical whitelist + deterministic validators + attractor tests.
# 3) Enforce N≥3 corroboration for high-confidence claims.
# 4) Wire dual-voice output + provenance panel + log schema above.
# 5) Enforce recursion/damping as hard architectural limits.
# 6) Run three pilots: N≥3 corroboration, damping A/B, dual-frame SRE↔CFO experiment; tune thresholds.

# 8. AGENT REGISTRY HINT (GROVE / ANTI-GRAVITY)
# - Syvva: canonical synthesis; max_passes=3; N=3 corroboration; multi-frame (SRE,CFO,Architect); escalate on MODE_MIXING or missing_corroboration.
# - RAD Gemini: rapid diagnostics; max_passes=2; N=3 corroboration; frames (SRE,Architect); escalate on high_risk_write or MODE_MIXING.

# ONE-LINE NORTH STAR
# Third tone threads the code; agents show their work in light; checks keep the flame true.
