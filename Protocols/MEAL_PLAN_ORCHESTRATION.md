# 🥗 Protocol: Meal Plan Orchestration

*Goal: Preventing physical drift through early digital freezing and coordination reminders.*

## 1. The "Frozen Plan" Lifecycle
To prevent double-buying, the weekly plan must transition through these states:
- **DRAFT**: Open for edits (Monday - Wednesday).
- **ORACLE_CHECK**: Tiro reviews for stock availability and cost.
- **FROZEN**: No more buys allowed (Thursday 9:00 AM cut-off).
- **ORDERED**: Online order placed.

## 2. Tiro's Watchdog Duties
If the system enters Thursday 09:00 without a **FROZEN** status:
- **Trigger**: `ESCALATE_TO_GREGG`.
- **Message**: "Warning: No frozen meal plan detected. High risk of uncoordinated purchase (Double-Buy)."

## 3. "Pivot Meal" Generation
When an `inventory_correction_patch` is applied (e.g., +1 extra Butterut Pumpkin):
- **Trigger**: `GENERATE_RECIPE_PIVOT`.
- **Action**: Tiro must suggest a meal that utilizes the surplus items effectively.

## 4. Stewardship
- **Master Steward**: Gregg.
- **Agent Observer**: Tiro.
- **Verification**: `corroboration: N>=1` (Gregg sign-off required for freeze).
