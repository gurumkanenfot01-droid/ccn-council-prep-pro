-- Anaesthesia Nursing: Behaviour, Crisis & Clinical Teaching practice questions (crisis intervention, behaviour, emotion, attitude, motivation, health and illness behaviour, clinical teaching)
-- (46 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- Anaesthesia bank (same wording) is skipped. Only the Anaesthesia Nursing app sees these.
--   GSB 410 · Applied Behavioural Science: 29
--   GST 420 · Principles of Management & Teaching: 17
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GSB 410 · Applied Behavioural Science', 'A crisis differs from ordinary stress in that a crisis', '["Causes severe disorganisation because the person''s usual coping mechanisms or resources have failed", "Is always caused by a major disaster", "Never affects behaviour", "Lasts for many years without change"]'::jsonb, 0, '✔ Causes severe disorganisation because the person''s usual coping mechanisms or resources have failed: Stress is ongoing pressure that people usually manage; in a crisis, coping is overwhelmed.

Why the other options are wrong:
✘ Is always caused by a major disaster: A minor event can trigger a crisis after many stressors.
✘ Lasts for many years without change: A crisis is usually self-limiting within weeks.
✘ Never affects behaviour: Crisis causes emotional, behavioural and physical changes.'),
('GSB 410 · Applied Behavioural Science', 'The word crisis comes from the Greek "krisis", meaning', '["A decisive or turning point", "Permanent illness", "A happy event", "A type of medicine"]'::jsonb, 0, '✔ A decisive or turning point: A crisis can lead to growth or to breakdown, depending on how it is resolved.

Why the other options are wrong:
✘ Permanent illness: This is not the meaning.
✘ A happy event: This is not the meaning.
✘ A type of medicine: This is not the meaning.'),
('GSB 410 · Applied Behavioural Science', 'A crisis usually resolves, for better or worse, within about', '["1 hour", "4–6 weeks", "It never resolves", "10 years"]'::jsonb, 1, '✔ 4–6 weeks: This short period is when people are most open to help, which is why early intervention matters.

Why the other options are wrong:
✘ 1 hour: This is too short.
✘ 10 years: A crisis is time-limited.
✘ It never resolves: Crises are self-limiting.'),
('GSB 410 · Applied Behavioural Science', 'A new mother struggling with the demands of parenthood is experiencing which type of crisis?', '["Not a crisis at all", "Maturational (developmental) crisis", "Adventitious crisis", "Situational crisis"]'::jsonb, 1, '✔ Maturational (developmental) crisis: These occur at normal transition points such as adolescence, parenthood and retirement.

Why the other options are wrong:
✘ Situational crisis: This follows an unexpected personal event such as job loss.
✘ Adventitious crisis: This follows disasters affecting many people.
✘ Not a crisis at all: Normal transitions can cause crisis if coping is overwhelmed.'),
('GSB 410 · Applied Behavioural Science', 'A man who is suddenly told he needs an above-knee amputation is likely to experience a', '["Developmental milestone", "Adventitious crisis", "Situational crisis", "Maturational crisis"]'::jsonb, 2, '✔ Situational crisis: Situational crises follow sudden, unexpected events such as serious illness, accidents, loss of a job or the death of a spouse.

Why the other options are wrong:
✘ Maturational crisis: This is linked with normal developmental stages.
✘ Adventitious crisis: This involves disasters affecting many people.
✘ Developmental milestone: This is not a milestone.'),
('GSB 410 · Applied Behavioural Science', 'Floods, fires, earthquakes and wars cause which type of crisis?', '["Situational crisis", "Adventitious (social) crisis", "Retirement crisis", "Maturational crisis"]'::jsonb, 1, '✔ Adventitious (social) crisis: They are rare, unexpected, affect many people and cause multiple losses.

Why the other options are wrong:
✘ Maturational crisis: This is developmental.
✘ Situational crisis: This is a personal unexpected event.
✘ Retirement crisis: Retirement is maturational.'),
('GSB 410 · Applied Behavioural Science', 'Which is a characteristic of a crisis?', '["Gradual onset over decades", "Sudden onset with feelings of helplessness and threat", "Increased sense of control", "No emotional change"]'::jsonb, 1, '✔ Sudden onset with feelings of helplessness and threat: Anxiety rises and usual coping mechanisms do not work.

Why the other options are wrong:
✘ Gradual onset over decades: A crisis is sudden.
✘ Increased sense of control: Helplessness is typical.
✘ No emotional change: Strong emotions are typical.'),
('GSB 410 · Applied Behavioural Science', 'If a crisis is not resolved, the person may develop', '["Depression, substance abuse or suicidal behaviour", "Improved coping without any help in every case", "Better physical health automatically", "Immunity to all future stress"]'::jsonb, 0, '✔ Depression, substance abuse or suicidal behaviour: This is why risk assessment and early intervention are important.

Why the other options are wrong:
✘ Improved coping without any help in every case: Some people cope, but many need help.
✘ Immunity to all future stress: This is not true.
✘ Better physical health automatically: Unresolved crisis harms health.'),
('GSB 410 · Applied Behavioural Science', 'The main goal of crisis intervention is to', '["Restore the person to at least their pre-crisis level of functioning", "Remove all stress from the person''s life", "Provide long-term psychoanalysis for years", "Admit every person in crisis to hospital"]'::jsonb, 0, '✔ Restore the person to at least their pre-crisis level of functioning: It is short-term and goal-directed.

Why the other options are wrong:
✘ Provide long-term psychoanalysis for years: Crisis intervention is short-term.
✘ Remove all stress from the person''s life: This is unrealistic.
✘ Admit every person in crisis to hospital: Most are helped in the community.'),
('GSB 410 · Applied Behavioural Science', 'Which is a principle of crisis intervention?', '["Telling the person their feelings are wrong", "Delaying help until the crisis has passed", "Immediate action focused on the present problem, with active listening and a non-judgemental attitude", "Exploring childhood in depth first"]'::jsonb, 2, '✔ Immediate action focused on the present problem, with active listening and a non-judgemental attitude: Encouraging the person to express feelings is also important.

Why the other options are wrong:
✘ Delaying help until the crisis has passed: Early help is essential.
✘ Exploring childhood in depth first: Crisis work focuses on the here and now.
✘ Telling the person their feelings are wrong: A non-judgemental approach is used.'),
('GSB 410 · Applied Behavioural Science', 'The first step in crisis intervention is', '["Evaluation", "Assessment, including the precipitating event and the risk of suicide or violence", "Giving advice before listening", "Discharge"]'::jsonb, 1, '✔ Assessment, including the precipitating event and the risk of suicide or violence: Safety is the first priority in planning.

Why the other options are wrong:
✘ Discharge: Discharge comes after evaluation.
✘ Evaluation: Evaluation is the final step.
✘ Giving advice before listening: Assessment and listening come first.'),
('GSB 410 · Applied Behavioural Science', 'During crisis intervention, "mobilising resources" means', '["Buying expensive equipment", "Moving the patient to another hospital", "Giving more sedatives", "Involving the person''s family, friends and community services to support them"]'::jsonb, 3, '✔ Involving the person''s family, friends and community services to support them: Support systems help the person cope.

Why the other options are wrong:
✘ Moving the patient to another hospital: This is not the meaning.
✘ Buying expensive equipment: This is not the meaning.
✘ Giving more sedatives: This is not the meaning.'),
('GSB 410 · Applied Behavioural Science', 'A nurse caring for relatives after a patient dies unexpectedly in theatre should first', '["Avoid the relatives to prevent upset", "Give detailed technical explanations immediately", "Provide a calm, private space, listen, and assess their safety and support", "Tell them to stop crying"]'::jsonb, 2, '✔ Provide a calm, private space, listen, and assess their safety and support: Referral to counselling or chaplaincy can follow.

Why the other options are wrong:
✘ Avoid the relatives to prevent upset: Avoidance increases distress.
✘ Tell them to stop crying: Expression of feelings should be encouraged.
✘ Give detailed technical explanations immediately: People in crisis need simple, compassionate communication.'),
('GSB 410 · Applied Behavioural Science', 'Overt behaviour is', '["Behaviour that cannot be seen", "Reflex actions only", "Behaviour that can be observed, such as crying or shouting", "Thinking and feeling only"]'::jsonb, 2, '✔ Behaviour that can be observed, such as crying or shouting: Covert behaviour is internal, such as thinking and feeling.

Why the other options are wrong:
✘ Thinking and feeling only: This is covert behaviour.
✘ Reflex actions only: Reflexes are unconscious behaviour.
✘ Behaviour that cannot be seen: This is covert.'),
('GSB 410 · Applied Behavioural Science', 'According to the James-Lange theory of emotion,', '["The bodily reaction comes first and the emotion is the perception of that reaction", "Emotions are not linked to the body", "Emotion depends on arousal plus a cognitive label", "Emotion and bodily response happen at the same time"]'::jsonb, 0, '✔ The bodily reaction comes first and the emotion is the perception of that reaction: "We feel afraid because we tremble."

Why the other options are wrong:
✘ Emotion and bodily response happen at the same time: This is the Cannon-Bard theory.
✘ Emotion depends on arousal plus a cognitive label: This is the Schachter-Singer theory.
✘ Emotions are not linked to the body: All three theories link emotions to bodily changes.'),
('GSB 410 · Applied Behavioural Science', 'The Schachter-Singer (two-factor) theory says emotion depends on', '["The thalamus triggering both at the same time", "Physical arousal plus the person''s cognitive interpretation of the situation", "Learning by rewards only", "Physical arousal only"]'::jsonb, 1, '✔ Physical arousal plus the person''s cognitive interpretation of the situation: The same arousal may be felt as fear or excitement depending on the label.

Why the other options are wrong:
✘ Physical arousal only: This leaves out the cognitive label.
✘ The thalamus triggering both at the same time: This is Cannon-Bard.
✘ Learning by rewards only: This is a behavioural idea.'),
('GSB 410 · Applied Behavioural Science', 'The three components of an attitude are', '["Cognitive (beliefs), affective (feelings) and behavioural (actions)", "Id, ego and superego", "Overt, covert and reflex", "Physiological, safety and esteem"]'::jsonb, 0, '✔ Cognitive (beliefs), affective (feelings) and behavioural (actions): For example: believing vaccination works, feeling confident about it, and encouraging patients to vaccinate.

Why the other options are wrong:
✘ Id, ego and superego: These are Freud''s personality structures.
✘ Physiological, safety and esteem: These are Maslow''s needs.
✘ Overt, covert and reflex: These are types of behaviour.'),
('GSB 410 · Applied Behavioural Science', 'A student who studies hard because they enjoy learning, not for marks, shows', '["Covert behaviour only", "Intrinsic motivation", "Lack of motivation", "Extrinsic motivation"]'::jsonb, 1, '✔ Intrinsic motivation: Extrinsic motivation comes from external rewards such as passing exams or salary.

Why the other options are wrong:
✘ Extrinsic motivation: This comes from external rewards.
✘ Lack of motivation: The student is motivated.
✘ Covert behaviour only: Motivation is the drive behind behaviour.'),
('GSB 410 · Applied Behavioural Science', 'Emotional intelligence (EQ) is the ability to', '["Memorise drug names", "Understand and manage one''s own emotions and those of others", "Score highly in mathematics", "Avoid all emotions"]'::jsonb, 1, '✔ Understand and manage one''s own emotions and those of others: It is valuable in nursing for calming anxious patients, teamwork and managing conflict.

Why the other options are wrong:
✘ Score highly in mathematics: This is part of IQ.
✘ Memorise drug names: This is memory.
✘ Avoid all emotions: EQ is about managing emotions, not avoiding them.'),
('GSB 410 · Applied Behavioural Science', 'Health behaviour is best described as', '["Action taken while well to maintain health, prevent illness or detect it early", "Taking medicine prescribed for an infection", "Going to a traditional healer when sick", "What people do only after they feel ill"]'::jsonb, 0, '✔ Action taken while well to maintain health, prevent illness or detect it early: Examples are exercise, balanced diet, vaccination and screening.

Why the other options are wrong:
✘ What people do only after they feel ill: This is illness behaviour.
✘ Taking medicine prescribed for an infection: This is treatment of illness.
✘ Going to a traditional healer when sick: This is illness behaviour.'),
('GSB 410 · Applied Behavioural Science', 'Wearing a seatbelt and using condoms are examples of which type of health behaviour?', '["Sick role behaviour", "Protective behaviour", "Illness behaviour", "Promotive behaviour"]'::jsonb, 1, '✔ Protective behaviour: It reduces exposure to harm. Preventive behaviour includes vaccination and screening; promotive includes exercise and diet.

Why the other options are wrong:
✘ Promotive behaviour: This enhances health, such as exercise.
✘ Illness behaviour: These are done while well.
✘ Sick role behaviour: These are not sick-role behaviours.'),
('GSB 410 · Applied Behavioural Science', 'Illness behaviour refers to', '["How a person interprets and responds to symptoms, including whether to seek care", "The doctor''s diagnosis", "The cause of a disease", "Actions taken only while healthy"]'::jsonb, 0, '✔ How a person interprets and responds to symptoms, including whether to seek care: It ranges from ignoring symptoms to self-treatment, traditional healers or professional care.

Why the other options are wrong:
✘ Actions taken only while healthy: This is health behaviour.
✘ The doctor''s diagnosis: This is a medical decision.
✘ The cause of a disease: Illness behaviour is about responses, not causes.'),
('GSB 410 · Applied Behavioural Science', 'In the Health Belief Model, a patient who says "the clinic is too far and too expensive" is describing', '["Perceived susceptibility", "Perceived benefits", "Perceived barriers", "Self-efficacy"]'::jsonb, 2, '✔ Perceived barriers: Barriers reduce the chance of taking health action. Nurses can help reduce them.

Why the other options are wrong:
✘ Perceived benefits: Benefits are the expected good results.
✘ Perceived susceptibility: This is belief about personal risk.
✘ Self-efficacy: This is confidence in one''s ability to act.'),
('GSB 410 · Applied Behavioural Science', 'In the Health Belief Model, a nurse''s advice or a relative falling ill that prompts someone to get screened is a', '["Cue to action", "Perceived severity", "Sick role", "Perceived barrier"]'::jsonb, 0, '✔ Cue to action: Cues trigger the decision to act.

Why the other options are wrong:
✘ Perceived barrier: Barriers prevent action.
✘ Perceived severity: This is belief about seriousness.
✘ Sick role: This is a sociological concept.'),
('GSB 410 · Applied Behavioural Science', 'A recovering substance user who believes they can resist triggers shows high', '["External locus of control", "Self-efficacy", "Perceived severity", "Perceived susceptibility"]'::jsonb, 1, '✔ Self-efficacy: Self-efficacy is confidence in one''s ability to perform a behaviour.

Why the other options are wrong:
✘ Perceived severity: This is about seriousness of disease.
✘ Perceived susceptibility: This is about personal risk.
✘ External locus of control: This is belief that outside forces control health.'),
('GSB 410 · Applied Behavioural Science', 'Which is the correct order of Suchman''s stages of illness behaviour?', '["Dependence, recovery, symptoms, sick role, medical care", "Recovery, symptoms, sick role, medical care, dependence", "Symptom experience, assuming the sick role, seeking medical care, dependent patient role, recovery or rehabilitation", "Medical care, symptoms, recovery, sick role, dependence"]'::jsonb, 2, '✔ Symptom experience, assuming the sick role, seeking medical care, dependent patient role, recovery or rehabilitation: Not every patient moves through the stages in order.

Why the other options are wrong:
✘ Recovery, symptoms, sick role, medical care, dependence: This order is wrong.
✘ Medical care, symptoms, recovery, sick role, dependence: This order is wrong.
✘ Dependence, recovery, symptoms, sick role, medical care: This order is wrong.'),
('GSB 410 · Applied Behavioural Science', 'According to Talcott Parsons, a right of the sick person is to be', '["Excused from seeking any help", "Paid by the hospital", "Allowed to refuse all treatment with no consequence to recovery", "Exempted from normal social roles and not held responsible for being ill"]'::jsonb, 3, '✔ Exempted from normal social roles and not held responsible for being ill: In return, they must want to get well, seek help and cooperate with treatment.

Why the other options are wrong:
✘ Excused from seeking any help: Seeking help is a responsibility.
✘ Allowed to refuse all treatment with no consequence to recovery: Cooperation with treatment is a responsibility.
✘ Paid by the hospital: This is not part of the sick role.'),
('GSB 410 · Applied Behavioural Science', 'A responsibility of the sick person in Parsons'' sick role is to', '["Continue all normal duties while very ill", "Avoid medical care", "Want to get well, seek competent medical help and cooperate with treatment", "Stay in bed indefinitely"]'::jsonb, 2, '✔ Want to get well, seek competent medical help and cooperate with treatment: Misusing the sick role can slow recovery.

Why the other options are wrong:
✘ Stay in bed indefinitely: This misuses the sick role.
✘ Avoid medical care: This breaks the sick-role obligations.
✘ Continue all normal duties while very ill: Exemption from duties is a right.'),
('GSB 410 · Applied Behavioural Science', 'Understanding the factors that influence illness behaviour helps nurses to', '["Label patients as non-compliant quickly", "Ignore patients'' beliefs", "Avoid judging patients and give patient-centred, culturally sensitive care", "Treat every patient the same way regardless of background"]'::jsonb, 2, '✔ Avoid judging patients and give patient-centred, culturally sensitive care: Culture, education, income, family and access all shape behaviour.

Why the other options are wrong:
✘ Label patients as non-compliant quickly: This is judgemental.
✘ Ignore patients'' beliefs: Beliefs affect adherence.
✘ Treat every patient the same way regardless of background: Care should be individualised.'),
('GST 420 · Principles of Management & Teaching', 'Clinical teaching is best defined as', '["Reading textbooks alone", "Lecturing large groups in a classroom", "Teaching nursing students in the clinical area so that theoretical knowledge is translated into practical skills for patient-centred care", "Teaching patients only"]'::jsonb, 2, '✔ Teaching nursing students in the clinical area so that theoretical knowledge is translated into practical skills for patient-centred care: It is given by nurse educators, staff and clinical managers.

Why the other options are wrong:
✘ Lecturing large groups in a classroom: This is classroom teaching.
✘ Reading textbooks alone: This is self-study.
✘ Teaching patients only: Clinical teaching is aimed at students.'),
('GST 420 · Principles of Management & Teaching', 'Compared with classroom teaching, clinical teaching', '["Uses large groups with passive students", "Has no patient focus", "Uses small groups, focuses on real patients and requires active students applying knowledge", "Has a very high teacher-to-student ratio"]'::jsonb, 2, '✔ Uses small groups, focuses on real patients and requires active students applying knowledge: Classroom teaching uses large groups and focuses on theory.

Why the other options are wrong:
✘ Uses large groups with passive students: This describes classroom teaching.
✘ Has no patient focus: Clinical teaching is patient-focused.
✘ Has a very high teacher-to-student ratio: Clinical teaching needs a lower ratio.'),
('GST 420 · Principles of Management & Teaching', 'A nursing round for clinical teaching should include no more than about', '["50 students", "30 students", "7–8 students", "1 student only"]'::jsonb, 2, '✔ 7–8 students: Larger groups disturb patients and reduce learning.

Why the other options are wrong:
✘ 30 students: This is too many.
✘ 1 student only: A round involves a small group.
✘ 50 students: This is far too many.'),
('GST 420 · Principles of Management & Teaching', 'A bedside clinic is a teaching method in which', '["Students write a verbatim account of a conversation", "Students practise on manikins without patients", "A group studies a patient''s condition and nursing problems at the bedside or in a conference room", "Students visit another institution"]'::jsonb, 2, '✔ A group studies a patient''s condition and nursing problems at the bedside or in a conference room: It links theory with reality but must respect the patient''s consent and privacy.

Why the other options are wrong:
✘ Students practise on manikins without patients: This is the laboratory method.
✘ Students write a verbatim account of a conversation: This is process recording.
✘ Students visit another institution: This is a field trip.'),
('GST 420 · Principles of Management & Teaching', 'Process recording is', '["A verbatim written account of a nurse–patient interaction, including the nurse''s thoughts and analysis", "A recording of vital signs", "A shift handover report", "A demonstration of a procedure"]'::jsonb, 0, '✔ A verbatim written account of a nurse–patient interaction, including the nurse''s thoughts and analysis: It improves communication and observation skills.

Why the other options are wrong:
✘ A shift handover report: This is a nursing report.
✘ A demonstration of a procedure: This is demonstration.
✘ A recording of vital signs: This is a chart.'),
('GST 420 · Principles of Management & Teaching', 'A nursing care study involves', '["Caring for many patients for one hour each", "Intensive study of one patient from admission to discharge, applying knowledge to their care", "A group discussion with no patient", "A visit to a factory"]'::jsonb, 1, '✔ Intensive study of one patient from admission to discharge, applying knowledge to their care: It teaches the problem-solving approach and becomes reference material.

Why the other options are wrong:
✘ Caring for many patients for one hour each: This is not a care study.
✘ A group discussion with no patient: This is a conference.
✘ A visit to a factory: This is a field trip.'),
('GST 420 · Principles of Management & Teaching', 'A demonstration teaches by', '["Watching a film only, with no explanation", "Students reading silently", "Testing students without showing them first", "Exhibition and explanation, after which students re-demonstrate under supervision"]'::jsonb, 3, '✔ Exhibition and explanation, after which students re-demonstrate under supervision: It activates the senses and links theory with practice.

Why the other options are wrong:
✘ Students reading silently: This is self-study.
✘ Testing students without showing them first: Demonstration shows before practice.
✘ Watching a film only, with no explanation: Explanation is part of demonstration.'),
('GST 420 · Principles of Management & Teaching', 'The laboratory (skills lab) method allows students to', '["Write reports only", "Care for critically ill patients alone", "Skip clinical placements", "Practise skills in a controlled setting without a real patient"]'::jsonb, 3, '✔ Practise skills in a controlled setting without a real patient: It prepares students for real practice safely, but needs equipment and budget.

Why the other options are wrong:
✘ Care for critically ill patients alone: This is unsafe for students.
✘ Skip clinical placements: It prepares for, not replaces, clinical practice.
✘ Write reports only: The lab is for practical skills.'),
('GST 420 · Principles of Management & Teaching', 'In the case method of patient assignment,', '["No nurse is responsible for any patient", "Nurses do specific tasks such as all medications for all patients", "A team of nurses shares a group of patients", "One nurse is responsible for all the care of a patient from admission to discharge"]'::jsonb, 3, '✔ One nurse is responsible for all the care of a patient from admission to discharge: In the functional method nurses do tasks, and in the team method a team cares for a group of patients.

Why the other options are wrong:
✘ Nurses do specific tasks such as all medications for all patients: This is the functional method.
✘ A team of nurses shares a group of patients: This is the team method.
✘ No nurse is responsible for any patient: This is not a method.'),
('GST 420 · Principles of Management & Teaching', 'A nursing care conference may be', '["A group conference or an individual conference", "Only a lecture by the matron", "A shift report", "A field trip"]'::jsonb, 0, '✔ A group conference or an individual conference: Group conferences build problem-solving and teamwork; individual conferences focus on a student''s progress.

Why the other options are wrong:
✘ Only a lecture by the matron: It is a discussion method.
✘ A shift report: A report is a separate method.
✘ A field trip: A field trip is a separate method.'),
('GST 420 · Principles of Management & Teaching', 'A disadvantage of field trips is that they', '["Always reduce student motivation", "Need no planning", "Are costly, raise safety concerns and waste resources if poorly planned", "Increase classroom monotony"]'::jsonb, 2, '✔ Are costly, raise safety concerns and waste resources if poorly planned: They must have clear objectives, contact lists and a report afterwards.

Why the other options are wrong:
✘ Always reduce student motivation: They usually increase motivation.
✘ Increase classroom monotony: They break monotony.
✘ Need no planning: They need careful planning.'),
('GST 420 · Principles of Management & Teaching', 'A good nursing shift report should be', '["Given only once a week", "Unsigned", "Clear, concise, organised and include date, time, people involved, the situation and the writer''s signature", "Long and full of unrelated detail"]'::jsonb, 2, '✔ Clear, concise, organised and include date, time, people involved, the situation and the writer''s signature: Wrong data can lead to wrong interpretation of the patient''s condition.

Why the other options are wrong:
✘ Long and full of unrelated detail: Reports should be concise.
✘ Unsigned: Reports must be signed.
✘ Given only once a week: Reports are given every shift.'),
('GST 420 · Principles of Management & Teaching', 'The correct order of the clinical learning cycle is', '["Debriefing, briefing, theory, practice", "Evaluation, theory, practice, briefing", "Preparatory theory, laboratory practice, briefing, clinical practice, debriefing, follow-up evaluation", "Clinical practice, theory, debriefing, laboratory"]'::jsonb, 2, '✔ Preparatory theory, laboratory practice, briefing, clinical practice, debriefing, follow-up evaluation: Briefing and debriefing link the classroom with the ward.

Why the other options are wrong:
✘ Clinical practice, theory, debriefing, laboratory: This order is wrong.
✘ Debriefing, briefing, theory, practice: This order is wrong.
✘ Evaluation, theory, practice, briefing: This order is wrong.'),
('GST 420 · Principles of Management & Teaching', 'Which is a role of the clinical instructor?', '["Doing all procedures without involving students", "Replacing all ward staff permanently", "Facilitator, supporter, challenger, observer and evaluator", "Avoiding contact with students in the ward"]'::jsonb, 2, '✔ Facilitator, supporter, challenger, observer and evaluator: The instructor guides, motivates and assesses students.

Why the other options are wrong:
✘ Doing all procedures without involving students: Students must learn by doing.
✘ Avoiding contact with students in the ward: The instructor works closely with students.
✘ Replacing all ward staff permanently: The instructor teaches, not replaces staff.'),
('GST 420 · Principles of Management & Teaching', 'A responsibility of the clinical instructor is to', '["Discourage questions", "Allow students to work without supervision on day one", "Avoid evaluating students", "Prepare the master rotation plan, demonstrate procedures and have students re-demonstrate them, and keep student records"]'::jsonb, 3, '✔ Prepare the master rotation plan, demonstrate procedures and have students re-demonstrate them, and keep student records: They also develop evaluation tools and hold individual conferences.

Why the other options are wrong:
✘ Allow students to work without supervision on day one: Students need supervision.
✘ Avoid evaluating students: Evaluation is a key responsibility.
✘ Discourage questions: Instructors encourage questions.'),
('GST 420 · Principles of Management & Teaching', 'The preceptor model of clinical teaching involves', '["Students teaching each other with no staff", "Teaching only through textbooks", "A whole class taught by one lecturer in a hall", "A student working one-to-one with an experienced staff nurse in practice"]'::jsonb, 3, '✔ A student working one-to-one with an experienced staff nurse in practice: The traditional model uses a faculty member supervising a group.

Why the other options are wrong:
✘ A whole class taught by one lecturer in a hall: This is classroom teaching.
✘ Students teaching each other with no staff: This is not the preceptor model.
✘ Teaching only through textbooks: This is not clinical teaching.'),
('GST 420 · Principles of Management & Teaching', 'When selecting a clinical teaching method, the teacher should consider', '["Only what is fastest", "Only the teacher''s preference", "Only the cost to the patient", "The learning objectives, principles of learning, students'' ability, available resources and their own skill"]'::jsonb, 3, '✔ The learning objectives, principles of learning, students'' ability, available resources and their own skill: The method must fit the desired behaviour change.

Why the other options are wrong:
✘ Only what is fastest: Speed alone is not the guide.
✘ Only the teacher''s preference: Many factors matter.
✘ Only the cost to the patient: This is not the main guide.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'Behaviour, Crisis & Clinical Teaching Notes (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'anaes'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'anaes' and y.q = d.q
 );

select count(*) as anaes_behaviour_teaching_questions
  from public.questions
 where programme = 'anaes' and source = 'Behaviour, Crisis & Clinical Teaching Notes (Dec 2026)';

commit;
