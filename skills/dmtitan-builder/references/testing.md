# Testing

Use the preview (test chat) in the editor. Use made-up details and the name "Test - please delete". Never test with a real customer.

1. **Happy path**: greet, give each detail as a customer would, finish. Check: replies are in the right language and dialect, the success message appears.
2. **Order and corrections**: give several details in one message, then change one.
3. **Off topic**: ask a price or question the bot has no fact for. It must not invent.
4. **Human**: ask for a person.
5. **Follow-ups**: set delays to 1 and 2 minutes, chat once, stop, and confirm each reminder arrives once. Reply after reminder 1 and confirm the clock restarts. Then **set the delays back**, save, reload and check.
6. **Returning customer**: after completing once, start a new chat and go quiet. If no reminder comes, `{stop_followup}` is still `yes`: add **Set variables** `{stop_followup}` = `no` on the new thread path and test again.
7. **Data**: ask the user to open the sheet and tickets, or check them yourself if you have access. Check every column has a value.

Report three lists: passed, failed, not checked. Then ask the user to delete the test rows and tickets.
