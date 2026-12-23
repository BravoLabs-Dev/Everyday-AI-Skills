# Text Enhancer: Examples

Outputs below are illustrative. Wording from a model may differ; the checks in [tests.md](tests.md) describe what must hold.

## Example 1: English, default (polish)

**Prompt**

> Enhance this: "hi john, i wanted to ask if u could send me the report by friday, its kinda urgent and i need it for the meeting"

**Expected style of result**

> Hi John,
>
> Could you please send me the report by Friday? It's fairly urgent, and I need it for the meeting.

## Example 2: English, formal and concise

**Prompt**

> Make this formal and concise: "We are writing this email to let you know that we have made the decision to move the meeting that was scheduled for Tuesday to Thursday instead, because of the fact that several people are away."

**Expected style of result**

> We are moving Tuesday's meeting to Thursday because several attendees are away.

## Example 3: Arabic, polish

**Prompt**

> حسّن هذا النص: "السلام عليكم، اني اريد ان استفسر عن موعد التسليم لان الطلب تاخر كثيرا وانا بحاجة اليه ضروري"

**Expected style of result**

> السلام عليكم،
>
> أود الاستفسار عن موعد التسليم، فقد تأخر الطلب كثيراً وأنا بحاجة إليه بشكل ضروري.

## Example 4: Arabic, formal

**Prompt**

> اجعله رسمياً: "مرحبا، ابغى اعرف هل فيه وظيفة شاغرة عندكم في قسم التسويق؟"

**Expected style of result**

> تحية طيبة،
>
> أود الاستفسار عما إذا كانت هناك وظيفة شاغرة لديكم في قسم التسويق.

## Example 5: Proofread only

**Prompt**

> Proofread only, do not rephrase: "Their going to announce the new feature tomorow, which we has been waiting for."

**Expected style of result**

> They're going to announce the new feature tomorrow, which we have been waiting for.

## Example 6: Notes on request

**Prompt**

> Polish this and tell me what you changed: "their going to launch tomorow, we has been preparing for weeks"

**Expected style of result**

> They're going to launch tomorrow; we have been preparing for weeks.
>
> **Notes**
> - Fixed "their" → "they're", "tomorow" → "tomorrow", and "we has" → "we have".

## Example 7: Preserved items

**Prompt**

> Polish: "pls check https://example.com/report?id=42 and email me at sara@example.com before 3pm on 2026-03-14, the budget is $12,500"

**What must stay unchanged:** the URL, the email address, the date `2026-03-14`, and `$12,500`.
