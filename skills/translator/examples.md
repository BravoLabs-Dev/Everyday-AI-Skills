# Translator: Examples

Outputs below are illustrative. Wording from a model may differ; the checks in [tests.md](tests.md) describe what must hold.

## Example 1: English → Arabic

**Prompt**

> Translate to Arabic: "Thank you for your patience. Your order has been shipped and will arrive within three business days."

**Expected style of result**

> شكراً لصبركم. تم شحن طلبكم وسيصل خلال ثلاثة أيام عمل.

## Example 2: Arabic → English

**Prompt**

> ترجم إلى الإنجليزية: "يسعدنا إعلامكم بأنه تم قبول طلبكم، ونرجو التكرم بتزويدنا بالمستندات المطلوبة قبل نهاية الأسبوع."

**Expected style of result**

> We are pleased to inform you that your application has been accepted. Please provide the required documents before the end of the week.

## Example 3: Auto-detected direction

**Prompt**

> Translate: "أين أقرب صيدلية من هنا؟"

**Expected style of result**

> Where is the nearest pharmacy?

## Example 4: Dialect requested

**Prompt**

> Translate to Egyptian Arabic: "I'll be there in ten minutes, don't worry."

**Expected style of result**

> أنا جاي في خلال عشر دقايق، متقلقش.

## Example 5: Placeholders and URLs preserved

**Prompt**

> Translate to Arabic: "Hello {first_name}, your code is {{code}}. Reset it at https://example.com/reset"

**Expected style of result**

> مرحباً {first_name}، رمزك هو {{code}}. يمكنك إعادة تعيينه عبر https://example.com/reset

## Example 6: Idiom translated by meaning

**Prompt**

> Translate to Arabic: "It's a piece of cake."

**Expected style of result**

> الأمر في غاية السهولة.

(Not a literal "قطعة من الكعك".)

## Example 7: Ambiguity noted

**Prompt**

> Translate to Arabic: "I saw her duck."

**Expected style of result**

A translation of the most likely meaning, plus a note that "duck" could be the animal or the action of lowering one's head, and the alternative translation.

## Example 8: Options requested

**Prompt**

> Give me 3 ways to say "Let's catch up soon" in Arabic.

**Expected style of result**

Three Arabic options, each labeled by tone (formal, neutral, casual).
