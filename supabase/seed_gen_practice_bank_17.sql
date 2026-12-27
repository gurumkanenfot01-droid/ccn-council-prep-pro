-- General Nursing Practice Bank 17: Mental Health Nursing (GNS 314), matched to the new illustrated Mental Health lessons
-- (117 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GNS 314 · Mental Health Nursing: 117
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 314 · Mental Health Nursing', 'The biopsychosocial model explains mental illness as the result of', '["Biological, psychological and social factors acting together", "Spiritual attack alone", "Poor upbringing only", "Only brain chemicals"]'::jsonb, 0, '✔ Biological, psychological and social factors acting together: For example, a genetic vulnerability (biological), poor coping (psychological) and job loss (social) can combine to trigger depression; treatment addresses all three.

Why the other options are wrong:
✘ Spiritual attack alone: This belief is common but not supported by evidence; it delays effective care.
✘ Only brain chemicals: Biology is one part; psychological and social factors matter too.
✘ Poor upbringing only: Upbringing is one social and psychological factor among several.'),
('GNS 314 · Mental Health Nursing', 'The stress–vulnerability model of mental illness suggests that', '["Illness appears when stress exceeds a vulnerable person''s ability to cope, so reducing stress and building coping skills prevents relapse", "Everyone exposed to stress becomes mentally ill", "Stress has no role in mental illness", "Vulnerability can never be reduced"]'::jsonb, 0, '✔ Illness appears when stress exceeds a vulnerable person''s ability to cope, so reducing stress and building coping skills prevents relapse: It explains why the same stress affects people differently.

Why the other options are wrong:
✘ Everyone exposed to stress becomes mentally ill: Vulnerability differs between people.
✘ Stress has no role in mental illness: Stress often triggers episodes.
✘ Vulnerability can never be reduced: Coping skills, medication and support reduce risk.'),
('GNS 314 · Mental Health Nursing', 'A key feature that distinguishes psychosis from neurosis is', '["Presence of anxiety", "Loss of contact with reality, shown by hallucinations or delusions", "Response to counselling only", "Age of onset"]'::jsonb, 1, '✔ Loss of contact with reality, shown by hallucinations or delusions: In neurosis (e.g. anxiety) the person knows their fears are excessive and keeps contact with reality.

Why the other options are wrong:
✘ Presence of anxiety: Anxiety occurs in both.
✘ Age of onset: Not the distinguishing feature.
✘ Response to counselling only: Not the distinguishing feature.'),
('GNS 314 · Mental Health Nursing', 'Organic mental disorders are those caused by', '["Spiritual causes", "An identifiable physical disease or damage affecting the brain, such as delirium and dementia", "Personality traits only", "Purely psychological stress"]'::jsonb, 1, '✔ An identifiable physical disease or damage affecting the brain, such as delirium and dementia: Examples of causes are infection, head injury, drugs, metabolic disturbances and degenerative disease.

Why the other options are wrong:
✘ Purely psychological stress: That suggests a functional disorder.
✘ Personality traits only: Not organic.
✘ Spiritual causes: Not a medical category.'),
('GNS 314 · Mental Health Nursing', 'The current classification systems for mental disorders are', '["Maslow''s hierarchy", "The Lunacy Act classification", "ICD-11 (World Health Organization) and DSM-5-TR (American Psychiatric Association)", "The Glasgow Coma Scale and APGAR score"]'::jsonb, 2, '✔ ICD-11 (World Health Organization) and DSM-5-TR (American Psychiatric Association): Both give agreed criteria so diagnoses are consistent across countries.

Why the other options are wrong:
✘ The Glasgow Coma Scale and APGAR score: These assess consciousness and newborns.
✘ The Lunacy Act classification: The Lunacy Act was a law, now replaced.
✘ Maslow''s hierarchy: That is a theory of needs.'),
('GNS 314 · Mental Health Nursing', 'The law that now governs mental health care in Nigeria is', '["The Nursing and Midwifery Act only", "The National Mental Health Act 2021, which replaced the colonial Lunacy Act", "There is no mental health law in Nigeria", "The Lunacy Act of 1958 as the current law"]'::jsonb, 1, '✔ The National Mental Health Act 2021, which replaced the colonial Lunacy Act: It protects patients'' rights, bans inhumane treatment such as chaining, and sets rules and reviews for involuntary admission.

Why the other options are wrong:
✘ The Lunacy Act of 1958 as the current law: It has been repealed.
✘ The Nursing and Midwifery Act only: That regulates nurses, not mental health care.
✘ There is no mental health law in Nigeria: The 2021 Act is now law.'),
('GNS 314 · Mental Health Nursing', 'Using respectful, non-stigmatising language, the nurse should describe a patient as', '["\"A schizophrenic\"", "\"A person with schizophrenia\"", "\"A madman\"", "\"A lunatic\""]'::jsonb, 1, '✔ "A person with schizophrenia": Person-first language reminds staff that the illness is only one part of the person and reduces stigma.

Why the other options are wrong:
✘ "A schizophrenic": Labels the person by the illness.
✘ "A madman": Offensive and stigmatising.
✘ "A lunatic": Offensive, outdated term.'),
('GNS 314 · Mental Health Nursing', 'The WHO programme that trains non-specialist health workers to manage mental disorders in primary care is', '["The mhGAP (Mental Health Gap Action Programme)", "The EPI programme", "DOTS", "IMCI only"]'::jsonb, 0, '✔ The mhGAP (Mental Health Gap Action Programme): It gives simple guidelines for depression, psychosis, epilepsy, substance use and child disorders, so nurses and CHEWs can treat common conditions.

Why the other options are wrong:
✘ The EPI programme: EPI is immunisation.
✘ IMCI only: IMCI covers childhood illness.
✘ DOTS: DOTS is for tuberculosis.'),
('GNS 314 · Mental Health Nursing', 'The Mental State Examination is best described as', '["A structured description of the patient''s mental functioning at the time of the interview", "A record of the patient''s childhood only", "A blood test for mental illness", "An IQ test"]'::jsonb, 0, '✔ A structured description of the patient''s mental functioning at the time of the interview: It is like a physical examination of the mind; ASEPTIC is a common way to remember its headings.

Why the other options are wrong:
✘ A blood test for mental illness: No blood test diagnoses most mental illness.
✘ A record of the patient''s childhood only: That is part of the personal history.
✘ An IQ test: Cognition is only one part.'),
('GNS 314 · Mental Health Nursing', 'In the Mental State Examination, "mood" refers to', '["The speed of speech", "The nurse''s observation of facial expression", "What the patient says they feel, recorded in their own words", "The patient''s level of consciousness"]'::jsonb, 2, '✔ What the patient says they feel, recorded in their own words: Affect is the emotion the nurse observes, such as flat, labile or incongruent.

Why the other options are wrong:
✘ The nurse''s observation of facial expression: That is affect.
✘ The patient''s level of consciousness: That is part of cognition.
✘ The speed of speech: That is speech.'),
('GNS 314 · Mental Health Nursing', 'A patient describes the death of her mother while laughing. This is an example of', '["Flat affect", "Incongruent affect", "Euthymic mood", "Labile affect"]'::jsonb, 1, '✔ Incongruent affect: The emotion shown does not match the content; it is often seen in schizophrenia.

Why the other options are wrong:
✘ Labile affect: Labile means emotions change rapidly.
✘ Flat affect: Flat means little emotional expression.
✘ Euthymic mood: Euthymic means normal mood.'),
('GNS 314 · Mental Health Nursing', 'A patient sees a coat hanging on a door at night and believes it is a man. This is', '["A delusion", "A hallucination", "An obsession", "An illusion"]'::jsonb, 3, '✔ An illusion: An illusion is a misinterpretation of a real stimulus; a hallucination has no stimulus at all.

Why the other options are wrong:
✘ A hallucination: There is a real stimulus (the coat).
✘ A delusion: A delusion is a false belief, not a perception.
✘ An obsession: An obsession is an intrusive thought.'),
('GNS 314 · Mental Health Nursing', 'A patient whose speech jumps rapidly from one topic to another, with each idea loosely connected, is showing', '["Thought block", "Perseveration", "Flight of ideas, typical of mania", "Poverty of speech"]'::jsonb, 2, '✔ Flight of ideas, typical of mania: Thoughts race and connections are by sound or association; speech is usually pressured.

Why the other options are wrong:
✘ Thought block: Thought block is a sudden stop in the flow of thought.
✘ Poverty of speech: That is reduced speech.
✘ Perseveration: Perseveration is repeating the same idea.'),
('GNS 314 · Mental Health Nursing', 'Thought insertion, a first-rank symptom of schizophrenia, means', '["The patient repeats others'' words", "The patient cannot think at all", "The patient believes thoughts are being put into their mind by an outside force", "The patient has many thoughts at once"]'::jsonb, 2, '✔ The patient believes thoughts are being put into their mind by an outside force: Thought withdrawal (thoughts taken away) and thought broadcasting (others can hear thoughts) are related symptoms.

Why the other options are wrong:
✘ The patient has many thoughts at once: That suggests racing thoughts.
✘ The patient cannot think at all: Not the meaning.
✘ The patient repeats others'' words: That is echolalia.'),
('GNS 314 · Mental Health Nursing', 'Insight in mental health means', '["The patient''s awareness that they are ill and need treatment", "The patient''s memory of childhood", "The patient''s intelligence", "The patient''s eyesight"]'::jsonb, 0, '✔ The patient''s awareness that they are ill and need treatment: Poor insight predicts stopping medication and relapse; it is common in psychosis and mania.

Why the other options are wrong:
✘ The patient''s eyesight: Not the meaning.
✘ The patient''s intelligence: Not the meaning.
✘ The patient''s memory of childhood: Not the meaning.'),
('GNS 314 · Mental Health Nursing', 'A collateral history in psychiatry is obtained from', '["A laboratory report", "A relative, friend or another informant who knows the patient, with consent", "A newspaper", "The patient only"]'::jsonb, 1, '✔ A relative, friend or another informant who knows the patient, with consent: It fills gaps when the patient lacks insight or cannot give a clear account.

Why the other options are wrong:
✘ The patient only: That is the main history.
✘ A laboratory report: Not a history.
✘ A newspaper: Not appropriate.'),
('GNS 314 · Mental Health Nursing', 'When interviewing a potentially aggressive patient, the nurse should', '["Sit at an angle, keep a clear exit for both, stay calm and inform colleagues where she is", "Lock the door behind her", "Interview alone without telling anyone", "Stand very close and stare at the patient"]'::jsonb, 0, '✔ Sit at an angle, keep a clear exit for both, stay calm and inform colleagues where she is: These steps keep both patient and nurse safe and reduce threat.

Why the other options are wrong:
✘ Lock the door behind her: Removes the escape route.
✘ Stand very close and stare at the patient: Feels threatening.
✘ Interview alone without telling anyone: Unsafe.'),
('GNS 314 · Mental Health Nursing', 'According to Peplau, the phase in which the nurse and patient first meet, clarify roles and agree goals is the', '["Evaluation phase", "Orientation phase", "Exploitation phase", "Resolution phase"]'::jsonb, 1, '✔ Orientation phase: Trust and boundaries are established here; later phases are identification, exploitation and resolution.

Why the other options are wrong:
✘ Resolution phase: That is the ending.
✘ Exploitation phase: The patient uses services in this phase.
✘ Evaluation phase: Not one of Peplau''s phases.'),
('GNS 314 · Mental Health Nursing', 'In Peplau''s model, the phase in which the patient becomes more independent and the relationship ends is', '["Identification", "Resolution (termination)", "Orientation", "Exploitation"]'::jsonb, 1, '✔ Resolution (termination): Planning for ending begins at orientation so the patient is prepared.

Why the other options are wrong:
✘ Orientation: That is the start.
✘ Identification: The patient identifies with the nurse here.
✘ Exploitation: The patient uses help here.'),
('GNS 314 · Mental Health Nursing', 'Which nurse response to a patient''s distress is therapeutic?', '["\"You seem upset. Would you like to talk about what is worrying you?\"", "\"Why did you do that?\"", "\"You should just forget about it.\"", "\"Cheer up, it could be worse.\""]'::jsonb, 0, '✔ "You seem upset. Would you like to talk about what is worrying you?": It reflects the feeling and invites the patient to talk without judging.

Why the other options are wrong:
✘ "Cheer up, it could be worse.": Dismissive.
✘ "Why did you do that?": "Why" questions can sound accusing.
✘ "You should just forget about it.": Giving advice blocks exploration.'),
('GNS 314 · Mental Health Nursing', 'Using silence as a communication technique allows the patient to', '["Avoid answering questions", "Think and decide what to say without feeling rushed", "End the conversation quickly", "Feel ignored"]'::jsonb, 1, '✔ Think and decide what to say without feeling rushed: Purposeful silence shows the nurse is listening; it should be accompanied by attentive body language.

Why the other options are wrong:
✘ Feel ignored: Used well, silence shows attention.
✘ End the conversation quickly: Not its purpose.
✘ Avoid answering questions: Not its purpose.'),
('GNS 314 · Mental Health Nursing', 'A patient says, "Everyone is poisoning my food." The best initial response is', '["\"That sounds frightening. I don''t believe anyone is poisoning you, but I can see you feel unsafe; let''s talk about it.\"", "\"That''s nonsense, eat your food.\"", "Ignore the comment", "\"Yes, I''ll check your food for poison.\""]'::jsonb, 0, '✔ "That sounds frightening. I don''t believe anyone is poisoning you, but I can see you feel unsafe; let''s talk about it.": Acknowledge feelings, gently present reality and do not argue or agree.

Why the other options are wrong:
✘ "Yes, I''ll check your food for poison.": Reinforces the delusion.
✘ "That''s nonsense, eat your food.": Argumentative and dismissive.
✘ Ignore the comment: Misses the patient''s distress and possible risk.'),
('GNS 314 · Mental Health Nursing', 'A professional boundary violation in mental health nursing is', '["Explaining the ward routine", "Introducing yourself by name", "Giving a patient your personal phone number to call you at home", "Listening to the patient''s concerns"]'::jsonb, 2, '✔ Giving a patient your personal phone number to call you at home: Boundaries protect patients from exploitation and keep the relationship therapeutic.

Why the other options are wrong:
✘ Introducing yourself by name: Normal practice.
✘ Explaining the ward routine: Normal practice.
✘ Listening to the patient''s concerns: Normal practice.'),
('GNS 314 · Mental Health Nursing', 'A patient with alcohol dependence insists, "I can stop drinking any time; I don''t have a problem." This defence mechanism is', '["Denial", "Sublimation", "Regression", "Projection"]'::jsonb, 0, '✔ Denial: Refusing to accept a painful reality; it is a common barrier to treatment in substance misuse.

Why the other options are wrong:
✘ Projection: Projection attributes feelings to others.
✘ Sublimation: Sublimation channels urges into acceptable activities.
✘ Regression: Regression is returning to earlier behaviour.'),
('GNS 314 · Mental Health Nursing', 'A student who fails an exam says, "The questions were unfair and the hall was too hot." This is', '["Denial", "Rationalisation", "Displacement", "Repression"]'::jsonb, 1, '✔ Rationalisation: A logical-sounding excuse that protects self-esteem.

Why the other options are wrong:
✘ Displacement: Displacement moves feelings to another target.
✘ Repression: Repression is unconscious forgetting.
✘ Denial: Denial refuses to accept the failure exists.'),
('GNS 314 · Mental Health Nursing', 'A man angry with his supervisor goes home and shouts at his children. This is', '["Reaction formation", "Projection", "Displacement", "Sublimation"]'::jsonb, 2, '✔ Displacement: Feelings are moved from a threatening target to a safer one.

Why the other options are wrong:
✘ Projection: Projection attributes own feelings to others.
✘ Sublimation: Sublimation is a healthy outlet.
✘ Reaction formation: Reaction formation is acting opposite to true feelings.'),
('GNS 314 · Mental Health Nursing', 'A patient who feels hostile towards a nurse says, "That nurse hates me." This is', '["Displacement", "Undoing", "Rationalisation", "Projection"]'::jsonb, 3, '✔ Projection: The patient attributes their own unacceptable feelings to someone else.

Why the other options are wrong:
✘ Displacement: Not moving feelings to another target.
✘ Rationalisation: Not an excuse.
✘ Undoing: Undoing tries to cancel an act.'),
('GNS 314 · Mental Health Nursing', 'An adult patient in hospital starts sulking, crying loudly and wanting to be fed like a child. This defence mechanism is', '["Conversion", "Identification", "Regression", "Sublimation"]'::jsonb, 2, '✔ Regression: Returning to behaviour from an earlier developmental stage under stress, common in illness.

Why the other options are wrong:
✘ Sublimation: Not channelling urges.
✘ Identification: Identification is taking on another''s traits.
✘ Conversion: Conversion turns stress into physical symptoms.'),
('GNS 314 · Mental Health Nursing', 'Channelling aggressive urges into competitive sport is an example of', '["Repression", "Denial", "Sublimation", "Projection"]'::jsonb, 2, '✔ Sublimation: Considered a mature, healthy defence because it turns unacceptable impulses into socially valued activity.

Why the other options are wrong:
✘ Repression: Not forgetting.
✘ Denial: Not refusing reality.
✘ Projection: Not attributing feelings.'),
('GNS 314 · Mental Health Nursing', 'The difference between repression and suppression is that', '["Both are signs of psychosis", "Both are completely conscious", "Repression is unconscious forgetting, while suppression is a deliberate choice not to think about something", "Suppression is unconscious"]'::jsonb, 2, '✔ Repression is unconscious forgetting, while suppression is a deliberate choice not to think about something: Suppression is a conscious and healthier coping strategy.

Why the other options are wrong:
✘ Both are completely conscious: Repression is unconscious.
✘ Both are signs of psychosis: Everyone uses them.
✘ Suppression is unconscious: Suppression is conscious.'),
('GNS 314 · Mental Health Nursing', 'Reaction formation is shown when a person', '["Forgets a painful event", "Blames others", "Behaves in a way opposite to their true feelings, such as being overly kind to someone they dislike", "Returns to childish behaviour"]'::jsonb, 2, '✔ Behaves in a way opposite to their true feelings, such as being overly kind to someone they dislike: It hides unacceptable feelings behind the opposite behaviour.

Why the other options are wrong:
✘ Forgets a painful event: That is repression.
✘ Blames others: That is projection.
✘ Returns to childish behaviour: That is regression.'),
('GNS 314 · Mental Health Nursing', 'Schizophrenia most commonly begins', '["At birth", "In early childhood in most cases", "In late adolescence or early adulthood, slightly earlier in men", "Only after age 65"]'::jsonb, 2, '✔ In late adolescence or early adulthood, slightly earlier in men: Typical onset is 15–35 years; early recognition and treatment improve outcome.

Why the other options are wrong:
✘ In early childhood in most cases: Childhood onset is rare.
✘ Only after age 65: Late onset is uncommon.
✘ At birth: It is not present at birth.'),
('GNS 314 · Mental Health Nursing', 'The commonest type of hallucination in schizophrenia is', '["Tactile", "Visual", "Auditory (hearing voices)", "Olfactory"]'::jsonb, 2, '✔ Auditory (hearing voices): Voices may comment on the patient, discuss them in the third person or give commands; command hallucinations raise risk.

Why the other options are wrong:
✘ Visual: More typical of delirium and drug-induced states.
✘ Tactile: Seen with cocaine and alcohol withdrawal.
✘ Olfactory: Can occur in temporal lobe epilepsy.'),
('GNS 314 · Mental Health Nursing', 'The dopamine hypothesis of schizophrenia suggests that positive symptoms are linked to', '["Overactivity of dopamine pathways in the brain", "Low thyroid hormone", "Lack of insulin", "Too little serotonin only"]'::jsonb, 0, '✔ Overactivity of dopamine pathways in the brain: Antipsychotics work by blocking dopamine (D2) receptors.

Why the other options are wrong:
✘ Lack of insulin: Not related.
✘ Too little serotonin only: Serotonin is linked with depression.
✘ Low thyroid hormone: Not the explanation.'),
('GNS 314 · Mental Health Nursing', 'Which drug use in adolescence increases the risk of developing schizophrenia?', '["Paracetamol", "Heavy cannabis use", "Vitamin C", "Iron supplements"]'::jsonb, 1, '✔ Heavy cannabis use: The risk is higher with early, heavy and high-potency use, especially in genetically vulnerable people.

Why the other options are wrong:
✘ Paracetamol: Not linked.
✘ Vitamin C: Not linked.
✘ Iron supplements: Not linked.'),
('GNS 314 · Mental Health Nursing', 'Avolition, a negative symptom of schizophrenia, means', '["Excessive happiness", "Hearing voices", "Rapid speech", "Lack of motivation to start or complete activities"]'::jsonb, 3, '✔ Lack of motivation to start or complete activities: It is often mistaken for laziness; patients need encouragement and structured routines.

Why the other options are wrong:
✘ Hearing voices: That is a positive symptom.
✘ Rapid speech: Not avolition.
✘ Excessive happiness: Not avolition.'),
('GNS 314 · Mental Health Nursing', 'A long-acting depot antipsychotic is especially useful for patients who', '["Are allergic to all injections", "Have never had psychosis", "Need a sleeping tablet", "Often forget or refuse to take oral medication"]'::jsonb, 3, '✔ Often forget or refuse to take oral medication: Injections every 2–4 weeks improve adherence; examples are fluphenazine decanoate and haloperidol decanoate.

Why the other options are wrong:
✘ Have never had psychosis: Not indicated.
✘ Need a sleeping tablet: Not the purpose.
✘ Are allergic to all injections: Not suitable.'),
('GNS 314 · Mental Health Nursing', 'The commonest cause of relapse in schizophrenia is', '["Attending follow-up clinics", "Taking too much water", "Doing regular exercise", "Stopping antipsychotic medication"]'::jsonb, 3, '✔ Stopping antipsychotic medication: Others include stress, substance use and lack of family support; teach early warning signs.

Why the other options are wrong:
✘ Taking too much water: Not a common cause.
✘ Doing regular exercise: Exercise is helpful.
✘ Attending follow-up clinics: Follow-up reduces relapse.'),
('GNS 314 · Mental Health Nursing', 'Early warning signs of relapse in schizophrenia include', '["Poor sleep, social withdrawal, suspiciousness, irritability and neglect of self-care", "Improved concentration", "Regular attendance at work", "Normal appetite and sleep"]'::jsonb, 0, '✔ Poor sleep, social withdrawal, suspiciousness, irritability and neglect of self-care: Recognising them early allows treatment to be adjusted before a full relapse.

Why the other options are wrong:
✘ Improved concentration: Not a warning sign.
✘ Regular attendance at work: Not a warning sign.
✘ Normal appetite and sleep: Not warning signs.'),
('GNS 314 · Mental Health Nursing', 'A patient with catatonia may present with', '["Pressured speech and euphoria only", "Flashbacks of trauma", "Mutism, stupor, rigid posturing, waxy flexibility and refusal to eat or drink", "Excessive hand-washing"]'::jsonb, 2, '✔ Mutism, stupor, rigid posturing, waxy flexibility and refusal to eat or drink: It can be caused by schizophrenia, mood disorders or medical illness; risks include dehydration and clots; lorazepam or ECT help.

Why the other options are wrong:
✘ Pressured speech and euphoria only: That suggests mania.
✘ Excessive hand-washing: That suggests OCD.
✘ Flashbacks of trauma: That suggests PTSD.'),
('GNS 314 · Mental Health Nursing', 'Depression is diagnosed when low mood or loss of interest has lasted at least', '["1 year", "6 months", "2 weeks, with other symptoms such as poor sleep, low energy and guilt", "1 day"]'::jsonb, 2, '✔ 2 weeks, with other symptoms such as poor sleep, low energy and guilt: Shorter periods of sadness are a normal part of life.

Why the other options are wrong:
✘ 1 day: Too short.
✘ 6 months: Not required.
✘ 1 year: Not required.'),
('GNS 314 · Mental Health Nursing', 'A typical sleep disturbance in severe depression is', '["Needing no sleep with increased energy", "Sleepwalking", "Early morning waking, with mood often worst in the morning", "Sleeping 20 hours every day with high energy"]'::jsonb, 2, '✔ Early morning waking, with mood often worst in the morning: Anxiety more often causes difficulty falling asleep.

Why the other options are wrong:
✘ Sleeping 20 hours every day with high energy: Not typical.
✘ Needing no sleep with increased energy: That suggests mania.
✘ Sleepwalking: Not typical.'),
('GNS 314 · Mental Health Nursing', 'Risk of suicide may increase in the first weeks of antidepressant treatment because', '["Antidepressants cure depression in one day", "Antidepressants are addictive", "Energy improves before mood does, so the patient may now have the energy to act on suicidal thoughts", "The patient becomes unconscious"]'::jsonb, 2, '✔ Energy improves before mood does, so the patient may now have the energy to act on suicidal thoughts: Monitor closely in the early weeks.

Why the other options are wrong:
✘ Antidepressants cure depression in one day: They take 2–4 weeks.
✘ The patient becomes unconscious: Not the reason.
✘ Antidepressants are addictive: Not the reason.'),
('GNS 314 · Mental Health Nursing', 'Hypomania differs from mania because hypomania', '["Requires ECT in all cases", "Includes hallucinations always", "Is a form of depression", "Is milder, lasts at least 4 days, has no psychosis and does not severely impair functioning"]'::jsonb, 3, '✔ Is milder, lasts at least 4 days, has no psychosis and does not severely impair functioning: Mania lasts at least a week, may include psychosis and often needs admission.

Why the other options are wrong:
✘ Includes hallucinations always: Psychosis indicates mania.
✘ Is a form of depression: It is an elevated mood state.
✘ Requires ECT in all cases: Not the case.'),
('GNS 314 · Mental Health Nursing', 'When caring for a patient with acute mania who will not sit to eat, the nurse should', '["Offer large three-course meals only", "Ignore nutrition until mood settles", "Withhold food until the patient sits down", "Offer nutritious finger foods and drinks that can be taken while moving"]'::jsonb, 3, '✔ Offer nutritious finger foods and drinks that can be taken while moving: Patients with mania burn a lot of energy and may neglect eating.

Why the other options are wrong:
✘ Withhold food until the patient sits down: Risks malnutrition.
✘ Offer large three-course meals only: Unlikely to be eaten.
✘ Ignore nutrition until mood settles: Unsafe.'),
('GNS 314 · Mental Health Nursing', 'The usual therapeutic range of lithium in the blood is about', '["5–10 mmol/l", "135–145 mmol/l", "0.01–0.05 mmol/l", "0.4–1.0 mmol/l"]'::jsonb, 3, '✔ 0.4–1.0 mmol/l: Levels above about 1.5 mmol/l cause toxicity; samples are taken 12 hours after the last dose.

Why the other options are wrong:
✘ 5–10 mmol/l: Toxic levels.
✘ 135–145 mmol/l: That is the normal sodium range.
✘ 0.01–0.05 mmol/l: Too low to work.'),
('GNS 314 · Mental Health Nursing', 'Lithium toxicity is more likely when a patient', '["Becomes dehydrated, reduces salt intake or starts NSAIDs or diuretics", "Eats a normal salt diet", "Drinks plenty of water", "Takes paracetamol for headache"]'::jsonb, 0, '✔ Becomes dehydrated, reduces salt intake or starts NSAIDs or diuretics: These reduce lithium excretion by the kidneys.

Why the other options are wrong:
✘ Drinks plenty of water: Adequate hydration protects.
✘ Eats a normal salt diet: Steady salt intake is advised.
✘ Takes paracetamol for headache: Paracetamol does not raise lithium levels.'),
('GNS 314 · Mental Health Nursing', 'A patient on lithium develops coarse tremor, vomiting, diarrhoea and confusion. The nurse should', '["Withhold the next dose, report urgently and arrange a lithium level", "Give the dose with food", "Encourage exercise in hot weather", "Increase fluid restriction"]'::jsonb, 0, '✔ Withhold the next dose, report urgently and arrange a lithium level: These are signs of toxicity, which can cause fits, kidney failure and death.

Why the other options are wrong:
✘ Give the dose with food: Unsafe.
✘ Increase fluid restriction: Dehydration worsens toxicity.
✘ Encourage exercise in hot weather: Increases sweating and dehydration.'),
('GNS 314 · Mental Health Nursing', 'Postnatal depression differs from baby blues because postnatal depression', '["Lasts more than 2 weeks, impairs function and needs treatment", "Includes hallucinations in every case", "Only affects fathers", "Always resolves by day 10"]'::jsonb, 0, '✔ Lasts more than 2 weeks, impairs function and needs treatment: Baby blues start around day 3–5 and resolve without treatment within 2 weeks.

Why the other options are wrong:
✘ Always resolves by day 10: That describes blues.
✘ Only affects fathers: It mainly affects mothers.
✘ Includes hallucinations in every case: Hallucinations suggest psychosis.'),
('GNS 314 · Mental Health Nursing', 'A mother 5 days after delivery is confused, believes her baby is evil and hears voices. This is', '["Simple tiredness", "Normal baby blues", "Puerperal (postpartum) psychosis, a psychiatric emergency", "Mild postnatal depression"]'::jsonb, 2, '✔ Puerperal (postpartum) psychosis, a psychiatric emergency: Mother and baby are at risk; urgent psychiatric assessment and admission are needed.

Why the other options are wrong:
✘ Normal baby blues: Blues do not include psychosis.
✘ Mild postnatal depression: Psychotic features mean psychosis.
✘ Simple tiredness: Not consistent.'),
('GNS 314 · Mental Health Nursing', 'The most important question when assessing suicide risk is', '["Asking the patient''s neighbour instead", "Avoiding the subject to protect the patient", "Asking directly whether the patient has thought of ending their life and whether they have a plan and means", "Asking only about appetite"]'::jsonb, 2, '✔ Asking directly whether the patient has thought of ending their life and whether they have a plan and means: Direct questions do not increase risk and allow proper assessment.

Why the other options are wrong:
✘ Asking only about appetite: Not adequate.
✘ Avoiding the subject to protect the patient: Asking does not cause suicide.
✘ Asking the patient''s neighbour instead: Ask the patient directly.'),
('GNS 314 · Mental Health Nursing', 'A commonly used method of suicide in rural Nigeria that health workers should ask about is', '["Drinking clean water", "Overuse of vitamins only", "Eating too much fruit", "Ingestion of pesticides such as organophosphates or \"sniper\" (dichlorvos)"]'::jsonb, 3, '✔ Ingestion of pesticides such as organophosphates or "sniper" (dichlorvos): Restricting access to pesticides reduces suicide deaths.

Why the other options are wrong:
✘ Eating too much fruit: Not a method.
✘ Drinking clean water: Not a method.
✘ Overuse of vitamins only: Not a common method.'),
('GNS 314 · Mental Health Nursing', 'The nursing priority for a patient at high risk of suicide is', '["Leaving them in a single room with the door locked and unobserved", "Allowing home leave alone at once", "Close observation and a safe environment with removal of means", "Giving a week''s supply of tablets to keep"]'::jsonb, 2, '✔ Close observation and a safe environment with removal of means: Never leave a high-risk patient alone; check bathrooms, belts, cords and medicines.

Why the other options are wrong:
✘ Allowing home leave alone at once: Unsafe.
✘ Leaving them in a single room with the door locked and unobserved: Unsafe.
✘ Giving a week''s supply of tablets to keep: Risk of overdose.'),
('GNS 314 · Mental Health Nursing', 'During a panic attack, a patient''s tingling lips and fingers are usually caused by', '["Hyperventilation lowering carbon dioxide in the blood", "A stroke in every case", "Too much carbon dioxide", "Low haemoglobin"]'::jsonb, 0, '✔ Hyperventilation lowering carbon dioxide in the blood: Slowing breathing (in for 4, out for 6) relieves symptoms.

Why the other options are wrong:
✘ A stroke in every case: Not the usual cause.
✘ Low haemoglobin: Not the usual cause.
✘ Too much carbon dioxide: CO₂ falls with hyperventilation.'),
('GNS 314 · Mental Health Nursing', 'Systematic desensitisation for phobias involves', '["Sudden forced exposure to the worst fear without support", "Avoiding the feared object completely", "Gradual exposure to the feared object in steps while using relaxation techniques", "Long-term sedatives only"]'::jsonb, 2, '✔ Gradual exposure to the feared object in steps while using relaxation techniques: Anxiety falls with repeated exposure; it is highly effective.

Why the other options are wrong:
✘ Sudden forced exposure to the worst fear without support: That is flooding and is not first-line.
✘ Avoiding the feared object completely: Avoidance maintains the phobia.
✘ Long-term sedatives only: Not a psychological treatment.'),
('GNS 314 · Mental Health Nursing', 'A patient washes her hands 50 times a day because she fears germs, even though she knows it is excessive. This is', '["Normal hygiene", "Obsessive-compulsive disorder", "Mania", "Schizophrenia"]'::jsonb, 1, '✔ Obsessive-compulsive disorder: Obsessions are intrusive thoughts; compulsions are repetitive acts done to reduce anxiety.

Why the other options are wrong:
✘ Schizophrenia: She has insight and no psychosis.
✘ Mania: Not consistent.
✘ Normal hygiene: 50 times a day interfering with life is a disorder.'),
('GNS 314 · Mental Health Nursing', 'When caring for a patient with OCD, the nurse should', '["Allow time for rituals at first and gradually reduce them as part of the agreed plan", "Ignore the patient''s anxiety", "Forbid all rituals immediately", "Laugh at the rituals"]'::jsonb, 0, '✔ Allow time for rituals at first and gradually reduce them as part of the agreed plan: Stopping rituals suddenly causes severe anxiety; exposure and response prevention is the treatment.

Why the other options are wrong:
✘ Forbid all rituals immediately: Causes severe anxiety.
✘ Laugh at the rituals: Damages trust.
✘ Ignore the patient''s anxiety: Not therapeutic.'),
('GNS 314 · Mental Health Nursing', 'A student develops sudden inability to move her legs before an exam, with no physical cause found. This is most likely', '["Stroke", "Schizophrenia", "Malingering", "Dissociative (conversion) disorder"]'::jsonb, 3, '✔ Dissociative (conversion) disorder: Psychological stress is converted into physical symptoms; it is not deliberate pretending.

Why the other options are wrong:
✘ Malingering: Malingering is deliberate faking for gain.
✘ Stroke: No physical cause was found.
✘ Schizophrenia: No psychotic symptoms.'),
('GNS 314 · Mental Health Nursing', 'Malingering differs from conversion disorder because in malingering', '["There is always brain damage", "Symptoms are unconscious", "Symptoms are deliberately faked for an external reward such as money or avoiding duty", "The patient has psychosis"]'::jsonb, 2, '✔ Symptoms are deliberately faked for an external reward such as money or avoiding duty: In conversion disorder the symptoms are not deliberate.

Why the other options are wrong:
✘ Symptoms are unconscious: That is conversion.
✘ There is always brain damage: Not the case.
✘ The patient has psychosis: Not the case.'),
('GNS 314 · Mental Health Nursing', 'Physical signs of anorexia nervosa include', '["Tachycardia with obesity", "Weight gain and high blood pressure", "Increased menstrual flow", "Very low weight, amenorrhoea, lanugo hair, bradycardia, low blood pressure and cold intolerance"]'::jsonb, 3, '✔ Very low weight, amenorrhoea, lanugo hair, bradycardia, low blood pressure and cold intolerance: It has the highest death rate of any mental illness.

Why the other options are wrong:
✘ Weight gain and high blood pressure: Not typical.
✘ Tachycardia with obesity: Not typical.
✘ Increased menstrual flow: Periods usually stop.'),
('GNS 314 · Mental Health Nursing', 'Repeated self-induced vomiting in bulimia nervosa can cause', '["Low potassium, dental erosion, swollen salivary glands and calluses on the knuckles (Russell''s sign)", "Improved teeth", "High potassium", "Weight below 12 kg in adults always"]'::jsonb, 0, '✔ Low potassium, dental erosion, swollen salivary glands and calluses on the knuckles (Russell''s sign): Low potassium can cause dangerous heart rhythms.

Why the other options are wrong:
✘ High potassium: Vomiting lowers potassium.
✘ Weight below 12 kg in adults always: Weight is often normal in bulimia.
✘ Improved teeth: Acid erodes enamel.'),
('GNS 314 · Mental Health Nursing', 'When refeeding a severely underweight patient with anorexia, the nurse must watch for', '["Immediate weight loss", "Refeeding syndrome, with dangerously low phosphate, potassium and magnesium", "Hyperthermia only", "Excess energy"]'::jsonb, 1, '✔ Refeeding syndrome, with dangerously low phosphate, potassium and magnesium: Start feeding gradually and monitor electrolytes and heart function.

Why the other options are wrong:
✘ Hyperthermia only: Not the main risk.
✘ Immediate weight loss: Not the risk.
✘ Excess energy: Not the risk.'),
('GNS 314 · Mental Health Nursing', 'Tolerance in substance dependence means', '["Feeling sick after one drink", "Needing larger amounts to get the same effect", "Allergy to the drug", "Being able to stop easily"]'::jsonb, 1, '✔ Needing larger amounts to get the same effect: Along with withdrawal, craving and loss of control, it is a feature of dependence.

Why the other options are wrong:
✘ Being able to stop easily: Not the meaning.
✘ Feeling sick after one drink: Not tolerance.
✘ Allergy to the drug: Not tolerance.'),
('GNS 314 · Mental Health Nursing', 'Two or more "yes" answers on the CAGE questionnaire suggest', '["A likely alcohol problem needing further assessment", "Normal drinking", "Schizophrenia", "Diabetes"]'::jsonb, 0, '✔ A likely alcohol problem needing further assessment: CAGE asks about cutting down, annoyance at criticism, guilt and an eye-opener drink.

Why the other options are wrong:
✘ Normal drinking: Two or more positive answers are significant.
✘ Diabetes: Not related.
✘ Schizophrenia: Not related.'),
('GNS 314 · Mental Health Nursing', 'Delirium tremens usually develops', '["Within 1 hour of drinking", "In people who never drink", "48–72 hours after the last drink in a dependent drinker", "Only after 2 weeks"]'::jsonb, 2, '✔ 48–72 hours after the last drink in a dependent drinker: It causes confusion, tremor, fever, tachycardia and vivid hallucinations; it is a medical emergency.

Why the other options are wrong:
✘ Within 1 hour of drinking: Too early.
✘ Only after 2 weeks: Too late.
✘ In people who never drink: Requires alcohol dependence.'),
('GNS 314 · Mental Health Nursing', 'Visual hallucinations of insects or small animals are typical of', '["Generalised anxiety disorder", "Obsessive-compulsive disorder", "Phobia", "Delirium tremens and other organic states"]'::jsonb, 3, '✔ Delirium tremens and other organic states: Visual hallucinations suggest an organic cause, while auditory hallucinations are more typical of schizophrenia.

Why the other options are wrong:
✘ Generalised anxiety disorder: Not typical.
✘ Obsessive-compulsive disorder: Not typical.
✘ Phobia: Not typical.'),
('GNS 314 · Mental Health Nursing', 'The drugs commonly used to manage alcohol withdrawal are', '["Benzodiazepines such as chlordiazepoxide or diazepam on a reducing schedule", "Antipsychotics alone", "Antibiotics", "More alcohol"]'::jsonb, 0, '✔ Benzodiazepines such as chlordiazepoxide or diazepam on a reducing schedule: They prevent seizures and delirium tremens.

Why the other options are wrong:
✘ Antipsychotics alone: They can lower the seizure threshold.
✘ More alcohol: Not treatment.
✘ Antibiotics: Not indicated.'),
('GNS 314 · Mental Health Nursing', 'Wernicke''s encephalopathy presents with', '["Confusion, ataxia and eye movement abnormalities (nystagmus or ophthalmoplegia)", "Hearing loss only", "Fever, rash and joint pain", "Weight gain and high energy"]'::jsonb, 0, '✔ Confusion, ataxia and eye movement abnormalities (nystagmus or ophthalmoplegia): It is caused by thiamine deficiency and treated with IV thiamine.

Why the other options are wrong:
✘ Fever, rash and joint pain: Not Wernicke''s.
✘ Weight gain and high energy: Not Wernicke''s.
✘ Hearing loss only: Not Wernicke''s.'),
('GNS 314 · Mental Health Nursing', 'Confabulation, seen in Korsakoff''s syndrome, means', '["Deliberately lying for money", "Filling gaps in memory with invented stories the patient believes are true", "Talking very fast", "Repeating others'' words"]'::jsonb, 1, '✔ Filling gaps in memory with invented stories the patient believes are true: It results from untreated thiamine deficiency damaging memory.

Why the other options are wrong:
✘ Deliberately lying for money: That is not confabulation.
✘ Repeating others'' words: That is echolalia.
✘ Talking very fast: That is pressured speech.'),
('GNS 314 · Mental Health Nursing', 'Disulfiram (Antabuse) helps people stay off alcohol because', '["Drinking while taking it causes an unpleasant reaction with flushing, vomiting and palpitations", "It makes alcohol taste sweeter", "It cures liver disease", "It removes alcohol cravings completely"]'::jsonb, 0, '✔ Drinking while taking it causes an unpleasant reaction with flushing, vomiting and palpitations: It works as a deterrent and requires motivation and consent.

Why the other options are wrong:
✘ It cures liver disease: It does not.
✘ It removes alcohol cravings completely: Naltrexone or acamprosate reduce craving.
✘ It makes alcohol taste sweeter: Not its action.'),
('GNS 314 · Mental Health Nursing', '"Mkpuru mmiri", a drug widely misused in parts of Nigeria, is', '["Methamphetamine, a stimulant that can cause psychosis, aggression and dependence", "A type of vitamin", "Herbal tea with no effects", "An antibiotic"]'::jsonb, 0, '✔ Methamphetamine, a stimulant that can cause psychosis, aggression and dependence: Health workers should recognise drug-induced psychosis and refer for treatment.

Why the other options are wrong:
✘ A type of vitamin: Not correct.
✘ An antibiotic: Not correct.
✘ Herbal tea with no effects: It is a powerful stimulant.'),
('GNS 314 · Mental Health Nursing', 'Motivational interviewing in substance misuse aims to', '["Shame the person publicly", "Help the person explore their own reasons for change and resolve mixed feelings, without confrontation", "Replace all other treatment", "Force the person to stop by threats"]'::jsonb, 1, '✔ Help the person explore their own reasons for change and resolve mixed feelings, without confrontation: It respects autonomy and increases readiness to change.

Why the other options are wrong:
✘ Force the person to stop by threats: Confrontation increases resistance.
✘ Shame the person publicly: Harmful.
✘ Replace all other treatment: It complements other care.'),
('GNS 314 · Mental Health Nursing', 'A key feature that distinguishes delirium from dementia is', '["Dementia always starts within hours", "Delirium never has a physical cause", "Delirium has a sudden onset with impaired attention and fluctuating consciousness", "Dementia is always reversible"]'::jsonb, 2, '✔ Delirium has a sudden onset with impaired attention and fluctuating consciousness: Dementia develops gradually over months to years with clear consciousness in the early stages.

Why the other options are wrong:
✘ Dementia always starts within hours: Dementia is gradual.
✘ Delirium never has a physical cause: Delirium always has a physical cause.
✘ Dementia is always reversible: Most dementia is progressive.'),
('GNS 314 · Mental Health Nursing', 'An 80-year-old becomes suddenly confused and agitated at night two days after admission with a urinary tract infection. The most likely diagnosis is', '["Alzheimer''s disease that started yesterday", "Delirium caused by the infection", "Schizophrenia starting in old age", "Normal ageing"]'::jsonb, 1, '✔ Delirium caused by the infection: Infection, dehydration, drugs and retention of urine are common triggers in older people; treat the cause.

Why the other options are wrong:
✘ Schizophrenia starting in old age: Unlikely with sudden onset and infection.
✘ Normal ageing: Sudden confusion is never normal ageing.
✘ Alzheimer''s disease that started yesterday: Dementia is gradual.'),
('GNS 314 · Mental Health Nursing', 'Nursing care for a patient with delirium includes', '["Keeping the room dark all day and night", "Routine physical restraint", "Treating the cause, reorientation with clocks and calendars, good lighting, familiar people, and avoiding restraints and unnecessary sedatives", "Frequent changes of nurse and bed"]'::jsonb, 2, '✔ Treating the cause, reorientation with clocks and calendars, good lighting, familiar people, and avoiding restraints and unnecessary sedatives: These reduce confusion and prevent falls.

Why the other options are wrong:
✘ Keeping the room dark all day and night: Darkness worsens disorientation.
✘ Frequent changes of nurse and bed: Increases confusion.
✘ Routine physical restraint: Increases agitation and injury.'),
('GNS 314 · Mental Health Nursing', 'A patient with dementia who repeatedly tries to leave the ward should be managed by', '["Shouting at them to stay in bed", "Locking them in a room alone", "Assessing the reason (pain, toilet, boredom, looking for home), providing safe walking space, distraction, identification and supervision", "Routine sedation"]'::jsonb, 2, '✔ Assessing the reason (pain, toilet, boredom, looking for home), providing safe walking space, distraction, identification and supervision: Wandering often has a cause that can be addressed.

Why the other options are wrong:
✘ Locking them in a room alone: Unsafe and distressing.
✘ Shouting at them to stay in bed: Increases distress.
✘ Routine sedation: Increases falls and confusion.'),
('GNS 314 · Mental Health Nursing', 'Attention-deficit hyperactivity disorder (ADHD) is characterised by', '["Symptoms only at home", "Hallucinations in childhood", "Inattention, hyperactivity and impulsivity starting before age 12 and present in more than one setting", "Starting only in adulthood"]'::jsonb, 2, '✔ Inattention, hyperactivity and impulsivity starting before age 12 and present in more than one setting: Management includes parent training, classroom support and sometimes stimulant medication such as methylphenidate.

Why the other options are wrong:
✘ Hallucinations in childhood: Not a feature.
✘ Symptoms only at home: Must occur in more than one setting.
✘ Starting only in adulthood: Onset is in childhood.'),
('GNS 314 · Mental Health Nursing', 'Nocturnal enuresis is defined as bedwetting in a child older than', '["3 months", "1 year", "2 years", "5 years"]'::jsonb, 3, '✔ 5 years: Management includes reassurance, fluid timing, toileting before bed, alarms and treating causes such as UTI or constipation.

Why the other options are wrong:
✘ 1 year: Bedwetting is normal at this age.
✘ 2 years: Still normal.
✘ 3 months: Normal in infants.'),
('GNS 314 · Mental Health Nursing', 'Cluster B personality disorders include', '["Schizophrenia and depression", "Antisocial, borderline, histrionic and narcissistic personality disorders", "Paranoid and schizoid", "Avoidant and dependent"]'::jsonb, 1, '✔ Antisocial, borderline, histrionic and narcissistic personality disorders: They are described as dramatic, emotional or erratic; cluster A is odd and cluster C anxious.

Why the other options are wrong:
✘ Paranoid and schizoid: These are cluster A.
✘ Avoidant and dependent: These are cluster C.
✘ Schizophrenia and depression: These are not personality disorders.'),
('GNS 314 · Mental Health Nursing', 'When caring for a patient with borderline personality disorder, the nurse should', '["Avoid discussing self-harm", "Give special privileges to stop complaints", "Be consistent, set clear limits, assess self-harm risk and ensure the whole team follows the same plan", "Change the care plan daily"]'::jsonb, 2, '✔ Be consistent, set clear limits, assess self-harm risk and ensure the whole team follows the same plan: This prevents "splitting", where staff are divided into good and bad.

Why the other options are wrong:
✘ Give special privileges to stop complaints: Encourages manipulation.
✘ Change the care plan daily: Inconsistency worsens behaviour.
✘ Avoid discussing self-harm: Self-harm is common and must be assessed.'),
('GNS 314 · Mental Health Nursing', 'Acute dystonia caused by antipsychotics typically appears', '["As a rash on the hands", "Within hours to days of starting or increasing the dose, with muscle spasms of the neck, jaw or eyes (oculogyric crisis)", "Only when the drug is stopped", "Only after 10 years of treatment"]'::jsonb, 1, '✔ Within hours to days of starting or increasing the dose, with muscle spasms of the neck, jaw or eyes (oculogyric crisis): It is treated with an anticholinergic such as procyclidine or benztropine.

Why the other options are wrong:
✘ Only after 10 years of treatment: That is more typical of tardive dyskinesia.
✘ Only when the drug is stopped: Not typical.
✘ As a rash on the hands: Not dystonia.'),
('GNS 314 · Mental Health Nursing', 'Akathisia, a side effect of antipsychotics, is', '["Excessive sleep", "Muscle stiffness only", "Involuntary lip-smacking after years of treatment", "An unpleasant inner restlessness with an urge to keep moving"]'::jsonb, 3, '✔ An unpleasant inner restlessness with an urge to keep moving: It can be mistaken for worsening agitation; reducing the dose or changing the drug helps.

Why the other options are wrong:
✘ Muscle stiffness only: That is parkinsonism.
✘ Involuntary lip-smacking after years of treatment: That is tardive dyskinesia.
✘ Excessive sleep: Not akathisia.'),
('GNS 314 · Mental Health Nursing', 'Tardive dyskinesia presents with', '["Hair loss", "Fever and rigidity in the first days", "Involuntary movements of the mouth, tongue and face, such as lip-smacking, after long-term antipsychotic use", "Muscle spasm of the neck in the first days"]'::jsonb, 2, '✔ Involuntary movements of the mouth, tongue and face, such as lip-smacking, after long-term antipsychotic use: It may be permanent; regular screening allows early dose changes.

Why the other options are wrong:
✘ Fever and rigidity in the first days: That suggests NMS.
✘ Muscle spasm of the neck in the first days: That is acute dystonia.
✘ Hair loss: Not tardive dyskinesia.'),
('GNS 314 · Mental Health Nursing', 'Tricyclic antidepressants such as amitriptyline are dangerous in overdose because they cause', '["Weight loss only", "Only mild drowsiness", "Cardiac arrhythmias, seizures and coma", "Increased urine output"]'::jsonb, 2, '✔ Cardiac arrhythmias, seizures and coma: Prescribe limited quantities to patients at risk of suicide; SSRIs are safer in overdose.

Why the other options are wrong:
✘ Only mild drowsiness: Overdose is life-threatening.
✘ Weight loss only: Not the danger.
✘ Increased urine output: Not the main danger.'),
('GNS 314 · Mental Health Nursing', 'Sodium valproate as a mood stabiliser should be avoided in women who may become pregnant because it', '["Causes serious birth defects such as neural tube defects and developmental problems", "Has no effect in pregnancy", "Cures pre-eclampsia", "Is only used in men"]'::jsonb, 0, '✔ Causes serious birth defects such as neural tube defects and developmental problems: Effective contraception and specialist advice are needed if it is used.

Why the other options are wrong:
✘ Has no effect in pregnancy: It is highly teratogenic.
✘ Cures pre-eclampsia: Not correct.
✘ Is only used in men: It is used in both, with precautions.'),
('GNS 314 · Mental Health Nursing', 'Before electroconvulsive therapy, the nurse should ensure', '["That the patient is awake without anaesthesia", "A heavy meal just before the procedure", "Informed consent, nil by mouth for about 6 hours, an empty bladder, removal of dentures and jewellery, and baseline vital signs", "Consent from a neighbour for a capable adult"]'::jsonb, 2, '✔ Informed consent, nil by mouth for about 6 hours, an empty bladder, removal of dentures and jewellery, and baseline vital signs: ECT is given under general anaesthesia with a muscle relaxant.

Why the other options are wrong:
✘ A heavy meal just before the procedure: Risk of aspiration.
✘ That the patient is awake without anaesthesia: ECT is done under anaesthesia.
✘ Consent from a neighbour for a capable adult: The patient consents.'),
('GNS 314 · Mental Health Nursing', 'The most common side effects after ECT are', '["Blindness", "Permanent paralysis", "Weight gain over months", "Headache, temporary confusion and short-term memory loss"]'::jsonb, 3, '✔ Headache, temporary confusion and short-term memory loss: These usually improve within hours to weeks; reassure and reorient the patient.

Why the other options are wrong:
✘ Permanent paralysis: Not a typical effect.
✘ Weight gain over months: Not a typical effect.
✘ Blindness: Not a typical effect.'),
('GNS 314 · Mental Health Nursing', 'Cognitive behavioural therapy (CBT) works by', '["Analysing dreams for hidden meanings only", "Punishing undesirable behaviour", "Giving medication only", "Helping the patient identify unhelpful thoughts, test them against evidence and change behaviours that maintain the problem"]'::jsonb, 3, '✔ Helping the patient identify unhelpful thoughts, test them against evidence and change behaviours that maintain the problem: It is effective for depression, anxiety, OCD, PTSD and eating disorders.

Why the other options are wrong:
✘ Analysing dreams for hidden meanings only: That is psychoanalysis.
✘ Giving medication only: CBT is a talking therapy.
✘ Punishing undesirable behaviour: Not CBT.'),
('GNS 314 · Mental Health Nursing', 'The first step in managing a patient who is becoming verbally aggressive is', '["Leaving the patient alone with others nearby", "Immediate physical restraint", "Arguing back loudly", "De-escalation, by speaking calmly, listening, acknowledging feelings, offering choices and giving personal space"]'::jsonb, 3, '✔ De-escalation, by speaking calmly, listening, acknowledging feelings, offering choices and giving personal space: Most violence can be prevented if staff intervene early in the escalation phase.

Why the other options are wrong:
✘ Immediate physical restraint: Restraint is a last resort.
✘ Arguing back loudly: Escalates aggression.
✘ Leaving the patient alone with others nearby: Puts others at risk.'),
('GNS 314 · Mental Health Nursing', 'After a patient has been restrained or given rapid tranquillisation, the nurse must', '["Leave the patient unobserved to sleep", "Monitor vital signs, airway and level of consciousness closely and document the event", "Give oral food immediately while drowsy", "Not record anything"]'::jsonb, 1, '✔ Monitor vital signs, airway and level of consciousness closely and document the event: Restraint and sedation carry risks such as breathing problems, positional asphyxia and falls.

Why the other options are wrong:
✘ Leave the patient unobserved to sleep: Unsafe.
✘ Give oral food immediately while drowsy: Risk of choking.
✘ Not record anything: All restrictive practice must be documented.'),
('GNS 314 · Mental Health Nursing', 'Neuroleptic malignant syndrome should be suspected in a patient on antipsychotics who has', '["High fever, severe muscle rigidity, confusion, unstable blood pressure and raised creatine kinase", "Weight gain over months", "Dry mouth only", "Mild constipation only"]'::jsonb, 0, '✔ High fever, severe muscle rigidity, confusion, unstable blood pressure and raised creatine kinase: Stop the antipsychotic, cool and hydrate, and transfer for urgent medical care.

Why the other options are wrong:
✘ Mild constipation only: Not NMS.
✘ Weight gain over months: Not NMS.
✘ Dry mouth only: Not NMS.'),
('GNS 314 · Mental Health Nursing', 'Community mental health nursing aims to', '["Support patients to live in the community with medication follow-up, home visits, family education, rehabilitation and early detection of relapse", "Only treat patients in prisons", "Replace medication with prayers only", "Keep all patients in hospital for life"]'::jsonb, 0, '✔ Support patients to live in the community with medication follow-up, home visits, family education, rehabilitation and early detection of relapse: It reduces readmissions and stigma.

Why the other options are wrong:
✘ Keep all patients in hospital for life: Outdated and harmful.
✘ Replace medication with prayers only: Not evidence-based.
✘ Only treat patients in prisons: Too narrow.'),
('GNS 314 · Mental Health Nursing', 'Psychoeducation for the family of a person with schizophrenia includes', '["Telling the family the patient is possessed", "Advising them to stop medication when the patient feels well", "Explaining the illness, the importance of medication, early warning signs of relapse and how to reduce stress at home", "Advising the family to keep the patient chained for safety"]'::jsonb, 2, '✔ Explaining the illness, the importance of medication, early warning signs of relapse and how to reduce stress at home: Family support reduces relapse rates.

Why the other options are wrong:
✘ Telling the family the patient is possessed: Increases stigma.
✘ Advising the family to keep the patient chained for safety: Inhumane and illegal.
✘ Advising them to stop medication when the patient feels well: Increases relapse.'),
('GNS 314 · Mental Health Nursing', 'Occupational therapy in mental health aims to', '["Rebuild daily living, social and work skills through structured activities", "Diagnose mental illness", "Keep patients in bed all day", "Give patients medication"]'::jsonb, 0, '✔ Rebuild daily living, social and work skills through structured activities: It improves independence, self-esteem and recovery.

Why the other options are wrong:
✘ Give patients medication: That is not OT''s role.
✘ Keep patients in bed all day: Inactivity worsens recovery.
✘ Diagnose mental illness: OT supports rehabilitation.'),
('GNS 314 · Mental Health Nursing', 'A voluntary (informal) psychiatric patient is one who', '["Agrees to admission and treatment and may ask to leave", "Must stay for at least one year", "Has no rights on the ward", "Is detained by the police without review"]'::jsonb, 0, '✔ Agrees to admission and treatment and may ask to leave: Involuntary admission is used only when a person with mental illness is a danger to self or others and refuses care, under the legal safeguards of the Mental Health Act.

Why the other options are wrong:
✘ Is detained by the police without review: Not voluntary.
✘ Has no rights on the ward: Voluntary patients keep their rights.
✘ Must stay for at least one year: There is no fixed stay.'),
('GNS 314 · Mental Health Nursing', 'Involuntary admission under mental health law is justified when', '["The patient disagrees with the nurse", "A person has a mental disorder, poses a serious risk to themselves or others, and refuses necessary treatment", "The patient is poor", "A family wants to punish a relative"]'::jsonb, 1, '✔ A person has a mental disorder, poses a serious risk to themselves or others, and refuses necessary treatment: The law requires assessment by qualified professionals, documentation and review, and the least restrictive option.

Why the other options are wrong:
✘ A family wants to punish a relative: Never a justification.
✘ The patient is poor: Not a justification.
✘ The patient disagrees with the nurse: Disagreement alone is not a reason.'),
('GNS 314 · Mental Health Nursing', 'The National Mental Health Act prohibits which practice still seen in some prayer camps and healing homes?', '["Family visits", "Counselling", "Chaining, beating or otherwise treating people with mental illness inhumanely", "Giving prescribed medication"]'::jsonb, 2, '✔ Chaining, beating or otherwise treating people with mental illness inhumanely: Patients have a right to dignity and humane care.

Why the other options are wrong:
✘ Giving prescribed medication: Prescribed treatment is allowed.
✘ Family visits: Visits are encouraged.
✘ Counselling: Counselling is part of care.'),
('GNS 314 · Mental Health Nursing', 'Levels of observation for a patient at risk include', '["Observation once a week only", "Observation only by family members", "No observation for suicidal patients", "General observation, intermittent checks (e.g. every 15 minutes), continuous within eyesight, and continuous within arm''s length"]'::jsonb, 3, '✔ General observation, intermittent checks (e.g. every 15 minutes), continuous within eyesight, and continuous within arm''s length: The level is set by risk and reviewed regularly.

Why the other options are wrong:
✘ Observation once a week only: Too infrequent for risk.
✘ No observation for suicidal patients: Unsafe.
✘ Observation only by family members: Staff are responsible on the ward.'),
('GNS 314 · Mental Health Nursing', 'A therapeutic (milieu) environment on a psychiatric ward means', '["Allowing no rules on the ward", "Using the whole ward environment, routine and community of patients and staff as part of treatment", "Focusing only on medication", "Keeping patients in their rooms all day"]'::jsonb, 1, '✔ Using the whole ward environment, routine and community of patients and staff as part of treatment: Safety, structure, involvement and respect help recovery.

Why the other options are wrong:
✘ Keeping patients in their rooms all day: Isolation is not therapeutic.
✘ Allowing no rules on the ward: Structure is part of a therapeutic milieu.
✘ Focusing only on medication: Milieu therapy uses the environment.'),
('GNS 314 · Mental Health Nursing', 'Group therapy is helpful because patients', '["Are given medication in groups only", "Never need to speak", "Learn they are not alone, share experiences, practise social skills and support each other", "Get individual medical examinations"]'::jsonb, 2, '✔ Learn they are not alone, share experiences, practise social skills and support each other: Yalom described "universality" and "instillation of hope" among its therapeutic factors.

Why the other options are wrong:
✘ Never need to speak: Participation is encouraged.
✘ Get individual medical examinations: Not its purpose.
✘ Are given medication in groups only: Not group therapy.'),
('GNS 314 · Mental Health Nursing', 'Kübler-Ross described the stages of grief as', '["Denial, anger, bargaining, depression and acceptance", "Fear, panic, flight and sleep", "Orientation, working and termination", "Shock, healing and forgetting only"]'::jsonb, 0, '✔ Denial, anger, bargaining, depression and acceptance: People do not always pass through them in order; the nurse supports the person at whichever stage they are.

Why the other options are wrong:
✘ Fear, panic, flight and sleep: Not the stages.
✘ Shock, healing and forgetting only: Not the model.
✘ Orientation, working and termination: That is Peplau''s model.'),
('GNS 314 · Mental Health Nursing', 'Grief becomes complicated (prolonged) when', '["Intense grief lasts much longer than expected (e.g. beyond 6–12 months) and seriously impairs daily life", "A person feels sad for a few weeks after a loss", "A person cries at a funeral", "A person talks about the deceased"]'::jsonb, 0, '✔ Intense grief lasts much longer than expected (e.g. beyond 6–12 months) and seriously impairs daily life: Such patients need assessment for depression and specialist support.

Why the other options are wrong:
✘ A person cries at a funeral: This is normal grief.
✘ A person feels sad for a few weeks after a loss: Normal grief.
✘ A person talks about the deceased: Normal and healthy.'),
('GNS 314 · Mental Health Nursing', 'Crisis intervention aims to', '["Provide immediate, short-term help to restore the person''s coping to at least the pre-crisis level", "Provide years of psychoanalysis", "Ignore the problem until it passes", "Admit every person in crisis to hospital"]'::jsonb, 0, '✔ Provide immediate, short-term help to restore the person''s coping to at least the pre-crisis level: It focuses on safety, the immediate problem and support systems.

Why the other options are wrong:
✘ Provide years of psychoanalysis: Not crisis intervention.
✘ Admit every person in crisis to hospital: Many are managed in the community.
✘ Ignore the problem until it passes: Not intervention.'),
('GNS 314 · Mental Health Nursing', 'Serotonin syndrome may occur when', '["A patient eats too much cheese on an SSRI", "Two or more drugs that increase serotonin are combined, such as an SSRI with tramadol or another antidepressant", "A patient drinks water", "A patient takes paracetamol"]'::jsonb, 1, '✔ Two or more drugs that increase serotonin are combined, such as an SSRI with tramadol or another antidepressant: Signs include agitation, fever, sweating, tremor, muscle twitching and diarrhoea; stop the drugs and seek urgent care.

Why the other options are wrong:
✘ A patient eats too much cheese on an SSRI: Cheese is a concern with MAOIs.
✘ A patient takes paracetamol: Not a cause.
✘ A patient drinks water: Not a cause.'),
('GNS 314 · Mental Health Nursing', 'Patients taking monoamine oxidase inhibitors (MAOIs) must avoid foods rich in tyramine because', '["Tyramine can cause a dangerous rise in blood pressure (hypertensive crisis)", "Tyramine stops the drug working", "Tyramine causes weight loss", "Tyramine causes low blood sugar"]'::jsonb, 0, '✔ Tyramine can cause a dangerous rise in blood pressure (hypertensive crisis): Foods include aged cheese, cured meats, fermented soy and some beers.

Why the other options are wrong:
✘ Tyramine causes low blood sugar: Not the risk.
✘ Tyramine stops the drug working: Not the main risk.
✘ Tyramine causes weight loss: Not the risk.'),
('GNS 314 · Mental Health Nursing', 'A patient on chlorpromazine should be advised to', '["Drink alcohol freely", "Sunbathe daily to improve the drug''s effect", "Stop the drug if mouth feels dry", "Avoid strong sunlight or use sun protection because it causes photosensitivity"]'::jsonb, 3, '✔ Avoid strong sunlight or use sun protection because it causes photosensitivity: Other side effects include sedation, postural hypotension, dry mouth and extrapyramidal effects.

Why the other options are wrong:
✘ Sunbathe daily to improve the drug''s effect: Risk of sunburn.
✘ Stop the drug if mouth feels dry: Discuss side effects; do not stop suddenly.
✘ Drink alcohol freely: Alcohol increases sedation.'),
('GNS 314 · Mental Health Nursing', 'Patients taking clozapine must report a sore throat or fever immediately because', '["It causes asthma", "It always causes the flu", "It is an antibiotic", "Clozapine can cause agranulocytosis, a dangerous fall in white blood cells"]'::jsonb, 3, '✔ Clozapine can cause agranulocytosis, a dangerous fall in white blood cells: Regular blood counts are mandatory during treatment.

Why the other options are wrong:
✘ It causes asthma: Not the main risk.
✘ It is an antibiotic: It is an antipsychotic.
✘ It always causes the flu: Not correct.'),
('GNS 314 · Mental Health Nursing', 'Common side effects of SSRIs such as fluoxetine include', '["Severe constipation and urinary retention as the main effects", "Hypertensive crisis with cheese", "Nausea, headache, anxiety, sleep problems and sexual dysfunction, usually early in treatment", "Agranulocytosis"]'::jsonb, 2, '✔ Nausea, headache, anxiety, sleep problems and sexual dysfunction, usually early in treatment: Warn patients that benefits take 2–4 weeks and not to stop suddenly.

Why the other options are wrong:
✘ Severe constipation and urinary retention as the main effects: These are more typical of tricyclics.
✘ Agranulocytosis: That is clozapine.
✘ Hypertensive crisis with cheese: That is MAOIs.'),
('GNS 314 · Mental Health Nursing', 'Benzodiazepines should usually be prescribed for no longer than 2–4 weeks because', '["They are antibiotics", "They stop working after one dose", "They cause tolerance and dependence, and stopping suddenly can cause withdrawal and seizures", "They cause high blood pressure"]'::jsonb, 2, '✔ They cause tolerance and dependence, and stopping suddenly can cause withdrawal and seizures: They are useful short-term for severe anxiety, alcohol withdrawal and agitation.

Why the other options are wrong:
✘ They stop working after one dose: Not correct.
✘ They cause high blood pressure: Not the main concern.
✘ They are antibiotics: They are sedatives.'),
('GNS 314 · Mental Health Nursing', 'Insomnia is best managed first by', '["Napping for several hours every afternoon", "Sleep hygiene, regular sleep times, avoiding caffeine and screens before bed, and treating underlying causes", "Drinking alcohol before bed", "Long-term sleeping tablets for everyone"]'::jsonb, 1, '✔ Sleep hygiene, regular sleep times, avoiding caffeine and screens before bed, and treating underlying causes: Hypnotics are used only short-term.

Why the other options are wrong:
✘ Long-term sleeping tablets for everyone: Risk of dependence.
✘ Drinking alcohol before bed: Alcohol disrupts sleep.
✘ Napping for several hours every afternoon: Reduces night-time sleep.'),
('GNS 314 · Mental Health Nursing', 'Somatic symptom disorder is characterised by', '["Elevated mood", "Hallucinations", "Distressing physical symptoms with excessive thoughts, worry or behaviour about them, whether or not a medical cause is found", "Deliberately faking symptoms"]'::jsonb, 2, '✔ Distressing physical symptoms with excessive thoughts, worry or behaviour about them, whether or not a medical cause is found: Regular review with one clinician and addressing anxiety help more than repeated tests.

Why the other options are wrong:
✘ Deliberately faking symptoms: That is malingering or factitious disorder.
✘ Hallucinations: Not a feature.
✘ Elevated mood: Not a feature.'),
('GNS 314 · Mental Health Nursing', 'Factitious disorder (Munchausen syndrome) involves', '["Psychosis with voices", "Deliberately producing symptoms to take on the sick role, without obvious external reward", "Unconscious physical symptoms caused by stress", "A genuine infection"]'::jsonb, 1, '✔ Deliberately producing symptoms to take on the sick role, without obvious external reward: It differs from malingering, where there is an external gain such as money.

Why the other options are wrong:
✘ Unconscious physical symptoms caused by stress: That is conversion disorder.
✘ Psychosis with voices: Not the definition.
✘ A genuine infection: Not the definition.'),
('GNS 314 · Mental Health Nursing', 'Down syndrome, a common cause of intellectual disability, is caused by', '["Poor parenting", "An extra chromosome 21 (trisomy 21)", "Lack of iodine", "Malaria in pregnancy"]'::jsonb, 1, '✔ An extra chromosome 21 (trisomy 21): The risk rises with maternal age; children need checks for heart defects, thyroid problems and hearing.

Why the other options are wrong:
✘ Lack of iodine: Iodine deficiency causes cretinism.
✘ Malaria in pregnancy: Not the cause.
✘ Poor parenting: Not the cause.'),
('GNS 314 · Mental Health Nursing', 'Epilepsy is relevant to mental health nursing because', '["It is often managed in mental health and neurology services and is linked with depression, psychosis and stigma", "It is contagious through saliva", "It never needs treatment", "It is a form of schizophrenia"]'::jsonb, 0, '✔ It is often managed in mental health and neurology services and is linked with depression, psychosis and stigma: In Nigeria epilepsy is often wrongly believed to be contagious or spiritual; education reduces stigma.

Why the other options are wrong:
✘ It is contagious through saliva: Epilepsy is not contagious.
✘ It is a form of schizophrenia: It is a neurological disorder.
✘ It never needs treatment: Anticonvulsants control most seizures.'),
('GNS 314 · Mental Health Nursing', 'First aid for a person having a generalised seizure includes', '["Protecting the head, moving dangerous objects away, timing the seizure and placing in the recovery position after the jerking stops", "Holding the limbs down firmly", "Putting a spoon between the teeth", "Pouring water on the face"]'::jsonb, 0, '✔ Protecting the head, moving dangerous objects away, timing the seizure and placing in the recovery position after the jerking stops: Never put anything in the mouth; call for help if it lasts over 5 minutes.

Why the other options are wrong:
✘ Putting a spoon between the teeth: Causes injury.
✘ Holding the limbs down firmly: Can cause fractures.
✘ Pouring water on the face: Risk of aspiration.'),
('GNS 314 · Mental Health Nursing', 'Burnout in mental health nurses is best prevented by', '["Avoiding all patient contact", "Clinical supervision, adequate staffing, team support, reflective practice and self-care", "Working extra shifts without breaks", "Hiding stress from colleagues"]'::jsonb, 1, '✔ Clinical supervision, adequate staffing, team support, reflective practice and self-care: Burnout causes emotional exhaustion, detachment and reduced effectiveness.

Why the other options are wrong:
✘ Working extra shifts without breaks: Increases burnout.
✘ Avoiding all patient contact: Not practical.
✘ Hiding stress from colleagues: Support helps prevent burnout.'),
('GNS 314 · Mental Health Nursing', 'The nurse''s role in health promotion for mental health includes', '["Only treating patients after admission", "Reducing stigma, teaching stress management, early detection in schools and clinics, and promoting healthy lifestyles", "Telling communities mental illness is untreatable", "Encouraging alcohol use to relieve stress"]'::jsonb, 1, '✔ Reducing stigma, teaching stress management, early detection in schools and clinics, and promoting healthy lifestyles: Prevention and early treatment reduce disability.

Why the other options are wrong:
✘ Telling communities mental illness is untreatable: Untrue and harmful.
✘ Encouraging alcohol use to relieve stress: Harmful.
✘ Only treating patients after admission: Prevention is also key.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 17 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 17 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 17 (Dec 2026)'
 group by programme order by programme;

commit;
