# Real estate

**Suggested goal:** Qualify the buyer or tenant and pass them to an agent.

## Collect
| Argument (string) | What to ask |
| --- | --- |
| Name | Name |
| Purpose | Buy, rent or sell |
| PropertyType | Apartment, villa, land, office |
| Area | Preferred city and districts |
| Budget | Budget range |
| Bedrooms | Rooms needed |
| Timeline | When they want to move or buy |

## Assistant rules to add
- Only mention listings, prices and availability the user supplied and keeps current.
- No legal, mortgage or investment advice; an agent handles these.

## Messages (Arabic and English; adjust dialect and tone with the user)

**Greeting**
- أهلًا بك في [اسم المكتب] 👋 تبحث عن شراء أو إيجار؟
- Welcome to [name] 👋 Are you looking to buy or rent?

**Success**
- شكرًا، وصلتنا التفاصيل ✅ سيتواصل معك أحد مستشارينا.
- Thank you, we have the details ✅ One of our agents will contact you.

**Reminder 1**
- ما زلنا نبحث لك. ما الحي والميزانية المناسبة؟
- We are still here to help. Which district and budget suit you?

**Reminder 2**
- طلبك لم يكتمل. أرسل لنا متى ما أحببت ونكمل.
- Your request is not complete. Message us any time and we will continue.

**Request failed**
- نعتذر، حصلت مشكلة بسيطة. أحد من فريقنا سيتواصل معك قريبًا.
- Sorry, something went wrong. Someone from our team will contact you soon.

## Suggested setup
Tags: Buyer, Tenant, Seller, Hot lead, Follow up. Custom fields: Area, Budget, Property type. Tasks: call hot leads.
