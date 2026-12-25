# Home services

**Suggested goal:** Collect the request with measurements, or book a site visit.

## Collect
| Argument (string) | What to ask |
| --- | --- |
| Name | Customer name |
| Area | City and district |
| Service | Which service |
| Quantity | How many pieces or rooms |
| Sizes | Measurements, or "needs site visit" |
| VisitTime | Preferred day and time, if a visit is needed |

## Assistant rules to add
- If the customer has no measurements, offer a site visit.
- Do not quote a final price before measurements are confirmed.

## Messages (Arabic and English; adjust dialect and tone with the user)

**Greeting**
- أهلًا بك في [اسم النشاط] 👋 كيف نقدر نخدمك؟
- Welcome to [business name] 👋 How can we help?

**Success**
- تم استلام طلبك ✅ فريقنا سيتواصل معك قريبًا.
- We received your request ✅ Our team will contact you soon.

**Reminder 1**
- لسه معنا؟ أرسل ردك ونكمل طلبك من مكان ما وقفنا.
- Still with us? Reply and we will continue from where we stopped.

**Reminder 2**
- طلبك لم يكتمل بعد. لو المقاسات غير متوفرة نقدر نرتب معاينة.
- Your request is not complete yet. If you do not have measurements, we can arrange a visit.

**Request failed**
- نعتذر، حصلت مشكلة بسيطة. أحد من فريقنا سيتواصل معك قريبًا.
- Sorry, something went wrong. Someone from our team will contact you soon.

## Suggested setup
Tags: New request, Needs visit, Follow up. Custom fields: Service, Area.
