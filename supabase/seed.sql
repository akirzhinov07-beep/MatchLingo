insert into level_test_questions (level, prompt, options, correct_option_id, skill) values
('A1', 'She ___ a student.', '[{"id":"a","text":"is"},{"id":"b","text":"are"},{"id":"c","text":"am"},{"id":"d","text":"be"}]', 'a', 'grammar'),
('A1', '___ you like coffee?', '[{"id":"a","text":"Are"},{"id":"b","text":"Does"},{"id":"c","text":"Do"},{"id":"d","text":"Is"}]', 'c', 'grammar'),
('A2', 'I ___ to the cinema yesterday.', '[{"id":"a","text":"go"},{"id":"b","text":"went"},{"id":"c","text":"goes"},{"id":"d","text":"gone"}]', 'b', 'grammar'),
('A2', 'There ___ some milk in the fridge.', '[{"id":"a","text":"is"},{"id":"b","text":"are"},{"id":"c","text":"be"},{"id":"d","text":"am"}]', 'a', 'grammar'),
('B1', 'By the time we arrived, the film ___ already started.', '[{"id":"a","text":"has"},{"id":"b","text":"had"},{"id":"c","text":"was"},{"id":"d","text":"is"}]', 'b', 'grammar'),
('B1', 'If I ___ more time, I would learn another language.', '[{"id":"a","text":"have"},{"id":"b","text":"had"},{"id":"c","text":"will have"},{"id":"d","text":"having"}]', 'b', 'grammar'),
('B2', 'She suggested ___ the meeting until Friday.', '[{"id":"a","text":"to postpone"},{"id":"b","text":"postponing"},{"id":"c","text":"postpone"},{"id":"d","text":"postponed"}]', 'b', 'grammar'),
('B2', 'No sooner ___ the office than it started raining.', '[{"id":"a","text":"I left"},{"id":"b","text":"had I left"},{"id":"c","text":"I had left"},{"id":"d","text":"did I left"}]', 'b', 'grammar'),
('C1', 'Had I known about the delay, I ___ earlier.', '[{"id":"a","text":"would leave"},{"id":"b","text":"would have left"},{"id":"c","text":"had left"},{"id":"d","text":"left"}]', 'b', 'grammar'),
('C1', 'The report, ___ conclusions were widely disputed, was withdrawn.', '[{"id":"a","text":"which"},{"id":"b","text":"whose"},{"id":"c","text":"that"},{"id":"d","text":"who"}]', 'b', 'grammar'),
('C2', 'Rarely ___ such a compelling argument been presented.', '[{"id":"a","text":"has"},{"id":"b","text":"have"},{"id":"c","text":"had"},{"id":"d","text":"was"}]', 'a', 'grammar');

-- Grammar curriculum starter set: 3 topics per CEFR level.

insert into grammar_topics (id, level, slug, title, summary, content_md, sort_order) values
('00000000-0000-0000-0000-000000000101', 'A1', 'a1-to-be-present-simple', 'To be и Present Simple',
 'Базовый глагол to be и настоящее простое время для привычных действий и фактов.', $md$
Глагол **to be** (am / is / are) используется для описания людей, предметов и состояний: *I am a student.*, *She is tired.*, *They are from Spain.*

**Present Simple** описывает привычные действия, факты и распорядок дня. Для he/she/it к глаголу добавляется -s: *He works in a bank.*, *She lives in Moscow.*

Отрицание образуется с помощью do not / does not + глагол в начальной форме: *I do not like coffee.*, *He does not play football.*

Вопрос строится с do/does в начале: *Do you speak English?*, *Does she work here?*
$md$, 1),
('00000000-0000-0000-0000-000000000102', 'A1', 'a1-articles', 'Articles: a / an / the',
 'Неопределённый артикль a/an, определённый артикль the и случаи без артикля.', $md$
**a / an** — неопределённый артикль, используется перед исчисляемыми существительными в единственном числе, когда речь идёт о чём-то одном из многих: *a book*, *a car*.

**an** ставится перед словами, начинающимися со звука гласной (важен звук, а не буква): *an apple*, *an hour* (буква h не произносится).

**the** — определённый артикль, используется, когда понятно, о каком именно предмете идёт речь: *The book on the table is mine.*

Артикль не используется перед неисчисляемыми существительными и существительными во множественном числе в общем смысле: *I like dogs.*, *Water is important.*
$md$, 2),
('00000000-0000-0000-0000-000000000103', 'A1', 'a1-there-is-are', 'There is / There are',
 'Конструкции для описания наличия предметов: единственное и множественное число.', $md$
**There is** используется с существительными в единственном и неисчисляемыми числе: *There is a cat in the garden.*, *There is some milk in the fridge.*

**There are** используется с существительными во множественном числе: *There are two cats in the garden.*

Отрицание: *There is not / There are not*: *There is not any milk left.*

Вопрос: *Is there / Are there*: *Is there a shop nearby?*, *Are there any tickets left?*
$md$, 3),

