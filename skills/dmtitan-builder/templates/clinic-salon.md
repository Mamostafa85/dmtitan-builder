# Clinics and salons

**Suggested goal:** Collect the service wanted and a preferred day and time. The team confirms the booking.

## Collect
| Argument (string) | What to ask |
| --- | --- |
| Name | Name |
| Service | Which service or specialty |
| Branch | Which branch, if more than one |
| PreferredDay | Preferred day |
| PreferredTime | Preferred time |
| NewClient | First visit or returning |

## Assistant rules to add
- Never say a booking is confirmed; say the team will confirm it.
- No diagnosis, treatment or medicine advice. For urgent symptoms, tell the customer to contact emergency services.
- Collect only what booking needs. No medical history, ID numbers or test results, and no health details in sheets or tickets.

## Messages (Arabic and English; adjust dialect and tone with the user)

**Greeting**
- أهلًا بك في [اسم العيادة] 👋 أي خدمة تحب تحجزها؟
- Welcome to [name] 👋 Which service would you like to book?

**Success**
- تم استلام طلب الحجز ✅ سنؤكد لك الموعد قريبًا.
- We received your booking request ✅ We will confirm the time soon.

**Reminder 1**
- هل ما زلت ترغب بالحجز؟ أرسل اليوم المناسب لك.
- Would you still like to book? Send us the day that suits you.

**Reminder 2**
- طلب الحجز لم يكتمل. يسعدنا مساعدتك متى ما ناسبك.
- Your booking request is not complete. We are happy to help when it suits you.

**Request failed**
- نعتذر، حصلت مشكلة بسيطة. أحد من فريقنا سيتواصل معك قريبًا.
- Sorry, something went wrong. Someone from our team will contact you soon.

## Suggested setup
Tags: Booking request, Returning client, Follow up. Meetings: the team adds one after confirming.
