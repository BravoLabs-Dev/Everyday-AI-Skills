# Summarizer: Examples

Outputs below are illustrative. Wording from a model may differ; the checks in [tests.md](tests.md) describe what must hold.

## Example 1: English, short (default)

**Source text**

> The city council voted on Tuesday to extend the metro line by six kilometers, adding four new stations on the east side. Construction is expected to begin in March 2027 and finish in late 2030. The project will cost an estimated 1.2 billion dollars, funded partly by a national transport grant of 400 million dollars. Residents' groups welcomed the plan but raised concerns about construction noise and temporary road closures.

**Prompt:** `Summarize this.`

**Expected style of result**

> The city council approved extending the metro line by six kilometers with four new eastern stations, with construction planned from March 2027 to late 2030. The estimated cost is 1.2 billion dollars, including a 400 million dollar national grant. Residents support the plan but are worried about noise and road closures.

## Example 2: English, bullets

**Prompt:** `Summarize in three bullets` (same text)

**Expected style of result**

> - Council approved a six-kilometer metro extension with four new east-side stations.
> - Construction is expected from March 2027 to late 2030; estimated cost is 1.2 billion dollars, with 400 million from a national grant.
> - Residents welcome it but raise concerns about noise and temporary road closures.

## Example 3: Arabic, short

**Source text**

> أعلنت وزارة التعليم أمس عن بدء التسجيل في المنصة الإلكترونية الجديدة للمدارس اعتباراً من الأول من سبتمبر، وتهدف المنصة إلى تسهيل نقل الطلاب بين المدارس وتقليل الأوراق المطلوبة. وأوضحت الوزارة أن التسجيل مجاني ويستغرق خمس دقائق تقريباً، وأن أولياء الأمور يستطيعون متابعة الطلب من هاتفهم. وأكدت أن الدعم الفني سيكون متاحاً على مدار الساعة خلال الأسبوع الأول.

**Prompt:** `لخّص هذا النص`

**Expected style of result**

> أعلنت وزارة التعليم بدء التسجيل في منصة إلكترونية جديدة للمدارس اعتباراً من الأول من سبتمبر، بهدف تسهيل نقل الطلاب وتقليل الأوراق. التسجيل مجاني ويستغرق نحو خمس دقائق ويمكن متابعته من الهاتف، مع دعم فني على مدار الساعة في الأسبوع الأول.

## Example 4: Arabic, bullets

**Prompt:** `لخّص في نقاط` (same text)

**Expected style of result**

> - بدء التسجيل في المنصة الإلكترونية الجديدة للمدارس من الأول من سبتمبر.
> - الهدف: تسهيل نقل الطلاب بين المدارس وتقليل الأوراق.
> - التسجيل مجاني ويستغرق نحو خمس دقائق ويمكن متابعته من الهاتف.
> - دعم فني متاح على مدار الساعة خلال الأسبوع الأول.

## Example 5: Meeting notes with action items

**Source text**

> Weekly sync, Monday. Maya reported the website redesign is two days behind because of delayed images from the vendor. Omar will chase the vendor today. Lina asked to move the launch from the 12th to the 15th; the team agreed. Budget is unchanged. Omar to send the revised timeline by Wednesday. Maya to confirm the new date with marketing by Tuesday.

**Prompt:** `Short summary plus action items.`

**Expected style of result**

> The website redesign is two days behind due to delayed vendor images. The launch moves from the 12th to the 15th, and the budget is unchanged.
>
> **Action items**
> - Omar: chase the vendor today.
> - Omar: send the revised timeline by Wednesday.
> - Maya: confirm the new launch date with marketing by Tuesday.

## Example 6: Cross-language

**Prompt:** `Summarize the following English text in Arabic in two sentences:` followed by an English paragraph.

**Expected style of result:** exactly two Arabic sentences covering the main point, with numbers and names matching the source.

## Example 7: Conflicting figures flagged

**Source text:** a report that says "revenue grew 12%" in one paragraph and "revenue grew 21%" in another.

**Expected style of result:** a summary that does not silently pick one, plus a note that the source gives two different figures.