('00000000-0000-0000-0000-000000000201', 'A2', 'a2-past-simple', 'Past Simple',
 'Простое прошедшее время: правильные и неправильные глаголы.', $md$
**Past Simple** описывает завершённые действия в прошлом. Правильные глаголы образуют форму прошедшего времени с окончанием -ed: *visit → visited*, *work → worked*.

Многие часто используемые глаголы — неправильные, их формы нужно запоминать: *go → went*, *see → saw*, *have → had*.

Отрицание: did not + начальная форма глагола (для всех лиц): *He did not see the movie.*

Вопрос: did + подлежащее + начальная форма: *Did you visit your grandmother?*
$md$, 1),
('00000000-0000-0000-0000-000000000202', 'A2', 'a2-comparatives-superlatives', 'Степени сравнения прилагательных',
 'Сравнительная и превосходная степень: -er/-est, more/most и исключения.', $md$
Короткие прилагательные (одна-две слога) образуют сравнительную степень с -er и превосходную с -est: *tall → taller → the tallest*.

Длинные прилагательные используют more и most: *interesting → more interesting → the most interesting*.

Есть исключения, которые нужно запомнить: *good → better → the best*, *bad → worse → the worst*.

Сравнение двух предметов: *This book is more interesting than that one.* Превосходная степень для группы: *This is the best film I have seen.*
$md$, 2),
('00000000-0000-0000-0000-000000000203', 'A2', 'a2-some-any', 'Some / Any',
 'Употребление some в утверждениях и предложениях, any в отрицаниях и вопросах.', $md$
**Some** обычно используется в утвердительных предложениях: *I have some money.* А также в вопросах-предложениях и просьбах: *Would you like some tea?*

**Any** используется в отрицательных предложениях: *There is not any sugar left.* И в обычных вопросах: *Do you have any questions?*

Запомните: и some, и any могут идти как с исчисляемыми, так и с неисчисляемыми существительными.
$md$, 3),

('00000000-0000-0000-0000-000000000301', 'B1', 'b1-present-perfect-vs-past-simple', 'Present Perfect vs Past Simple',
 'Разница между настоящим совершённым и простым прошедшим временем.', $md$
**Present Perfect** (have/has + причастие прошедшего времени) используется, когда важен результат в настоящем или время действия не указано: *I have lost my keys.* (и сейчас у меня их нет).

**Past Simple** используется для действий, завершённых в конкретный момент в прошлом: *I lost my keys yesterday.*

Сравните: *She has visited Paris.* (когда-то, неважно когда) vs *She visited Paris in 2019.* (конкретный момент).

Present Perfect часто используется со словами ever, never, just, already, yet; Past Simple — с указанием точного времени (yesterday, in 2019, last week).
$md$, 1),
('00000000-0000-0000-0000-000000000302', 'B1', 'b1-future-forms', 'Будущее время: will и going to',
 'Различие между спонтанными решениями/прогнозами (will) и планами (going to).', $md$
**will** используется для спонтанных решений, принятых в момент речи: *The phone is ringing. I will answer it.* А также для прогнозов без явных доказательств: *I think it will rain tomorrow.*

**going to** используется для заранее спланированных намерений: *I am going to visit my parents this weekend.* А также для прогнозов, когда уже есть явные признаки: *Look at those clouds! It is going to rain.*

Обе формы переводятся на русский как будущее время, но выбор формы зависит от контекста: решение только что принято (will) или уже было спланировано / есть доказательства (going to).
$md$, 2),
('00000000-0000-0000-0000-000000000303', 'B1', 'b1-modals-obligation', 'Модальные глаголы обязанности',
 'must / have to для обязанности, must not для запрета, do not have to для отсутствия необходимости.', $md$
**must** и **have to** выражают обязанность. must чаще выражает личное мнение говорящего об обязанности, have to — внешнее правило или требование: *I must call my mother.* / *Employees have to wear a uniform.*

**must not** выражает запрет: *You must not smoke here. It is forbidden.*

**do not have to** выражает отсутствие необходимости (можно, но не обязательно): *You do not have to come if you do not want to.*

Важно не путать must not (нельзя) и do not have to (не обязательно) — это разные значения.
$md$, 3),

