# Testing

Use the preview (test chat) in the editor. Use made-up details and the name "Test - please delete". Never test with a real customer.

1. **Happy path**: greet, give each detail as a customer would, finish. Check: replies are in the right language and dialect, the success message appears.
2. **Files**: ask three questions answered only in the uploaded files. Answers must match the files. Also check it sounds like a person at this business, not a form.
3. **Order and corrections**: give several details in one message, then change one.
4. **Off topic**: ask a price or question the bot has no fact for. It must not invent.
5. **Human**: ask for a person.
6. **Follow-ups**: set delays to 1 and 2 minutes, chat once, stop, and confirm each reminder arrives once. Reply after reminder 1 and confirm the clock restarts. Then **set the delays back**, save, reload and check.
7. **Returning customer**: after completing once, start a new chat and go quiet. If no reminder comes, `{stop_followup}` is still `yes`: add **Set variables** `{stop_followup}` = `no` on the new thread path and test again.
8. **Data**: ask the user to open the sheet and tickets, or check them yourself if you have access. Check every column has a value.

Report three lists: passed, failed, not checked. Then ask the user to delete the test rows and tickets.
