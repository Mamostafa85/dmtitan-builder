# Chat flow builder

Flows live at /chatbot/flows. The card menu has: connect to a channel, edit flow, edit flow info, duplicate, create template, access settings, remove.

Before editing any flow, check whether a channel is connected to it. If it is, do not edit it; build a new one.

## Blocks
| Group | Blocks |
| --- | --- |
| Start | Event trigger, bot command, ice breaker |
| Talk | Message, message template, list message, form |
| Think | AI integration, condition, keyword matcher |
| Act | Run actions, delay, start another flow, invite agent, disconnect flow, end chat |
| Tools | Notes, variables, languages, settings, preview |

Add blocks from the top toolbar (hover to see the name). Connect by dragging from a port (dot) on one block to the input of the next.

## Saving
- Links save by themselves when added or removed.
- Block settings save only with the **SAVE** button in the side panel. **CLOSE** throws changes away.
- After building, reload the editor and check that blocks, links and settings are still there.

## Event trigger
Event type, plus options: during or outside working hours only, run once per thread, run once per timeframe, allow bot to overtake the chat, run only if the thread is not started, is bot-driven, or is not bot-driven.

## Message
Text (per language), attachments, buttons. Options: delay, smart delay, wait for reply, save state, disable input. It can also run actions.

## AI integration
- Use the **New experience** mode, pick the assistant, and turn on **Include previous messages to AI context**.
- **Functions**: each has a description (when the AI should call it), arguments (name, type, description, required) and "Don't break the AI loop". Each function gets its own output port.
- Options: **Loop** (keeps the conversation with the AI), single reply, voice reply, smart delay.
- There is a "request failed" port. Always connect it.

## Condition
Condition type, variable, operator, value. Has a true port and a false port. Read the operator list on screen.

## Run actions (also available inside message and invite agent blocks)
Set visitor data, send webhook, set variables, set custom fields, get data from Google Sheet, send data to Google Sheet, send email, send transcript, send Telegram message, send mobile push, send web push, create a ticket, assign tags, change flow language.

- **Set variables**: rows of Variable and Data.
- **Send data to Google Sheet**: Google Sheet ID*, then rows of Column label and Value.
- **Create a ticket**: title*, description, access*, status*, priority*, type*.

## Delay
Duration and unit.

| Port | What it does |
| --- | --- |
| Main input | Starts the block |
| **run immediately** (out) | Continues at once when the block starts |
| **run with delay** (out) | Continues after the duration |
| **cancel** (in) | Stops the waiting timer |
| **then** (out, next to cancel) | Continues after a cancel |

Read the labels on the block before connecting: "run immediately" and "then" are different ports.

## Invite agent
Assign agent (none, auto, or a member), department, timeout, actions. Does not work in preview.

## Variables
Written as {Name}. AI function values arrive as {ai.argument}. A variable that was never set is printed as written, for example {Location}.