('00000000-0000-0000-0000-000000000401', 'B2', 'b2-second-third-conditional', 'Второй и третий тип условных предложений',
 'Second Conditional для нереального настоящего/будущего, Third Conditional для нереального прошлого.', $md$
**Second Conditional**: if + Past Simple, would + начальная форма. Используется для нереальных или маловероятных ситуаций в настоящем/будущем: *If I had more time, I would travel more.*

**Third Conditional**: if + Past Perfect, would have + причастие прошедшего времени. Используется для нереальных ситуаций в прошлом (то, что уже не изменить): *If she had studied, she would have passed the exam.*

Обратите внимание: в if-части глагол to be традиционно ставится в форму were для всех лиц: *If I were you, I would apologise.*
$md$, 1),
('00000000-0000-0000-0000-000000000402', 'B2', 'b2-passive-voice', 'Passive Voice (страдательный залог)',
 'Форма be + причастие прошедшего времени, когда важно действие, а не исполнитель.', $md$
**Passive Voice** образуется по формуле be + причастие прошедшего времени (Past Participle) и используется, когда важнее само действие, а не то, кто его совершил.

*The letter was written by Tom yesterday.* — акцент на письме, а не на Tom.
*This house was built in 1990.* — неважно, кто именно строил.

Время в пассиве определяется формой глагола be: is written (present simple), was written (past simple), has been written (present perfect), will be written (future).
$md$, 2),
('00000000-0000-0000-0000-000000000403', 'B2', 'b2-reported-speech', 'Косвенная речь (Reported Speech)',
 'Сдвиг времён и изменение местоимений при передаче чужих слов.', $md$
При передаче чужих слов в косвенной речи (Reported Speech) время обычно сдвигается на один шаг назад:

Present Simple → Past Simple: *"I am tired," she said.* → *She said that she was tired.*
will → would: *"I will call you," he said.* → *He said that he would call me.*

Также меняются местоимения и указания на время/место в зависимости от контекста (today → that day, here → there и т.д.).
$md$, 3),

('00000000-0000-0000-0000-000000000501', 'C1', 'c1-mixed-conditionals', 'Смешанные условные предложения',
 'Совмещение разных временных планов: прошлое условие — настоящий результат и наоборот.', $md$
**Mixed Conditionals** совмещают разные временные планы в одном предложении.

Прошлое условие → результат в настоящем: if + Past Perfect, would + начальная форма: *If I had taken that job, I would be happier now.* (тогда не взял работу — сейчас не так счастлив).

Настоящее условие → результат в прошлом: if + Past Simple, would have + причастие: *If she were more careful, she would not have lost her passport last week.*

Такие конструкции показывают связь между разными моментами времени и часто встречаются в естественной речи носителей.
$md$, 1),
('00000000-0000-0000-0000-000000000502', 'C1', 'c1-inversion', 'Инверсия для усиления',
 'Отрицательные наречия в начале предложения вызывают инверсию подлежащего и вспомогательного глагола.', $md$
Когда предложение начинается с отрицательного или ограничительного наречия (Never, Rarely, No sooner, Not only и др.), происходит инверсия — вспомогательный глагол ставится перед подлежащим, как в вопросе.

*I have never seen such a beautiful sunset.* → *Never have I seen such a beautiful sunset.*

*I had no sooner arrived than it started to rain.* → *No sooner had I arrived than it started to rain.*

Такая инверсия делает речь более формальной и выразительной, часто встречается в письменной и публичной речи.
$md$, 2),
('00000000-0000-0000-0000-000000000503', 'C1', 'c1-perfect-modals', 'Перфектные модальные глаголы',
 'must have / might have / should have + причастие для рассуждений о прошлом.', $md$
Перфектные модальные глаголы (модальный глагол + have + причастие прошедшего времени) используются для рассуждений о прошлом.

**must have** — высокая степень уверенности: *She is not answering. She must have left already.*

**might/could have** — возможность: *She might have missed the bus.*

**should have** — сожаление или критика (то, что нужно было сделать, но не сделали): *I did not study, and I failed. I should have studied harder.*
$md$, 3),

