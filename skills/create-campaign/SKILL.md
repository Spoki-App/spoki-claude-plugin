---
description: Create and schedule a WhatsApp marketing campaign via Spoki
---

Help the user create a WhatsApp campaign in Spoki.

1. **Choose a template.** Campaigns need an approved template. List them with `get_templates` and `approved_only`, and show the full text with `get_template`.
2. **Choose the recipients.** Show the lists with `get_lists`. To build a list, preview the contacts with `search_contacts_advanced`, then use `create_list_from_filters`.
3. **Choose the name and the send time.** Use the time zone from `get_account_info`. `get_upcoming_events` shows holidays and events to plan around.
4. **Confirm.** Show the template text, the lists with their number of contacts, and the send time. Say that messages use credit. Wait for the user's approval.
5. **Create it** with `create_campaign`: `name`, `template_id`, `lists`, `scheduled_datetime`, and `status`. Pass `status` as `scheduled` to schedule it. Without it, Spoki saves a draft that is not sent. Include the UTC offset in the time, such as `2027-06-01T10:00:00+02:00`.
6. **Check it** with `get_campaign`: compare the status and the send time with the plan. Later, `get_campaign_performance` shows the messages sent, delivered, read, and failed.
