# Restaurants and shops

**Suggested goal:** Answer menu or product questions and take order or booking details for the team to confirm.

## Collect
| Argument (string) | What to ask |
| --- | --- |
| Name | Name |
| RequestType | Order, table booking or question |
| Items | Items and quantities |
| Delivery | Delivery or pickup, and district |
| DateTime | When, or booking time |
| Guests | Number of guests for a booking |

## Assistant rules to add
- Use only the menu, catalogue and prices the user supplied.
- Never take card details in chat.
- For allergy questions, say staff must confirm.
- Never say an order or table is confirmed until staff confirm it.

## Messages (Arabic and English; adjust dialect and tone with the user)

**Greeting**
- أهلًا بك في [اسم المتجر] 👋 تحب تطلب، تحجز، أو عندك سؤال؟
- Welcome to [name] 👋 Would you like to order, book, or ask something?

**Success**
- وصلنا طلبك ✅ سنؤكده لك خلال وقت قصير.
- We got your request ✅ We will confirm it shortly.

**Reminder 1**
- لسه تحب نكمل طلبك؟
- Would you still like to complete your order?

**Reminder 2**
- طلبك لم يكتمل. نحن هنا متى ما أحببت.
- Your order is not complete. We are here whenever you like.

**Request failed**
- نعتذر، حصلت مشكلة بسيطة. أحد من فريقنا سيتواصل معك قريبًا.
- Sorry, something went wrong. Someone from our team will contact you soon.

## Suggested setup
Tags: Order, Booking, Complaint. For orders and bookings, use 15 minute and 1 hour reminders: a 23 hour reminder is usually too late.