('00000000-0000-0000-0000-000000000601', 'C2', 'c2-subjunctive', 'Сослагательное наклонение (Subjunctive)',
 'Base form после suggest/recommend/insist и устойчивые выражения типа if I were you.', $md$
Сослагательное наклонение (Subjunctive) в английском используется реже, чем в русском, но встречается в формальной речи.

После глаголов suggest, recommend, insist, demand + that используется начальная форма глагола без -s, даже для he/she/it: *The doctor recommended that he take more rest.*

В устойчивом выражении *if I were you* всегда используется were, а не was, независимо от лица: *If I were you, I would apologise.*
$md$, 1),
('00000000-0000-0000-0000-000000000602', 'C2', 'c2-cleft-sentences', 'Расщеплённые предложения (Cleft Sentences)',
 'Конструкции It is/was ... that и What ... is/was для смыслового выделения части предложения.', $md$
**Cleft Sentences** используются для того, чтобы выделить конкретную часть предложения, сделать на ней смысловой акцент.

**It is/was ... that/who**: *It was John who broke the window.* (акцент на том, что именно John это сделал).

**What ... is/was**: *What I really need is a holiday.* (акцент на потребности в отпуске).

Такие конструкции часто встречаются в академической и публичной речи, когда важно подчеркнуть конкретный элемент высказывания.
$md$, 2),
('00000000-0000-0000-0000-000000000603', 'C2', 'c2-hedging-discourse-markers', 'Хеджирование и дискурсивные маркеры',
 'Смягчение категоричных утверждений и организация формальной речи с помощью связующих слов.', $md$
**Hedging** — смягчение категоричности утверждения: *This seems to be the best approach.*, *This is, arguably, the best approach.*, *The results tend to support this theory.*

Дискурсивные маркеры организуют формальную речь и показывают логическую связь между идеями: **moreover** (добавление), **nevertheless** (противопоставление), **that said** (уступка).

*The data is limited. Nevertheless, the results remain inconclusive.* — противопоставление ограничений и всё же неопределённого вывода.
$md$, 3);

insert into grammar_exercises (topic_id, type, prompt, options, correct_answer, explanation) values
('00000000-0000-0000-0000-000000000101', 'multiple_choice', 'She ___ a teacher.', '[{"id":"a","text":"is"},{"id":"b","text":"are"},{"id":"c","text":"am"},{"id":"d","text":"be"}]', 'a', 'She/he/it употребляется с is.'),
('00000000-0000-0000-0000-000000000101', 'free_text', 'Complete with the correct form of to be: They ___ from Spain. (one word)', null, 'are', 'They употребляется с are.'),

('00000000-0000-0000-0000-000000000102', 'multiple_choice', 'I saw ___ elephant at the zoo.', '[{"id":"a","text":"a"},{"id":"b","text":"an"},{"id":"c","text":"the"},{"id":"d","text":"no article"}]', 'b', 'Elephant начинается со звука гласной, поэтому нужен артикль an.'),
('00000000-0000-0000-0000-000000000102', 'free_text', 'Choose a or an: ___ hour (write just the article)', null, 'an', 'Буква h в hour не произносится, слово начинается со звука гласной.'),

