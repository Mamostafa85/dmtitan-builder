# Platform map and how to create each thing

Recorded December 2026 on version 1.8.59. Fields marked * are required. Some accounts see fewer pages, based on plan and permissions.

Base address: https://flow.dmtitan.tech

## Main menu
| Page | Path |
| --- | --- |
| Dashboard | / |
| Form data | /form-data |
| Chat (inbox) | /chat |
| Campaigns | /campaigns |
| Chat flows | /chatbot/flows |
| Visitors | /visitors |
| Contacts | /contacts |
| Organizations | /organizations |
| Tickets | /tickets |
| Tasks | /tasks |
| Meetings | /meetings |
| Knowledge base | /knowledge-base |
| Settings | /settings |

The **Create new** button in the top bar adds a contact, organization, ticket, task or meeting from any page.

## Records
| To create | Where | Fields |
| --- | --- | --- |
| Contact | Create new > contact | Name*, email, phone, organizations, assigned agent, image |
| Organization | Create new > organization | Title*, description, website, phone, fax, contacts, assigned agent |
| Ticket | Create new > ticket | Requester*, title*, description, status*, priority*, type, assigned agent, public access |
| Task | Create new > task | Title*, deadline*, description, contacts, assigned agent, status, priority |
| Meeting | Create new > meeting | Title*, from*, duration*, contacts, agents, location, location link, description, status, priority |

## Organising
| To create | Where | Fields |
| --- | --- | --- |
| Tag | Settings > Tags (/settings/tags) > Add new tag | Tag* |
| Custom field | /settings/custom-fields > Add new custom field | Name*, type*, description |
| Chat folder | /settings/chat-folders > Add chat folder | Name* |
| Department | /settings/departments > Add a department | Title*, description; then Manage members |
| Human member | /settings/chat-agents > Add member > Human agent | Email*. Sends an invitation, so ask first |
| AI agent member | /settings/chat-agents > Add member > AI agent | AI assistant* |
| Quick reply | /settings/live-chat-quick-replies > Add new quick reply | Shortcut, content, visibility. Never put passwords in one |

## AI
| To create | Where | Fields |
| --- | --- | --- |
| AI provider | /settings/ai-providers > Add provider | Title, provider*, default model*, API key*, shared access. The user types the key |
| AI assistant | /settings/assistants > Add assistant | Provider, name*, instructions*, model*, files (up to 4), knowledge base, default assistant |
| MCP server | /settings/mcp-servers > Add MCP server | URL*, label*, description, authentication. Gives the AI outside tools, so ask first |

Always use the cheapest model: see [ai-assistant.md](ai-assistant.md). Assistants accept PDF, DOCX, PPTX, TXT and CSV files, listed web pages (added one by one) and the knowledge base.

## Forms
/settings/forms > Add new form. Name*, header, success and fail content, captcha. Actions on success: email, web push, create ticket, save to Google Sheet, webhook, redirect. Forms work only in the website live chat, so give other channels a different path.

## Website widget
/settings/widgets > Add widget: name*, domain*, allow listed domains only. Other pages under Widget settings: Channels, Button, Menu, Prompt messages, Live chat provider, Live chat widget, Live chat settings, Branding, Unified widget, Advanced. Every website using the widget must be on the allowed list. Deleting a widget also deletes its messages and contacts for good.

## Channels
/settings/live-chat-integrations > Add new channel: web widget, WhatsApp (app), WhatsApp Business, WhatsApp QR, Instagram, Messenger, Twilio SMS, Twilio WhatsApp, Telegram, Viber, Line, WeChat, Zalo, Evolution API, Email, API channel. The user signs in to Meta or the other provider themselves and types any token.

A flow is connected to a channel from the flow card menu on /chatbot/flows.

## Campaigns and WhatsApp templates
/campaigns > Create campaign: title, template*, recipients (CSV, contacts, JSON link, Google Sheet), then save only, run now or schedule. Campaigns send real messages: ask first, and only to people who agreed to receive them.

WhatsApp templates are reviewed by Meta. Marketing or utility. Body required and cannot start or end with a variable. Optional header and footer, up to 10 buttons. A sent or approved template cannot be edited; a deleted approved name is blocked for 14 days.

## Knowledge base
/knowledge-base > Edit knowledge base > Add article, then Save. Settings (logo, own domain) at /settings/knowledge-base. Published public articles are visible to anyone.

## Other settings
| Setting | Path |
| --- | --- |
| Brand | /settings/brand |
| Working hours (general, main schedule, overrides) | /settings/working-hours |
| Integrations: Google Sheets, Twilio, Telegram, reCaptcha, Turnstile, Perfex CRM, Freshsales | /settings/integrations |
| Email settings, email templates | /settings/emails, /settings/email-templates |
| Conversations, appearance | /settings/conversations, /settings/appearance |
| Tickets: statuses, priorities, types, auto assign, public page language | /settings/tickets |
| Notifications, apps | /settings/notifications, /settings/apps |
| API keys and webhooks | /settings/api |

## Public API (only if the user asks for integration work)
Keys and webhooks are under Settings > API settings. Requests send the key in an x-api-key header. The API can delete data, so guard keys like admin passwords. If you need the address or endpoints, ask DM Titan support. Do not guess them.
