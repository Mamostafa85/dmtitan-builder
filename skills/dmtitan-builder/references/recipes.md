# Recipes

## A. AI collects the customer's details
1. Trigger **New thread started** > **AI integration** (the assistant the user chose, previous messages on, Loop on).
2. One function per fact or small group, for example `Name`; `Area`; `Service`; `Quantity` and `Sizes`. Each description says when to call it: "Call as soon as the customer tells their name."
3. Under each function port, connect **Run actions > Set variables**: `{Name}` = `{ai.Name}`, and so on for every argument.
4. Add a last function with no arguments: "Call once when you have all required details." Connect it to the success message.
5. Success message: confirm in both languages, set `{stop_followup}` = `yes`, send to the Google Sheet. Then **Invite agent** (assign a tag for follow-up) and, if wanted, end chat.
6. "Request failed" port: an apology message, set `{stop_followup}` = `yes`, then invite agent.

Argument rules: use type **string** for phone numbers. Ask for the phone only if it differs from the chat number.

## B. Save to Google Sheet
The user creates the sheet with one header per column and connects Google under Settings > Integrations. In **Send data to Google Sheet**, use column labels exactly equal to the headers. Include date, time and the channel number (for WhatsApp, `{waPhoneNumber}`) if useful. Do not share the sheet publicly: it holds customer data.

## C. Follow up when the customer goes quiet
Goal: reminder 1 after 1 hour of silence, reminder 2 about 22 hours later, then a ticket. Every new customer message restarts the clock.

Blocks: trigger **New message**, delays **A** (1 hour) and **B** (22 hours), four conditions checking `{stop_followup} = yes`, two reminder messages. See the delay ports in [flow-builder.md](flow-builder.md).

| From | To |
| --- | --- |
| Trigger New message | Condition 1 |
| Condition 1, **false** | B, **cancel** input |
| B, **then** | Condition 2 |
| Condition 2, **false** | A, **cancel** input |
| A, **then** | A, main input (starts the hour again) |
| A, **run with delay** | Condition 3 |
| Condition 3, **false** | Reminder 1 message |
| Reminder 1 message | B, main input |
| B, **run with delay** | Condition 4 |
| Condition 4, **false** | Reminder 2 message, with **Create a ticket** and a sheet row |

Leave every **true** port and both **run immediately** ports empty. Do not add a separate first-message delay: "New thread started" and "New message" both fire on the first message.

## D. Ticket for unfinished requests
On reminder 2 turn on **Create a ticket**: title "No reply: {Name}", description with the collected variables and channel number, access Private, status New, priority Normal, type Query.

For completed requests, add a ticket on the success message the same way if the team works from tickets.

## E. Hand over to a person
**Invite agent** block, or an AI function "Call when the customer asks for a person, complains or is upset" connected to it. Put a short message before it. Set `{stop_followup}` = `yes`.

## F. Outside working hours
Set Settings > Working hours, then use the trigger option "Outside working hours only" for a separate greeting that still collects the request.

## G. Website forms
Use a form block only for the website widget. Add a condition so WhatsApp and social channels get questions instead.
