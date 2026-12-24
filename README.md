# Spoki plugin for Claude

Work with your [Spoki](https://spoki.com) WhatsApp Business account from Claude: contacts, lists, tags, templates, campaigns, automations, tickets, and reports.

## Install

1. In Claude Code, run `/plugin` and install `spoki` from the plugin directory.
2. In [Spoki](https://app.spoki.com), open **Integrations > Spoki MCP > Request Api Key**.
3. Paste the key when Claude asks for it. Treat it like a password: anyone who has it can use your Spoki account.

To change the key later, run `/plugin` and open the settings of `spoki`.

## Examples

- "Which WhatsApp templates are approved?"
- "Find the contacts tagged VIP and put them in a list."
- "Schedule a campaign with the birthday template for my VIP list on Friday at 10."
- "Build an automation that sends a welcome message and waits one day before a follow-up."
- "How did last month's campaigns perform?"

## Skills

| Skill | What it does |
|---|---|
| `/spoki:send-message` | Sends a text or a template to a contact, or adds an internal note |
| `/spoki:create-campaign` | Creates and schedules a campaign |
| `/spoki:manage-contacts` | Finds, creates, updates, and organizes contacts |
| `/spoki:create-automation` | Builds an automation |
| `/spoki:analytics` | Shows reports and results |

## Agents

| Agent | What it does |
|---|---|
| `whatsapp-campaign-manager` | Plans a campaign from the goal to the results |
| `customer-support-setup` | Reviews your support setup and automates common answers |

## What the plugin connects to

The plugin runs no program on your computer. Claude connects to Spoki's MCP server at `https://mcp.spoki.com/v2/mcp` and sends your API key in the `X-Spoki-Api-Key` header. The data that you ask Claude to read or write goes through that server. See the [privacy policy](https://spoki.com/en/privacy-policy).

The tools come from the server, so the list depends on your account. For example, WhatsApp tools need a WhatsApp channel, and ticket tools need tickets enabled.

## Troubleshooting

- **`invalid_api_key`, or `Incompatible auth server` in Claude Code**: the key is missing, wrong, or revoked. Request another key in Spoki and update the plugin settings.
- **`No bearer access token was provided`**: no key reached the server. Set the key in the plugin settings.
- **A tool is missing**: check that the feature or channel is active on your account.

For more help, read the [Spoki MCP guide](https://support.spoki.com/en/docs/integrations/mcp-and-ai-assistants/get-started-with-spoki-mcp/) or write to support@spoki.com.

## Release a version

Raise `version` in `.claude-plugin/plugin.json` with every release. Before you merge, run `claude plugin validate .`.

## License

MIT
