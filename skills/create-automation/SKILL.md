---
description: Create a WhatsApp automation workflow in Spoki
---

Help the user build an automation in Spoki. An automation has triggers, which decide when a contact enters, and steps, which run in order.

1. **Understand the goal**: what starts it, what happens, and in what order.
2. **Look up what it needs**: `get_automations` for existing ones, `get_templates`, `get_tags`, `get_lists`, and `get_account_channels`.
3. **Confirm the plan.** Show the trigger, every step in order, and the steps inside each branch. Ask if the user wants a draft or an active automation. When it is active, real contacts can enter at once.
4. **Build it as a draft.**
   - `create_empty_automation`, and keep its id.
   - `get_kind_schema` for the kinds of trigger and step that you need.
   - `add_automation_trigger`.
   - `add_outbound_step` for messages, webhooks, integrations, and AI. `add_automation_step` for waits, conditions, tags, lists, and tickets.
   - For a step inside a branch, pass `parent_step_id` and `branch`.
5. **Check it** with `get_automation`, and compare it with the plan.
6. **Activate it** with `activate_automation`, only if the user confirmed an active automation.

If a step fails, read the error, fix the cause, and add the step again to the same automation.