('00000000-0000-0000-0000-000000000103', 'multiple_choice', '___ two cats in the garden.', '[{"id":"a","text":"There is"},{"id":"b","text":"There are"},{"id":"c","text":"There am"},{"id":"d","text":"There be"}]', 'b', 'Two cats — множественное число, нужна форма There are.'),
('00000000-0000-0000-0000-000000000103', 'free_text', 'Complete: ___ a lot of milk in the fridge. (There is / There are)', null, 'There is', 'Milk — неисчисляемое существительное, используется There is.'),

('00000000-0000-0000-0000-000000000201', 'multiple_choice', 'Yesterday I ___ to the cinema.', '[{"id":"a","text":"go"},{"id":"b","text":"went"},{"id":"c","text":"goes"},{"id":"d","text":"gone"}]', 'b', 'Yesterday указывает на завершённое действие в прошлом — Past Simple, go — неправильный глагол: went.'),
('00000000-0000-0000-0000-000000000201', 'free_text', 'Negative: He saw the movie. -> He ___ see the movie. (2 words)', null, 'did not', 'Отрицание в Past Simple: did not + начальная форма глагола.'),

('00000000-0000-0000-0000-000000000202', 'multiple_choice', 'This book is ___ than that one.', '[{"id":"a","text":"interesting"},{"id":"b","text":"more interesting"},{"id":"c","text":"most interesting"},{"id":"d","text":"interestinger"}]', 'b', 'Interesting — длинное прилагательное, сравнительная степень образуется с more.'),
('00000000-0000-0000-0000-000000000202', 'free_text', 'Superlative of good: This is the ___ film I have seen. (one word)', null, 'best', 'good — исключение: good, better, the best.'),

('00000000-0000-0000-0000-000000000203', 'multiple_choice', 'There is not ___ sugar left.', '[{"id":"a","text":"some"},{"id":"b","text":"any"},{"id":"c","text":"a"},{"id":"d","text":"an"}]', 'b', 'В отрицательных предложениях используется any.'),
('00000000-0000-0000-0000-000000000203', 'free_text', 'Complete: Would you like ___ tea? (some/any)', null, 'some', 'В предложениях-предложениях (offers) используется some, даже в вопросе.'),

('00000000-0000-0000-0000-000000000301', 'multiple_choice', 'I ___ my keys. I cannot find them anywhere.', '[{"id":"a","text":"lost"},{"id":"b","text":"have lost"},{"id":"c","text":"losing"},{"id":"d","text":"lose"}]', 'b', 'Результат важен сейчас (не могу найти ключи) — нужен Present Perfect.'),
('00000000-0000-0000-0000-000000000301', 'free_text', 'Complete: She ___ (visit) Paris in 2019. (past simple, one word)', null, 'visited', 'Указано конкретное время (in 2019) — используется Past Simple.'),

('00000000-0000-0000-0000-000000000302', 'multiple_choice', 'Look at those clouds! It ___ rain.', '[{"id":"a","text":"will"},{"id":"b","text":"is going to"},{"id":"c","text":"going"},{"id":"d","text":"will to"}]', 'b', 'Есть явные признаки (тучи) — используется going to.'),
('00000000-0000-0000-0000-000000000302', 'free_text', 'Spontaneous decision: The phone is ringing. I ___ answer it. (one word)', null, 'will', 'Решение принято прямо в момент речи — используется will.'),

('00000000-0000-0000-0000-000000000303', 'multiple_choice', 'You ___ smoke here. It is forbidden.', '[{"id":"a","text":"must not"},{"id":"b","text":"do not have to"},{"id":"c","text":"might not"},{"id":"d","text":"should not"}]', 'a', 'Запрет выражается через must not.'),
('00000000-0000-0000-0000-000000000303', 'free_text', 'No obligation: You ___ come if you do not want to. (4 words: do not have to)', null, 'do not have to', 'Отсутствие необходимости выражается через do not have to.'),

('00000000-0000-0000-0000-000000000401', 'multiple_choice', 'If I ___ more time, I would travel more.', '[{"id":"a","text":"had"},{"id":"b","text":"have"},{"id":"c","text":"have had"},{"id":"d","text":"having"}]', 'a', 'Second Conditional: if + Past Simple.'),
('00000000-0000-0000-0000-000000000401', 'free_text', '3rd conditional: If she had studied, she ___ the exam. (would have + past participle, 3 words: would have passed)', null, 'would have passed', 'Third Conditional: would have + причастие прошедшего времени.'),

