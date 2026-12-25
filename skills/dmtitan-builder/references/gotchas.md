# Traps (seen in real builds)

## Data loss without any error
- AI values are **not saved** until copied with **Set variables**, in a Run actions block connected directly to that function's port. Otherwise tickets and sheet rows come out empty.
- A phone number typed as **number** loses its leading zero.
- A variable that nothing sets is written literally, such as {Location}.
- **Get data from Google Sheet** can overwrite variables you already collected. Do not read into a variable name you use for customer data.

## Flows
- **Duplicate is unreliable.** The copy can lose the delay "cancel" links and keep hidden "then" links that point at the original flow. Those block new links from the same port. After duplicating: reload, check every link against the original, delete stale ones, reconnect, then test.
- Editing a **shared AI assistant** changes every flow that uses it, including live ones. Before changing one, ask; a new copy per flow is safer.
- A widget can be connected to only one flow at a time.

## Messaging rules
- WhatsApp Business allows free text only within 24 hours of the customer's last message. After that only approved templates. Keep reminders inside that window.
- Meta charges for API messages, and announced charges for replies inside the window from 1 October 2026. Tell the user to check current pricing.
- Reminders do not check quiet hours. A 22 hour reminder can arrive at night. Tell the user.

## Preview (test chat) limits
- It **really writes** to the Google Sheet. Label test data "Test - please delete".
- It cannot invite an agent ("invite can't be send in preview mode").
- It has no WhatsApp number, so {waPhoneNumber} is empty.

## Access
- Some members get "Forbidden" on pages such as Tickets. Do not work around it. Ask the owner or admin to check.
