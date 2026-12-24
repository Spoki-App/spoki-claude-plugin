---
description: Send a WhatsApp message to a contact, or add an internal note, via Spoki
---

Help the user send a WhatsApp message through their Spoki account.

1. **Find the contact.** Use `get_contacts` with `search` to find it by name or phone. If the user gives a new phone number, use `get_or_create_contact` with the country code, such as +39.
2. **Choose the type of message.**
   - **Text**: `send_text_message` with `contact_id` and `text`. WhatsApp accepts it only within 24 hours of the contact's last message.
   - **Template**: `send_template_message` with `contact_id`, `template_id`, and `variables`. Use it outside the 24-hour window. Find a template with `get_templates` and `approved_only`, then read it with `get_template` to see its variables.
   - **Internal note**: `add_note` with `contact_id` and `text`. Only operators see it.
3. **Confirm.** Show the recipient and the exact text, and wait for the user's approval. You cannot take back a sent message.
4. **Report the result**, including any error from Spoki.

To send from a specific number, find its `channel_id` with `get_account_channels`.