('00000000-0000-0000-0000-000000000402', 'multiple_choice', 'The letter ___ by Tom yesterday.', '[{"id":"a","text":"wrote"},{"id":"b","text":"was written"},{"id":"c","text":"is written"},{"id":"d","text":"written"}]', 'b', 'Past Simple Passive: was/were + причастие прошедшего времени.'),
('00000000-0000-0000-0000-000000000402', 'free_text', 'Passive: They built this house in 1990. -> This house ___ in 1990. (2 words: was built)', null, 'was built', 'Пассивный залог: was built.'),

('00000000-0000-0000-0000-000000000403', 'multiple_choice', 'I am tired, she said. -> She said that she ___ tired.', '[{"id":"a","text":"is"},{"id":"b","text":"was"},{"id":"c","text":"has been"},{"id":"d","text":"be"}]', 'b', 'Present Simple сдвигается на Past Simple в косвенной речи.'),
('00000000-0000-0000-0000-000000000403', 'free_text', 'Report: He said, I will call you. -> He said that he ___ call me. (one word)', null, 'would', 'will сдвигается на would в косвенной речи.'),

('00000000-0000-0000-0000-000000000501', 'multiple_choice', 'If I had taken that job, I ___ happier now.', '[{"id":"a","text":"would be"},{"id":"b","text":"would have been"},{"id":"c","text":"will be"},{"id":"d","text":"had been"}]', 'a', 'Смешанное условное: прошлое условие, результат в настоящем — would be.'),
('00000000-0000-0000-0000-000000000501', 'free_text', 'Mixed conditional: If she were more careful, she ___ her passport last week. (would not have lost)', null, 'would not have lost', 'Настоящее условие, результат в прошлом — would not have lost.'),

('00000000-0000-0000-0000-000000000502', 'multiple_choice', '___ have I seen such a beautiful sunset.', '[{"id":"a","text":"Never"},{"id":"b","text":"I never"},{"id":"c","text":"Never I"},{"id":"d","text":"Ever"}]', 'a', 'Never в начале предложения требует инверсии: Never have I seen.'),
('00000000-0000-0000-0000-000000000502', 'free_text', 'Inversion: I had no sooner arrived than it started to rain. -> No sooner ___ I arrived than it started to rain. (one word)', null, 'had', 'После No sooner в начале предложения — инверсия: had I arrived.'),

('00000000-0000-0000-0000-000000000503', 'multiple_choice', 'She is not answering. She ___ be asleep.', '[{"id":"a","text":"must"},{"id":"b","text":"might"},{"id":"c","text":"should"},{"id":"d","text":"must have"}]', 'b', 'Речь о возможности, а не уверенности — might be asleep.'),
('00000000-0000-0000-0000-000000000503', 'free_text', 'Regret: I did not study, and I failed. -> I ___ harder. (should have + past participle, 3 words: should have studied)', null, 'should have studied', 'Сожаление о прошлом: should have + причастие.'),

('00000000-0000-0000-0000-000000000601', 'multiple_choice', 'The doctor recommended that he ___ more rest.', '[{"id":"a","text":"takes"},{"id":"b","text":"take"},{"id":"c","text":"took"},{"id":"d","text":"taking"}]', 'b', 'После recommend that используется начальная форма глагола (subjunctive): take.'),
('00000000-0000-0000-0000-000000000601', 'free_text', 'Fixed expression: If I ___ you, I would apologise. (subjunctive form of to be)', null, 'were', 'В выражении if I were you всегда используется were.'),

('00000000-0000-0000-0000-000000000602', 'multiple_choice', '___ was John who broke the window.', '[{"id":"a","text":"It"},{"id":"b","text":"What"},{"id":"c","text":"That"},{"id":"d","text":"This"}]', 'a', 'Cleft sentence для выделения субъекта: It was ... who.'),
('00000000-0000-0000-0000-000000000602', 'free_text', 'Cleft: I really need a holiday. -> ___ I really need is a holiday. (one word)', null, 'What', 'Cleft sentence с What для выделения потребности.'),

('00000000-0000-0000-0000-000000000603', 'multiple_choice', 'The data is limited. ___, the results remain inconclusive.', '[{"id":"a","text":"Moreover"},{"id":"b","text":"Nevertheless"},{"id":"c","text":"Because"},{"id":"d","text":"And"}]', 'b', 'Nevertheless показывает противопоставление между ограничениями и выводом.'),
('00000000-0000-0000-0000-000000000603', 'free_text', 'Hedge a strong claim: This is, ___, the best approach. (one word meaning to some degree)', null, 'arguably', 'arguably смягчает категоричность утверждения.');

insert into external_resources (topic_id, type, title, url, source) values
('00000000-0000-0000-0000-000000000101', 'article', 'Grammar: British Council LearnEnglish', 'https://learnenglish.britishcouncil.org/grammar', 'British Council'),
('00000000-0000-0000-0000-000000000102', 'video', 'English Grammar: BBC Learning English', 'https://www.bbc.co.uk/learningenglish/english/grammar', 'BBC Learning English'),
('00000000-0000-0000-0000-000000000103', 'article', 'Perfect English Grammar', 'https://www.perfect-english-grammar.com/', 'Perfect English Grammar'),
('00000000-0000-0000-0000-000000000201', 'article', 'Cambridge Dictionary: British Grammar', 'https://dictionary.cambridge.org/grammar/british-grammar/', 'Cambridge Dictionary'),
('00000000-0000-0000-0000-000000000202', 'article', 'EF English Grammar Guide', 'https://www.ef.com/wwen/english-resources/english-grammar/', 'EF Education First'),
('00000000-0000-0000-0000-000000000203', 'article', 'Grammar: British Council LearnEnglish', 'https://learnenglish.britishcouncil.org/grammar', 'British Council'),
('00000000-0000-0000-0000-000000000301', 'video', 'English Grammar: BBC Learning English', 'https://www.bbc.co.uk/learningenglish/english/grammar', 'BBC Learning English'),
('00000000-0000-0000-0000-000000000302', 'article', 'Perfect English Grammar', 'https://www.perfect-english-grammar.com/', 'Perfect English Grammar'),
('00000000-0000-0000-0000-000000000303', 'article', 'Cambridge Dictionary: British Grammar', 'https://dictionary.cambridge.org/grammar/british-grammar/', 'Cambridge Dictionary'),
('00000000-0000-0000-0000-000000000401', 'article', 'EF English Grammar Guide', 'https://www.ef.com/wwen/english-resources/english-grammar/', 'EF Education First'),
('00000000-0000-0000-0000-000000000402', 'article', 'Grammar: British Council LearnEnglish', 'https://learnenglish.britishcouncil.org/grammar', 'British Council'),
('00000000-0000-0000-0000-000000000403', 'video', 'English Grammar: BBC Learning English', 'https://www.bbc.co.uk/learningenglish/english/grammar', 'BBC Learning English'),
('00000000-0000-0000-0000-000000000501', 'article', 'Perfect English Grammar', 'https://www.perfect-english-grammar.com/', 'Perfect English Grammar'),
('00000000-0000-0000-0000-000000000502', 'article', 'Cambridge Dictionary: British Grammar', 'https://dictionary.cambridge.org/grammar/british-grammar/', 'Cambridge Dictionary'),
('00000000-0000-0000-0000-000000000503', 'article', 'EF English Grammar Guide', 'https://www.ef.com/wwen/english-resources/english-grammar/', 'EF Education First'),
('00000000-0000-0000-0000-000000000601', 'article', 'Grammar: British Council LearnEnglish', 'https://learnenglish.britishcouncil.org/grammar', 'British Council'),
('00000000-0000-0000-0000-000000000602', 'video', 'English Grammar: BBC Learning English', 'https://www.bbc.co.uk/learningenglish/english/grammar', 'BBC Learning English'),
('00000000-0000-0000-0000-000000000603', 'article', 'Perfect English Grammar', 'https://www.perfect-english-grammar.com/', 'Perfect English Grammar');
