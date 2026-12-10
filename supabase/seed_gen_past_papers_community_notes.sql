-- General Nursing & Midwifery: starter practice question bank (Basic Nursing curriculum GNS codes + Midwifery section)
-- (233 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- General Nursing & Midwifery bank (same wording) is skipped. Only the General Nursing & Midwifery app sees these.
--   GNS 110–220 · Anatomy & Physiology: 23
--   GNS 112/227 · Nutrition & Dietetics: 29
--   GNS 122–320 · Medical-Surgical Nursing: 41
--   GNS 123–313 · Primary Health Care & Community Health: 76
--   GNS 124 · Microbiology & Infection Control: 2
--   GNS 125–223 · Pharmacology: 10
--   GNS 314 · Mental Health Nursing: 30
--   GST 310 · Management, Ethics & Professional Practice: 10
--   Midwifery · Family Planning & Reproductive Health: 12
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 314 · Mental Health Nursing', 'A man constantly seeks to be the centre of attention, expresses feelings with exaggerated drama and appears to do anything to be noticed and liked. The best description is', '["Histrionic personality disorder", "Schizoid personality disorder", "Mania", "Paranoid personality disorder"]'::jsonb, 0, '✔ Histrionic personality disorder: Histrionic people are dramatic, attention-seeking and emotionally shallow; they may be seductive or flamboyant to gain attention.

Why the other options are wrong:
✘ Schizoid personality disorder: Schizoid people are detached, prefer to be alone and show little emotion.
✘ Paranoid personality disorder: Paranoid people are suspicious and distrustful of others.
✘ Mania: Mania is an episode of a mood disorder (elated mood, pressured speech, little sleep), not a lifelong personality pattern.'),
('GNS 314 · Mental Health Nursing', 'Which feature is NOT typical of antisocial (dissocial) personality disorder?', '["Learning from past experience and punishment", "Low frustration tolerance", "Criminal activity", "Shallow relationships and lack of remorse"]'::jsonb, 0, '✔ Learning from past experience and punishment: People with antisocial personality typically fail to learn from experience or punishment and repeat harmful behaviour without guilt.

Why the other options are wrong:
✘ Low frustration tolerance: Typical; they are irritable and easily become aggressive.
✘ Criminal activity: Typical; repeated law-breaking is common.
✘ Shallow relationships and lack of remorse: Typical; they rarely form deep emotional bonds.'),
('GNS 314 · Mental Health Nursing', 'A person who is very orderly, punctual, rigid, perfectionistic, tidy and careful with money has which personality type?', '["Paranoid personality", "Anankastic (obsessive-compulsive) personality", "Schizoid personality", "Antisocial personality"]'::jsonb, 1, '✔ Anankastic (obsessive-compulsive) personality: Anankastic personality is marked by perfectionism, rigidity, excessive orderliness and preoccupation with rules. It differs from OCD, which has true obsessions and compulsions.

Why the other options are wrong:
✘ Paranoid personality: Marked by suspicion and mistrust.
✘ Antisocial personality: Marked by disregard for others and rules.
✘ Schizoid personality: Marked by emotional coldness and social detachment.'),
('GNS 314 · Mental Health Nursing', 'Unpredictable, impulsive behaviour, unstable relationships, intense anger, fear of abandonment and self-harm are typical of', '["Anankastic personality disorder", "Borderline (emotionally unstable) personality disorder", "Dependent personality disorder", "Schizoid personality disorder"]'::jsonb, 1, '✔ Borderline (emotionally unstable) personality disorder: Dialectical behaviour therapy is a common treatment. The nurse sets consistent limits and watches for self-harm.

Why the other options are wrong:
✘ Schizoid personality disorder: Detached and emotionally cold.
✘ Dependent personality disorder: Clinging and needing others to make decisions, but not typically impulsive or angry.
✘ Anankastic personality disorder: Rigid and perfectionistic.'),
('GNS 314 · Mental Health Nursing', 'Which feature suggests an ORGANIC (physical) cause of abnormal behaviour rather than a functional psychiatric disorder?', '["Formal thought disorder", "Delusions of guilt", "Prominent visual hallucinations with clouded consciousness", "Auditory hallucinations in clear consciousness"]'::jsonb, 2, '✔ Prominent visual hallucinations with clouded consciousness: Visual hallucinations and disorientation suggest delirium, drug or alcohol withdrawal, or brain disease. Functional psychoses such as schizophrenia more often cause auditory hallucinations in clear consciousness.

Why the other options are wrong:
✘ Auditory hallucinations in clear consciousness: More typical of schizophrenia.
✘ Delusions of guilt: Typical of severe depression.
✘ Formal thought disorder: Typical of schizophrenia.'),
('GNS 314 · Mental Health Nursing', 'A hallucination is best defined as', '["A false fixed belief not shared by others of the same culture", "A perception that occurs in the absence of any external stimulus", "An unwanted repetitive act", "A misinterpretation of a real external stimulus"]'::jsonb, 1, '✔ A perception that occurs in the absence of any external stimulus: The person truly sees, hears or feels something that is not there. Causes include schizophrenia, delirium, drugs, temporal lobe epilepsy and sensory deprivation.

Why the other options are wrong:
✘ A misinterpretation of a real external stimulus: That is an illusion (e.g. seeing a coat on a door as a person).
✘ A false fixed belief not shared by others of the same culture: That is a delusion.
✘ An unwanted repetitive act: That is a compulsion.'),
('GNS 314 · Mental Health Nursing', 'A patient in a dimly lit room believes the coat hanging on the door is a man watching him. This is', '["A hallucination", "An illusion", "A delusion of reference", "Depersonalisation"]'::jsonb, 1, '✔ An illusion: An illusion is a misperception of a real stimulus. It is common in delirium, fever, fear and poor lighting. Good lighting helps.

Why the other options are wrong:
✘ A hallucination: There is a real stimulus (the coat), so it is not a hallucination.
✘ A delusion of reference: A belief that events or remarks refer specifically to oneself.
✘ Depersonalisation: A feeling that oneself is unreal or detached.'),
('GNS 314 · Mental Health Nursing', 'Which is NOT a disorder of perception?', '["Compulsion", "Visual hallucination", "Illusion", "Auditory hallucination"]'::jsonb, 0, '✔ Compulsion: A compulsion is a disorder of behaviour/will: a repetitive act the person feels driven to perform (e.g. hand washing) to reduce anxiety.

Why the other options are wrong:
✘ Visual hallucination: A perception disorder.
✘ Auditory hallucination: A perception disorder.
✘ Illusion: A perception disorder.'),
('GNS 314 · Mental Health Nursing', 'Rapid shifting from one topic to another with only loose connections, often seen in mania, is called', '["Flight of ideas", "Hypochondriasis", "Thought blocking", "Delusion of grandeur"]'::jsonb, 0, '✔ Flight of ideas: It is a disorder of the stream (progression) of thought. Thought retardation (slowed thinking, typical of depression) and perseveration (repeating the same idea) are other stream disorders.

Why the other options are wrong:
✘ Thought blocking: A sudden stop in the train of thought.
✘ Hypochondriasis: Preoccupation with having a serious illness.
✘ Delusion of grandeur: A disorder of thought content.'),
('GNS 314 · Mental Health Nursing', 'Delusions are best described as', '["Beliefs that can easily be corrected by reasoning", "Always accompanied by hallucinations", "False, fixed beliefs held firmly despite evidence, which are not in keeping with the person''s culture", "Disorders of perception"]'::jsonb, 2, '✔ False, fixed beliefs held firmly despite evidence, which are not in keeping with the person''s culture: A belief must always be judged against the person''s cultural and religious background before it is called a delusion.

Why the other options are wrong:
✘ Always accompanied by hallucinations: Delusions can occur without hallucinations.
✘ Disorders of perception: They are disorders of thought content.
✘ Beliefs that can easily be corrected by reasoning: Delusions are not changed by reasoning or evidence.'),
('GNS 314 · Mental Health Nursing', 'Defence mechanisms are best described as', '["Always signs of mental illness", "Mostly unconscious mental processes that protect the ego from anxiety", "Physical reflexes of the body", "Conscious, deliberate plans to deceive others"]'::jsonb, 1, '✔ Mostly unconscious mental processes that protect the ego from anxiety: Used in moderation they are normal; overuse or immature mechanisms can lead to maladaptive behaviour.

Why the other options are wrong:
✘ Conscious, deliberate plans to deceive others: Most operate unconsciously.
✘ Always signs of mental illness: Everyone uses them.
✘ Physical reflexes of the body: They are psychological processes.'),
('GNS 314 · Mental Health Nursing', 'A man shouted at by his boss comes home and kicks his dog. Which defence mechanism is this?', '["Sublimation", "Projection", "Denial", "Displacement"]'::jsonb, 3, '✔ Displacement: Feelings are transferred from the real source (the boss) to a safer, less threatening target (the dog).

Why the other options are wrong:
✘ Projection: Attributing one''s own unacceptable feelings to someone else.
✘ Sublimation: Channelling impulses into socially acceptable activities.
✘ Denial: Refusing to accept reality.'),
('GNS 314 · Mental Health Nursing', 'Channelling aggressive or sexual impulses into socially acceptable activities, such as sport or art, is called', '["Repression", "Rationalisation", "Sublimation", "Regression"]'::jsonb, 2, '✔ Sublimation: It is considered a mature, healthy defence mechanism.

Why the other options are wrong:
✘ Repression: Unconsciously pushing painful thoughts out of awareness.
✘ Regression: Returning to behaviour of an earlier stage of development.
✘ Rationalisation: Giving acceptable reasons to justify behaviour.'),
('GNS 314 · Mental Health Nursing', 'Unconsciously pushing a painful or frightening memory out of awareness is called', '["Displacement", "Projection", "Repression", "Suppression"]'::jsonb, 2, '✔ Repression: It is unconscious. Suppression is the CONSCIOUS decision to put a thought aside.

Why the other options are wrong:
✘ Suppression: Suppression is conscious and deliberate.
✘ Projection: Attributing one''s own feelings to others.
✘ Displacement: Redirecting feelings to a safer target.'),
('GNS 314 · Mental Health Nursing', 'Which is NOT one of Freud''s psychosexual stages of development?', '["Castration stage", "Genital stage", "Phallic stage", "Oral stage"]'::jsonb, 0, '✔ Castration stage: The stages are oral, anal, phallic, latency and genital. "Castration anxiety" is a concept of the phallic stage, not a stage.

Why the other options are wrong:
✘ Oral stage: A stage (birth to about 18 months).
✘ Phallic stage: A stage (about 3–6 years).
✘ Genital stage: A stage (puberty onwards).'),
('GNS 314 · Mental Health Nursing', 'Which concept belongs to behaviourism and NOT to Freud''s psychodynamic theory?', '["Defence mechanisms", "Operant conditioning", "Instincts and drives", "Libidinal energy"]'::jsonb, 1, '✔ Operant conditioning: Operant conditioning (B. F. Skinner) explains learning through reinforcement and punishment. Psychodynamic theory focuses on instincts, libido, the unconscious and defence mechanisms.

Why the other options are wrong:
✘ Libidinal energy: A psychodynamic concept.
✘ Defence mechanisms: A psychodynamic concept.
✘ Instincts and drives: A psychodynamic concept.'),
('GNS 314 · Mental Health Nursing', 'A woman''s migraine headaches occur on days she must work with an unkind boss, and the headaches allow her to go home. Her headaches are being maintained by', '["Negative reinforcement", "Positive reinforcement", "Vicarious learning", "Punishment"]'::jsonb, 0, '✔ Negative reinforcement: A behaviour is strengthened because it REMOVES something unpleasant (contact with the boss).

Why the other options are wrong:
✘ Positive reinforcement: Strengthening by ADDING a reward.
✘ Punishment: Punishment reduces a behaviour.
✘ Vicarious learning: Learning by watching others.'),
('GNS 314 · Mental Health Nursing', 'The psychologist who described the "inferiority complex" was', '["Abraham Maslow", "Alfred Adler", "Carl Jung", "Sigmund Freud"]'::jsonb, 1, '✔ Alfred Adler: Adler taught that people strive to overcome feelings of inferiority; failure leads to an inferiority complex.

Why the other options are wrong:
✘ Sigmund Freud: Founder of psychoanalysis.
✘ Carl Jung: Described introversion/extraversion and the collective unconscious.
✘ Abraham Maslow: Described the hierarchy of needs.'),
('GNS 314 · Mental Health Nursing', 'The founder of psychoanalysis was', '["B. F. Skinner", "Sigmund Freud", "Carl Rogers", "Ivan Pavlov"]'::jsonb, 1, '✔ Sigmund Freud: He described the id, ego and superego, defence mechanisms and psychosexual stages.

Why the other options are wrong:
✘ Carl Rogers: Founder of client-centred (humanistic) therapy.
✘ B. F. Skinner: Behaviourist (operant conditioning).
✘ Ivan Pavlov: Classical conditioning.'),
('GNS 314 · Mental Health Nursing', 'Projective tests, such as the inkblot test, claim to reveal', '["Unconscious thoughts and feelings", "Intelligence quotient", "Parenting style", "Career aptitude"]'::jsonb, 0, '✔ Unconscious thoughts and feelings: The person projects hidden feelings onto ambiguous pictures.

Why the other options are wrong:
✘ Career aptitude: Measured by aptitude tests.
✘ Intelligence quotient: Measured by IQ tests.
✘ Parenting style: Not measured by projective tests.'),
('GNS 314 · Mental Health Nursing', 'Trying to judge personality by feeling the bumps on a person''s skull was called', '["Graphology", "Phrenology", "Astrology", "Physiognomy"]'::jsonb, 1, '✔ Phrenology: A discredited 19th-century practice. Judging personality from facial features was called physiognomy.

Why the other options are wrong:
✘ Physiognomy: Judging personality from the face.
✘ Astrology: Using the stars and birth date.
✘ Graphology: Judging personality from handwriting.'),
('GNS 314 · Mental Health Nursing', 'Humanistic psychologists, such as Maslow and Rogers, emphasised', '["Free will and the drive towards self-actualisation", "Behaviour as only learned responses to stimuli", "The id as the centre of personality", "Unconscious drives controlling behaviour"]'::jsonb, 0, '✔ Free will and the drive towards self-actualisation: They stressed personal growth, choice and the person''s own experience.

Why the other options are wrong:
✘ Unconscious drives controlling behaviour: Psychodynamic view.
✘ Behaviour as only learned responses to stimuli: Behaviourist view.
✘ The id as the centre of personality: Freudian concept.'),
('GNS 314 · Mental Health Nursing', 'Holding strong opposite feelings, such as love and hate, towards the same person at the same time is called', '["Euphoria", "Apathy", "Ambivalence", "Incongruity of affect"]'::jsonb, 2, '✔ Ambivalence: It can occur in health but is marked in schizophrenia (one of Bleuler''s "4 As"), depression and obsessional states.

Why the other options are wrong:
✘ Apathy: Lack of feeling or interest.
✘ Euphoria: Exaggerated feeling of well-being.
✘ Incongruity of affect: Emotion that does not match the content of thought.'),
('GNS 314 · Mental Health Nursing', 'A person who is unaware of the date, where they are, or who they are is described as', '["Disoriented", "Hallucinating", "Ambivalent", "Deluded"]'::jsonb, 0, '✔ Disoriented: Orientation is assessed in time, place and person. Disorientation is usually due to delirium, head injury, intoxication or dementia.

Why the other options are wrong:
✘ Deluded: Holding false fixed beliefs.
✘ Hallucinating: Perceiving without a stimulus.
✘ Ambivalent: Holding opposite feelings.'),
('GNS 314 · Mental Health Nursing', 'The main difference between a neurosis and a psychosis is that in neurosis the person', '["Always needs admission", "Keeps contact with reality and has insight into the problem", "Has hallucinations and delusions", "Has no anxiety"]'::jsonb, 1, '✔ Keeps contact with reality and has insight into the problem: Neuroses (anxiety, phobias, OCD, hypochondriasis) involve anxiety but no delusions or hallucinations. In psychosis, contact with reality and insight are lost.

Why the other options are wrong:
✘ Has hallucinations and delusions: Features of psychosis.
✘ Has no anxiety: Anxiety is the core of neurosis.
✘ Always needs admission: Most neuroses are treated as outpatients.'),
('GNS 314 · Mental Health Nursing', 'Before an electroencephalogram (EEG), the nurse should tell the patient that', '["The patient must fast for 24 hours", "An electric shock will be given through the scalp", "The test is painless, the hair should be washed and free of oil, and caffeine should be avoided beforehand", "Hair oil should be applied to improve contact"]'::jsonb, 2, '✔ The test is painless, the hair should be washed and free of oil, and caffeine should be avoided beforehand: Electrodes on the scalp only record electrical activity; no shock is given. Some tests need sleep deprivation. Anticonvulsants are stopped only if the doctor orders it.

Why the other options are wrong:
✘ An electric shock will be given through the scalp: EEG only records activity; it gives no current.
✘ Hair oil should be applied to improve contact: Oil interferes with electrode contact.
✘ The patient must fast for 24 hours: Not required; skipping meals can cause hypoglycaemia that affects the record.'),
('GNS 314 · Mental Health Nursing', 'An EEG is MOST useful in the diagnosis of', '["Myocardial infarction", "Fractures", "Peptic ulcer", "Seizure disorders (epilepsy)"]'::jsonb, 3, '✔ Seizure disorders (epilepsy): It also helps assess coma, encephalopathy, sleep disorders and brain death.

Why the other options are wrong:
✘ Myocardial infarction: Diagnosed by ECG and troponin.
✘ Peptic ulcer: Diagnosed by endoscopy.
✘ Fractures: Diagnosed by X-ray.'),
('GNS 314 · Mental Health Nursing', 'Aggression, lying, stealing and serious violation of rules in a child or adolescent suggest', '["Specific learning disorder", "Separation anxiety disorder", "Conduct disorder", "Autism spectrum disorder"]'::jsonb, 2, '✔ Conduct disorder: It is a persistent pattern of violating the rights of others and major social rules; it may progress to antisocial personality in adulthood.

Why the other options are wrong:
✘ Autism spectrum disorder: Social communication difficulty and restricted, repetitive behaviour.
✘ Separation anxiety disorder: Excessive fear of being away from attachment figures.
✘ Specific learning disorder: Difficulty in reading, writing or maths.'),
('GNS 314 · Mental Health Nursing', 'The disengagement theory of ageing states that', '["Older people should remain as active as in middle age", "Ageing is caused by free radicals damaging cells", "Older people and society gradually withdraw from each other, which is seen as natural and mutually beneficial", "Older people continue their earlier habits and personality"]'::jsonb, 2, '✔ Older people and society gradually withdraw from each other, which is seen as natural and mutually beneficial: It is a functionalist theory. Activity theory argues the opposite: staying active keeps older people satisfied.

Why the other options are wrong:
✘ Older people should remain as active as in middle age: Activity theory.
✘ Ageing is caused by free radicals damaging cells: A biological theory.
✘ Older people continue their earlier habits and personality: Continuity theory.'),
('GNS 314 · Mental Health Nursing', 'Which is NOT a recognised predictor of resilience to stress?', '["Positive life experiences", "Flexible coping strategies", "An extremely high level of physical exercise", "Supportive relationships"]'::jsonb, 2, '✔ An extremely high level of physical exercise: Resilience is linked to flexible coping, positive experiences, supportive relationships and personality traits such as optimism. Moderate activity helps; extreme exercise is not a predictor.

Why the other options are wrong:
✘ Flexible coping strategies: A predictor of resilience.
✘ Positive life experiences: A predictor of resilience.
✘ Supportive relationships: A strong predictor of resilience.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Home health care is best defined as', '["Care given only in hospitals", "Care given only by family members without professionals", "Health services provided to individuals and families in their own homes", "Care given only at night"]'::jsonb, 2, '✔ Health services provided to individuals and families in their own homes: Its aims are to promote health, help recovery, maintain independence, or provide comfort at the end of life.

Why the other options are wrong:
✘ Care given only in hospitals: That is institutional care.
✘ Care given only by family members without professionals: Home health care involves professionals working with the family.
✘ Care given only at night: Visits are arranged to meet need.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which factor has MOST increased the demand for home health care?', '["Fewer older people", "A fall in chronic diseases", "An ageing population with more chronic diseases and rising hospital costs", "A rise in the number of hospital beds"]'::jsonb, 2, '✔ An ageing population with more chronic diseases and rising hospital costs: Home care allows earlier discharge and is often cheaper and more comfortable for the patient.

Why the other options are wrong:
✘ A fall in chronic diseases: Chronic diseases are increasing.
✘ A rise in the number of hospital beds: Not the reason.
✘ Fewer older people: The number of older people is rising.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The approach of the nurse or midwife in home health care should be', '["Disease-centred only", "Physician-centred", "Client-centred", "Institution-centred"]'::jsonb, 2, '✔ Client-centred: The patient and family take part in decisions, and care fits their values, home and resources.

Why the other options are wrong:
✘ Physician-centred: Care is planned around the client, not the doctor.
✘ Disease-centred only: Ignores the person and family.
✘ Institution-centred: The home is not an institution.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The most important skills for a nurse working in home health care are', '["Strong interpersonal and communication skills, together with clinical and organisational skills", "Computer skills only", "Technical skills only", "Administrative skills only"]'::jsonb, 0, '✔ Strong interpersonal and communication skills, together with clinical and organisational skills: The nurse works alone in the client''s home and must build trust, teach the family and make independent decisions.

Why the other options are wrong:
✘ Technical skills only: Technical skill alone is not enough.
✘ Administrative skills only: Not enough on their own.
✘ Computer skills only: Not the core skill.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The nurse who established the Henry Street Settlement in New York and is famous for developing public health (visiting) nursing was', '["Florence Nightingale", "Lillian Wald", "Clara Barton", "Mary Seacole"]'::jsonb, 1, '✔ Lillian Wald: She founded the Henry Street Settlement in 1893, coined the term "public health nurse" and helped start insurance coverage for home nursing visits.

Why the other options are wrong:
✘ Florence Nightingale: Founder of modern nursing; she also supported district nursing, but Henry Street was Wald''s.
✘ Clara Barton: Founder of the American Red Cross.
✘ Mary Seacole: Nursed soldiers in the Crimean War.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A patient with impaired speech after a stroke should be referred to the', '["Medical social worker", "Physiotherapist", "Occupational therapist", "Speech and language therapist"]'::jsonb, 3, '✔ Speech and language therapist: They also assess and manage swallowing difficulty (dysphagia).

Why the other options are wrong:
✘ Physiotherapist: Restores mobility and strength.
✘ Occupational therapist: Restores daily living skills.
✘ Medical social worker: Helps with social, financial and practical problems.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The professional who helps a patient relearn daily living activities, such as dressing, cooking and bathing, and adapts the home is the', '["Pharmacist", "Speech therapist", "Dietitian", "Occupational therapist"]'::jsonb, 3, '✔ Occupational therapist: OTs focus on independence in activities of daily living, using aids and home adaptations.

Why the other options are wrong:
✘ Speech therapist: Deals with communication and swallowing.
✘ Dietitian: Deals with nutrition.
✘ Pharmacist: Deals with medicines.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which age-related change increases the risk of falls and fractures in older adults?', '["Faster reaction time", "Increased muscle strength", "Improved flexibility", "Loss of bone density and muscle mass with poorer balance"]'::jsonb, 3, '✔ Loss of bone density and muscle mass with poorer balance: Osteoporosis, weaker muscles and slower reflexes make falls and fractures more likely. Home safety checks are important.

Why the other options are wrong:
✘ Increased muscle strength: Muscle mass decreases with age.
✘ Improved flexibility: Joints become stiffer.
✘ Faster reaction time: Reactions slow with age.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which cardiovascular change is expected with normal ageing?', '["Less elastic, stiffer blood vessels, raising systolic blood pressure", "A more efficient heart muscle", "A lower risk of heart disease", "More elastic arteries"]'::jsonb, 0, '✔ Less elastic, stiffer blood vessels, raising systolic blood pressure: The heart also responds less to exercise and stress.

Why the other options are wrong:
✘ A more efficient heart muscle: Efficiency falls with age.
✘ A lower risk of heart disease: The risk rises with age.
✘ More elastic arteries: Arteries become stiffer.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which is NOT a normal skin change in older adults?', '["Thinning of the skin", "Slower wound healing", "Increased elasticity of the skin", "Age spots"]'::jsonb, 2, '✔ Increased elasticity of the skin: Skin becomes thinner, drier and LESS elastic, with age spots and slower healing; this raises the risk of tears and pressure injury.

Why the other options are wrong:
✘ Thinning of the skin: A normal ageing change.
✘ Age spots: A normal ageing change.
✘ Slower wound healing: A normal ageing change.'),
('GNS 123–313 · Primary Health Care & Community Health', 'High-frequency hearing loss in older people is called', '["Tinnitus", "Otosclerosis", "Presbycusis", "Presbyopia"]'::jsonb, 2, '✔ Presbycusis: Presbyopia is the age-related difficulty focusing on near objects. Both are sensory changes of ageing.

Why the other options are wrong:
✘ Presbyopia: Age-related long-sightedness for near objects.
✘ Otosclerosis: Fixation of the stapes, often in younger adults.
✘ Tinnitus: Ringing in the ears.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A "prescribing cascade" in an older patient means', '["Giving drugs in decreasing doses", "Using one drug for many diseases", "A side effect of one drug is mistaken for a new illness and treated with another drug", "Taking medicines exactly as prescribed"]'::jsonb, 2, '✔ A side effect of one drug is mistaken for a new illness and treated with another drug: This is a major cause of polypharmacy. The nurse reviews all medicines, including self-medication and herbal products.

Why the other options are wrong:
✘ Taking medicines exactly as prescribed: That is adherence.
✘ Giving drugs in decreasing doses: That is tapering.
✘ Using one drug for many diseases: Not the meaning.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which action by a home health nurse is INAPPROPRIATE for managing polypharmacy?', '["Teaching about the dangers of self-medication", "Supervising medicine intake and using a pill organiser", "Encouraging the patient to take several medicines without supervision", "Monitoring for side effects and interactions"]'::jsonb, 2, '✔ Encouraging the patient to take several medicines without supervision: The nurse should review medicines, teach about side effects, discourage self-medication, use pill organisers and monitor for interactions.

Why the other options are wrong:
✘ Teaching about the dangers of self-medication: Appropriate.
✘ Monitoring for side effects and interactions: Appropriate.
✘ Supervising medicine intake and using a pill organiser: Appropriate.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A written document in which a competent person states what treatment they do or do not want if they later become unable to decide is', '["A discharge summary", "A verbal order from a doctor", "A consent form for one procedure", "An advance directive"]'::jsonb, 3, '✔ An advance directive: Examples include a living will and a durable power of attorney for health care.

Why the other options are wrong:
✘ A verbal order from a doctor: A doctor''s order is not an advance directive.
✘ A consent form for one procedure: Covers only that procedure.
✘ A discharge summary: A record of hospital care.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A document that gives another named person the power to make health decisions for the patient if the patient becomes unable to is a', '["Do-not-resuscitate order", "Will and testament", "Living will", "Durable power of attorney for health care"]'::jsonb, 3, '✔ Durable power of attorney for health care: The named person (proxy) speaks for the patient according to the patient''s wishes.

Why the other options are wrong:
✘ Living will: States the patient''s own wishes about specific treatments.
✘ Do-not-resuscitate order: A medical order about CPR only.
✘ Will and testament: Deals with property after death.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A terminally ill patient writes in a living will that she does not want resuscitation. Which treatments is she most likely to refuse?', '["Pain relief", "Mouth care and turning", "Routine vaccinations", "Cardiopulmonary resuscitation and mechanical ventilation"]'::jsonb, 3, '✔ Cardiopulmonary resuscitation and mechanical ventilation: Living wills usually state wishes about life-sustaining treatment such as CPR, ventilation and tube feeding in terminal illness or unconsciousness.

Why the other options are wrong:
✘ Pain relief: Comfort care continues.
✘ Mouth care and turning: Basic comfort care continues.
✘ Routine vaccinations: Not the usual content of a living will.'),
('GNS 123–313 · Primary Health Care & Community Health', 'In the four principles of health care ethics, respecting a patient''s right to decide about his own care, including the choice to be cared for at home, is', '["Autonomy", "Non-maleficence", "Beneficence", "Justice"]'::jsonb, 0, '✔ Autonomy: Professionals may advise, but the final decision belongs to the competent patient.

Why the other options are wrong:
✘ Beneficence: Doing good.
✘ Non-maleficence: Doing no harm.
✘ Justice: Fairness and equal access.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Providing care to all clients without regard to age, religion, tribe or ability to pay reflects the ethical principle of', '["Justice", "Autonomy", "Veracity", "Fidelity"]'::jsonb, 0, '✔ Justice: Justice means fairness and equal distribution of resources and care.

Why the other options are wrong:
✘ Autonomy: Self-determination.
✘ Fidelity: Keeping promises.
✘ Veracity: Truth-telling.'),
('GNS 123–313 · Primary Health Care & Community Health', 'In home health care, which item must be documented at every visit to support continued service and payment?', '["The patient''s homebound status and the care given", "Only the time of arrival", "The patient''s social media activity", "The nurse''s personal opinions about the family"]'::jsonb, 0, '✔ The patient''s homebound status and the care given: Documentation also shows the quality and continuity of care and protects the nurse legally.

Why the other options are wrong:
✘ The nurse''s personal opinions about the family: Documentation must be objective.
✘ The patient''s social media activity: Not relevant.
✘ Only the time of arrival: Not enough.'),
('GNS 123–313 · Primary Health Care & Community Health', 'When carrying a nursing bag into a client''s home, the nurse should', '["Let children play with the bag", "Place the bag on the floor near the patient''s bed", "Place the bag on a clean, dry surface (e.g. on newspaper) and wash hands before opening it", "Open the bag before washing hands"]'::jsonb, 2, '✔ Place the bag on a clean, dry surface (e.g. on newspaper) and wash hands before opening it: This "bag technique" prevents carrying infection from one home to another.

Why the other options are wrong:
✘ Place the bag on the floor near the patient''s bed: Risks contamination.
✘ Open the bag before washing hands: Contaminates the clean contents.
✘ Let children play with the bag: Unsafe and contaminates contents.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Psychosocial care for a patient with chronic or terminal illness includes', '["Telling the family not to visit", "Avoiding discussion of feelings", "Attention to emotional, social, spiritual and cultural needs as well as physical symptoms", "Only giving medicines on time"]'::jsonb, 2, '✔ Attention to emotional, social, spiritual and cultural needs as well as physical symptoms: Such patients often have anxiety, fear and grief; psychosocial support improves quality of life.

Why the other options are wrong:
✘ Only giving medicines on time: Only physical care.
✘ Avoiding discussion of feelings: Feelings should be explored.
✘ Telling the family not to visit: Family support is part of psychosocial care.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which nurse response shows active listening during a home visit?', '["Looking at the phone while the patient talks", "Changing the subject when the patient is upset", "Interrupting to give advice quickly", "Nodding, keeping eye contact and saying \"I see, go on\""]'::jsonb, 3, '✔ Nodding, keeping eye contact and saying "I see, go on": These encourage the patient to continue and show attention.

Why the other options are wrong:
✘ Interrupting to give advice quickly: Blocks communication.
✘ Looking at the phone while the patient talks: Shows lack of interest.
✘ Changing the subject when the patient is upset: Blocks feelings.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The use of touch by a home health nurse', '["Should be used without asking in every culture", "Must always be avoided", "Can comfort and show care, such as holding a hand during a painful procedure, if culturally acceptable and welcomed", "Is only used to restrain patients"]'::jsonb, 2, '✔ Can comfort and show care, such as holding a hand during a painful procedure, if culturally acceptable and welcomed: Touch should respect the patient''s culture, gender norms and consent.

Why the other options are wrong:
✘ Must always be avoided: Appropriate touch is therapeutic.
✘ Should be used without asking in every culture: Cultural norms matter.
✘ Is only used to restrain patients: Not its purpose.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Alma-Ata Declaration on primary health care was adopted on', '["12 September 1978", "12 October 1978", "1 January 1980", "12 September 1988"]'::jsonb, 0, '✔ 12 September 1978: The WHO–UNICEF conference was held at Alma-Ata (now Almaty, Kazakhstan) from 6 to 12 September 1978 and set the goal of "Health for All by the year 2000".

Why the other options are wrong:
✘ 12 October 1978: Wrong month.
✘ 12 September 1988: Wrong year.
✘ 1 January 1980: Not the date.'),
('GNS 123–313 · Primary Health Care & Community Health', 'An infection that is naturally transmitted from vertebrate animals to humans is called a', '["Communicable disease only", "Nosocomial infection", "Zoonosis", "Endemic disease"]'::jsonb, 2, '✔ Zoonosis: Examples are rabies, Lassa fever (rats), anthrax, brucellosis and bovine tuberculosis.

Why the other options are wrong:
✘ Communicable disease only: Too general; includes person-to-person spread.
✘ Nosocomial infection: An infection acquired in a health facility.
✘ Endemic disease: A disease constantly present in an area.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A disease that is constantly present at a fairly steady level in a particular population or area is', '["Sporadic", "Endemic", "Pandemic", "Epidemic"]'::jsonb, 1, '✔ Endemic: Malaria is endemic in Nigeria. Epidemic is a sudden rise above the expected level; pandemic is an epidemic spreading across countries or continents.

Why the other options are wrong:
✘ Epidemic: A sudden increase above the usual level.
✘ Pandemic: Spread across many countries.
✘ Sporadic: Occasional scattered cases.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The neonatal mortality rate is the number of', '["Deaths of babies under 28 days of age per 1,000 live births in a year", "Deaths of children under 5 per 1,000 live births", "Deaths of infants under one year per 1,000 live births", "Stillbirths per 1,000 total births"]'::jsonb, 0, '✔ Deaths of babies under 28 days of age per 1,000 live births in a year: Most neonatal deaths in Nigeria are due to prematurity, birth asphyxia and infections (sepsis, tetanus).

Why the other options are wrong:
✘ Deaths of infants under one year per 1,000 live births: That is the infant mortality rate.
✘ Stillbirths per 1,000 total births: That is the stillbirth rate.
✘ Deaths of children under 5 per 1,000 live births: That is the under-five mortality rate.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The stillbirth rate is the number of babies born with no signs of life at 28 weeks or more per', '["100,000 live births", "1,000 women of childbearing age", "1,000 live births only", "1,000 total births (live births plus stillbirths)"]'::jsonb, 3, '✔ 1,000 total births (live births plus stillbirths): The denominator includes stillbirths because they are part of all births.

Why the other options are wrong:
✘ 1,000 live births only: Stillbirths must be included in the denominator.
✘ 100,000 live births: Used for maternal mortality ratio.
✘ 1,000 women of childbearing age: Used for fertility rates.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The perinatal mortality rate includes', '["Only maternal deaths", "Only deaths after 28 days", "Stillbirths and early neonatal deaths (first 7 days) per 1,000 total births", "Only deaths from 1 to 5 years"]'::jsonb, 2, '✔ Stillbirths and early neonatal deaths (first 7 days) per 1,000 total births: It reflects the quality of antenatal, delivery and newborn care.

Why the other options are wrong:
✘ Only deaths after 28 days: Those are post-neonatal deaths.
✘ Only maternal deaths: That is maternal mortality.
✘ Only deaths from 1 to 5 years: That is child mortality.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Case fatality rate is calculated as', '["New cases ÷ population at risk × 1,000", "Deaths from a disease ÷ total population × 1,000", "All existing cases ÷ total population × 1,000", "Deaths from a disease in a period ÷ cases of that disease in the same period × 100"]'::jsonb, 3, '✔ Deaths from a disease in a period ÷ cases of that disease in the same period × 100: It is a percentage showing how deadly a disease is (e.g. Lassa fever has a high case fatality rate).

Why the other options are wrong:
✘ Deaths from a disease ÷ total population × 1,000: That is a cause-specific mortality rate.
✘ New cases ÷ population at risk × 1,000: That is the incidence rate.
✘ All existing cases ÷ total population × 1,000: That is prevalence.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which principle of primary health care is considered the "hallmark" without which PHC cannot succeed?', '["Community participation", "Private sector control", "Expensive technology", "Hospital-based specialist care"]'::jsonb, 0, '✔ Community participation: People must be involved in planning, implementing and evaluating their own health services. Other principles are equity, intersectoral collaboration and appropriate technology.

Why the other options are wrong:
✘ Expensive technology: PHC uses appropriate, affordable technology.
✘ Hospital-based specialist care: PHC is first-contact community care.
✘ Private sector control: PHC belongs to the community and government.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The agency created in Nigeria in 1992 to ensure the sustainability of primary health care is the', '["NAFDAC", "National Primary Health Care Development Agency (NPHCDA)", "National Population Commission (NPC)", "Nigeria Centre for Disease Control (NCDC)"]'::jsonb, 1, '✔ National Primary Health Care Development Agency (NPHCDA): It supports PHC at state and local government level, including routine immunisation.

Why the other options are wrong:
✘ National Population Commission (NPC): Conducts the census.
✘ NAFDAC: Regulates food and drugs.
✘ Nigeria Centre for Disease Control (NCDC): Leads disease surveillance and outbreak response (set up later).'),
('GNS 123–313 · Primary Health Care & Community Health', 'Nigeria''s first National Health Policy, based on primary health care, was adopted in', '["1999", "1988", "2005", "1978"]'::jsonb, 1, '✔ 1988: It made PHC the foundation of the national health system; it has since been revised (e.g. 2016).

Why the other options are wrong:
✘ 1978: The year of Alma-Ata.
✘ 1999: Not the year.
✘ 2005: Not the year.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Primary health care is best described as', '["Essential care at the first point of contact, close to where people live and work", "Care provided in hospices only", "Care provided only by specialists", "Care provided only in teaching hospitals"]'::jsonb, 0, '✔ Essential care at the first point of contact, close to where people live and work: It is accessible, affordable and acceptable, and refers patients up to secondary and tertiary care when needed.

Why the other options are wrong:
✘ Care provided in hospices only: End-of-life care.
✘ Care provided only in teaching hospitals: Tertiary care.
✘ Care provided only by specialists: PHC uses mainly community-level workers.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which is NOT required to ensure equity in primary health care in Nigeria?', '["A national health insurance scheme", "Decentralising services to state and local governments", "Focusing solely on tertiary hospitals", "Essential drugs at affordable prices"]'::jsonb, 2, '✔ Focusing solely on tertiary hospitals: Equity needs services spread to all levels, especially local communities, plus health insurance and essential drugs.

Why the other options are wrong:
✘ A national health insurance scheme: Supports equity.
✘ Essential drugs at affordable prices: Supports equity.
✘ Decentralising services to state and local governments: Supports equity.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Community diagnosis is the process of identifying', '["Only what health workers think the community needs", "Only the diseases treated at the hospital", "Only the community''s income", "Both the felt needs and the identified needs of a community"]'::jsonb, 3, '✔ Both the felt needs and the identified needs of a community: Felt needs are what the people say they need; identified needs are found by health workers from data. Both guide the plan.

Why the other options are wrong:
✘ Only what health workers think the community needs: Ignores felt needs.
✘ Only the diseases treated at the hospital: Too narrow.
✘ Only the community''s income: Too narrow.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which method is NOT normally part of carrying out a community diagnosis?', '["Making decisions without visiting the community", "Household questionnaires", "Direct observation in the community", "Records from health centres"]'::jsonb, 0, '✔ Making decisions without visiting the community: Community diagnosis uses questionnaires and interviews, direct observation, records from health centres and meetings with leaders.

Why the other options are wrong:
✘ Household questionnaires: Used.
✘ Records from health centres: Used.
✘ Direct observation in the community: Used.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Scabies, trachoma and conjunctivitis are examples of "water-washed" diseases. Which is NOT water-washed?', '["Typhoid fever", "Bacterial conjunctivitis", "Scabies", "Trachoma"]'::jsonb, 0, '✔ Typhoid fever: Typhoid is a water-BORNE disease (spread by drinking contaminated water). Water-washed diseases are caused by too little water for personal hygiene.

Why the other options are wrong:
✘ Scabies: Water-washed.
✘ Trachoma: Water-washed.
✘ Bacterial conjunctivitis: Water-washed.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The disinfecting action of chlorine in water is mainly due to', '["Hydrogen ions", "Hypochlorous acid", "Calcium ions", "Hydrochloric acid"]'::jsonb, 1, '✔ Hypochlorous acid: Chlorine reacts with water to form hypochlorous acid (HOCl), which is far more germicidal than hypochlorite ions.

Why the other options are wrong:
✘ Hydrogen ions: Not the disinfectant.
✘ Hydrochloric acid: A by-product with little germicidal effect.
✘ Calcium ions: Not related.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The method of choice for purifying heavily polluted water on a large scale is', '["Superchlorination followed by dechlorination", "Storage for one day", "Boiling", "Ultraviolet light alone"]'::jsonb, 0, '✔ Superchlorination followed by dechlorination: A high dose of chlorine kills organisms quickly; excess chlorine is then removed to make the water drinkable.

Why the other options are wrong:
✘ Boiling: Effective but not practical on a large scale.
✘ Ultraviolet light alone: Not suitable for turbid, heavily polluted water.
✘ Storage for one day: Not enough for heavily polluted water.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Compared with a rapid sand filter, a slow sand filter', '["Is cheap and does NOT need highly skilled operators", "Requires highly skilled operators", "Removes bacteria poorly", "Filters water faster"]'::jsonb, 0, '✔ Is cheap and does NOT need highly skilled operators: Slow sand filters are simple and remove bacteria well (through the biological "vital layer"), but they need a large area and work slowly.

Why the other options are wrong:
✘ Requires highly skilled operators: True of rapid sand filters.
✘ Filters water faster: It is slower.
✘ Removes bacteria poorly: Slow sand filters remove bacteria very effectively.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A psychrometer (wet and dry bulb thermometer) is used to measure', '["Radiant heat", "Relative humidity of the air", "Atmospheric pressure", "Air velocity"]'::jsonb, 1, '✔ Relative humidity of the air: Humidity affects comfort and ventilation assessment.

Why the other options are wrong:
✘ Air velocity: Measured by an anemometer or kata thermometer.
✘ Radiant heat: Measured by a globe thermometer.
✘ Atmospheric pressure: Measured by a barometer.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Refuse is best defined as', '["Liquid waste from toilets", "Only plastic bottles", "Solid waste with no immediate use, from homes, schools, markets and industries", "Smoke from factories"]'::jsonb, 2, '✔ Solid waste with no immediate use, from homes, schools, markets and industries: Poorly disposed refuse blocks drains (causing flooding), breeds flies and rats and spreads disease.

Why the other options are wrong:
✘ Liquid waste from toilets: That is sewage.
✘ Only plastic bottles: Refuse includes all solid waste.
✘ Smoke from factories: That is air pollution.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which method of refuse disposal is considered unsanitary?', '["Composting", "Open dumping", "Controlled tipping (sanitary landfill)", "Incineration"]'::jsonb, 1, '✔ Open dumping: It breeds flies and rodents, causes bad odour, blocks waterways and leads to flooding and disease outbreaks.

Why the other options are wrong:
✘ Controlled tipping (sanitary landfill): Sanitary; refuse is compacted and covered with soil daily.
✘ Incineration: Sanitary if properly done.
✘ Composting: Sanitary when well managed.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Composting is the disposal of refuse by', '["Burning refuse in a closed furnace", "Spreading refuse on open land", "Decomposition of organic matter by aerobic micro-organisms into humus, which can be used as manure", "Dumping refuse into the sea"]'::jsonb, 2, '✔ Decomposition of organic matter by aerobic micro-organisms into humus, which can be used as manure: Alternate layers of refuse and soil are piled and turned regularly; it is cheap but laborious and can smell.

Why the other options are wrong:
✘ Burning refuse in a closed furnace: That is incineration.
✘ Dumping refuse into the sea: Sea dumping is not sanitary.
✘ Spreading refuse on open land: That is open dumping.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The main advantage of incineration of refuse is that it', '["Produces manure", "Requires no money or technology", "Greatly reduces the volume of waste and destroys pathogens, without breeding flies or rodents", "Allows rodents to breed"]'::jsonb, 2, '✔ Greatly reduces the volume of waste and destroys pathogens, without breeding flies or rodents: It is hygienic, especially for hospital waste, but expensive and needs skilled staff and maintenance.

Why the other options are wrong:
✘ Requires no money or technology: It is expensive.
✘ Produces manure: Composting produces manure.
✘ Allows rodents to breed: It prevents breeding.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A septic tank is an example of', '["A refuse disposal method", "A non-water-carriage system", "A water-carriage system of sewage disposal", "A water purification method"]'::jsonb, 2, '✔ A water-carriage system of sewage disposal: Water-carriage systems use water to carry excreta. Pit latrines and bucket latrines are non-water-carriage systems.

Why the other options are wrong:
✘ A non-water-carriage system: Pit latrines are non-water-carriage.
✘ A refuse disposal method: It handles sewage, not refuse.
✘ A water purification method: It treats sewage, not drinking water.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Scotch (adhesive) tape test applied to the perianal skin in the morning is used to diagnose infection with', '["Roundworm (Ascaris)", "Tapeworm", "Hookworm", "Pinworm (Enterobius vermicularis)"]'::jsonb, 3, '✔ Pinworm (Enterobius vermicularis): The female worm lays eggs around the anus at night, causing itching. Treat the whole household and stress hand washing and short nails.

Why the other options are wrong:
✘ Tapeworm: Diagnosed by segments or eggs in stool.
✘ Hookworm: Diagnosed by eggs in stool.
✘ Roundworm (Ascaris): Diagnosed by eggs in stool.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Guinea worm disease is medically called', '["Schistosomiasis", "Dracunculiasis", "Onchocerciasis", "Filariasis"]'::jsonb, 1, '✔ Dracunculiasis: Caused by Dracunculus medinensis from drinking water containing infected water fleas (Cyclops). Nigeria has been certified free of transmission.

Why the other options are wrong:
✘ Onchocerciasis: River blindness, spread by blackflies.
✘ Filariasis: Spread by mosquitoes; causes elephantiasis.
✘ Schistosomiasis: Spread by snails in fresh water.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Amoebiasis is mainly transmitted by the', '["Parenteral route", "Vector-borne route", "Faeco-oral route", "Airborne route"]'::jsonb, 2, '✔ Faeco-oral route: Through food or water contaminated with cysts of Entamoeba histolytica. Metronidazole is used in treatment.

Why the other options are wrong:
✘ Vector-borne route: Not spread by insects.
✘ Airborne route: Not airborne.
✘ Parenteral route: Not spread by blood.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The last naturally occurring case of smallpox in the world was in', '["1990", "1977", "1967", "1980"]'::jsonb, 1, '✔ 1977: It occurred in Somalia; WHO declared smallpox eradicated in 1980. Smallpox is the only human disease eradicated so far.

Why the other options are wrong:
✘ 1980: The year eradication was declared.
✘ 1967: The year the intensified eradication programme began.
✘ 1990: Too late.'),
('GNS 123–313 · Primary Health Care & Community Health', 'In which disease are lesions at ALL stages (macules, papules, vesicles and crusts) seen at the same time?', '["Typhoid", "Smallpox", "Measles", "Chickenpox"]'::jsonb, 3, '✔ Chickenpox: The rash comes in crops, so different stages appear together. In smallpox all lesions were at the same stage.

Why the other options are wrong:
✘ Smallpox: Lesions were all at the same stage.
✘ Measles: Maculopapular rash spreading from the face downwards.
✘ Typhoid: Rose spots on the trunk.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A person with chickenpox is infectious', '["Until the last scab has fallen off, which is often weeks", "Only while fever lasts", "From 1–2 days before the rash until all the lesions have crusted", "Only 3 days after the rash appears"]'::jsonb, 2, '✔ From 1–2 days before the rash until all the lesions have crusted: Keep the child away from school and from pregnant women and immunocompromised people until all lesions crust.

Why the other options are wrong:
✘ Only while fever lasts: Infectivity continues until the lesions crust.
✘ Only 3 days after the rash appears: Too short.
✘ Until the last scab has fallen off, which is often weeks: Infectivity ends when lesions crust, not when scabs fall.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Koplik''s spots (small white spots on the inner cheek) are seen in', '["Chickenpox", "Rubella", "Measles (rubeola)", "Typhoid fever"]'::jsonb, 2, '✔ Measles (rubeola): They appear before the rash. Measles is more severe in malnourished children; vitamin A reduces complications.

Why the other options are wrong:
✘ Rubella: German measles; no Koplik''s spots.
✘ Chickenpox: Vesicular rash.
✘ Typhoid fever: No Koplik''s spots.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Subacute sclerosing panencephalitis (SSPE), a rare fatal brain disease, is a late complication of', '["Measles", "Mumps", "Rubella", "Chickenpox"]'::jsonb, 0, '✔ Measles: It appears years after measles infection. Measles vaccination prevents it.

Why the other options are wrong:
✘ Mumps: Complications include orchitis and meningitis.
✘ Rubella: Complications include congenital rubella syndrome.
✘ Chickenpox: Complications include pneumonia and encephalitis.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which vaccine is contraindicated in pregnancy?', '["Inactivated influenza vaccine", "Tetanus toxoid (Td)", "Rubella (MMR) vaccine", "Hepatitis B vaccine"]'::jsonb, 2, '✔ Rubella (MMR) vaccine: It is a live vaccine. Pregnancy should be avoided for one month after vaccination. Tetanus-diphtheria vaccine is safe and recommended.

Why the other options are wrong:
✘ Tetanus toxoid (Td): Recommended in pregnancy.
✘ Inactivated influenza vaccine: Safe in pregnancy.
✘ Hepatitis B vaccine: Safe when indicated.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The vaccines given at birth in Nigeria''s routine immunisation schedule are', '["Measles and yellow fever", "BCG, OPV and yellow fever", "Pentavalent and PCV", "BCG, OPV0 and Hepatitis B birth dose (HBV0)"]'::jsonb, 3, '✔ BCG, OPV0 and Hepatitis B birth dose (HBV0): Hepatitis B birth dose is best given within 24 hours of birth.

Why the other options are wrong:
✘ BCG, OPV and yellow fever: Yellow fever is given at 9 months.
✘ Pentavalent and PCV: Given from 6 weeks.
✘ Measles and yellow fever: Given at 9 months.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The 5-dose tetanus toxoid (Td) course in a woman gives protection for', '["3 years", "10 years", "5 years", "Her whole reproductive life (about lifelong)"]'::jsonb, 3, '✔ Her whole reproductive life (about lifelong): 2 doses protect about 3 years, 3 doses 5 years, 4 doses 10 years and 5 doses lifelong. Her babies are also protected from neonatal tetanus.

Why the other options are wrong:
✘ 3 years: Protection after 2 doses.
✘ 5 years: Protection after 3 doses.
✘ 10 years: Protection after 4 doses.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The process of weakening a pathogen so that it can be used in a live vaccine is called', '["Pasteurisation", "Immunisation", "Inactivation", "Attenuation"]'::jsonb, 3, '✔ Attenuation: Live attenuated vaccines include BCG, OPV, measles and yellow fever.

Why the other options are wrong:
✘ Immunisation: The process of making a person immune.
✘ Inactivation: Killing the organism (e.g. IPV).
✘ Pasteurisation: Heating milk to kill organisms.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which of the following is NOT cold chain equipment?', '["Vaccine carrier", "Needle holder", "Cold box", "Refrigerator with temperature chart"]'::jsonb, 1, '✔ Needle holder: Cold chain equipment includes refrigerators, freezers, cold boxes, vaccine carriers, ice packs and thermometers.

Why the other options are wrong:
✘ Vaccine carrier: Cold chain equipment.
✘ Cold box: Cold chain equipment.
✘ Refrigerator with temperature chart: Cold chain equipment.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Expanded Programme on Immunization (EPI) was launched by WHO in', '["1974", "1988", "1996", "1978"]'::jsonb, 0, '✔ 1974: Nigeria later re-launched it as the National Programme on Immunization.

Why the other options are wrong:
✘ 1978: The Alma-Ata year.
✘ 1988: Polio eradication initiative year.
✘ 1996: Not the year.'),
('GNS 123–313 · Primary Health Care & Community Health', 'WHO officially named the disease "COVID-19" on', '["11 February 2020", "31 December 2019", "27 February 2020", "11 March 2020"]'::jsonb, 0, '✔ 11 February 2020: WHO declared it a pandemic on 11 March 2020. Nigeria recorded its first case on 27 February 2020.

Why the other options are wrong:
✘ 11 March 2020: The date it was declared a pandemic.
✘ 27 February 2020: Nigeria''s first case.
✘ 31 December 2019: When cases of unknown pneumonia were first reported from Wuhan.'),
('GNS 123–313 · Primary Health Care & Community Health', 'PHEIC stands for', '["Public Health Education and International Communication", "Public Health and Environmental Inspection Council", "Public Health Emergency of International Concern", "Primary Health Emergency in Communities"]'::jsonb, 2, '✔ Public Health Emergency of International Concern: WHO declares it under the International Health Regulations for events such as COVID-19, Ebola and mpox.

Why the other options are wrong:
✘ Public Health Education and International Communication: Incorrect.
✘ Primary Health Emergency in Communities: Incorrect.
✘ Public Health and Environmental Inspection Council: Incorrect.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The Roll Back Malaria partnership was launched in', '["1998", "2005", "1988", "1978"]'::jsonb, 0, '✔ 1998: It was set up by WHO, UNICEF, UNDP and the World Bank to halve malaria deaths.

Why the other options are wrong:
✘ 1978: Alma-Ata year.
✘ 1988: Not the year.
✘ 2005: Not the year.'),
('GNS 123–313 · Primary Health Care & Community Health', 'An older adult at a community centre has a dry mouth, stiff joints, lost 2.5 cm in height over a year, and has crackles in both lungs. Which finding needs urgent attention?', '["Bilateral crackles (rales) in the lungs", "Slight loss of height", "Stiff joints", "Dry mouth"]'::jsonb, 0, '✔ Bilateral crackles (rales) in the lungs: Crackles suggest pneumonia or heart failure and need prompt medical review. The other findings are common with ageing.

Why the other options are wrong:
✘ Dry mouth: Common with ageing and drugs.
✘ Stiff joints: Common with ageing.
✘ Slight loss of height: Common with ageing (vertebral changes).'),
('GNS 123–313 · Primary Health Care & Community Health', 'The leading cause of death in people aged 65 years and older is', '["Accidents", "Heart disease", "Pneumonia", "Diabetes mellitus"]'::jsonb, 1, '✔ Heart disease: Cardiovascular disease, then cancer and stroke, are the main causes of death in older adults.

Why the other options are wrong:
✘ Diabetes mellitus: Important but not the leading cause.
✘ Pneumonia: A major cause but not the leading one.
✘ Accidents: Not the leading cause.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Typhoid fever is caused by', '["Vibrio cholerae", "Entamoeba histolytica", "Salmonella Typhi", "Shigella dysenteriae"]'::jsonb, 2, '✔ Salmonella Typhi: It is spread by food or water contaminated with faeces or urine of patients or carriers. Humans are the only host.

Why the other options are wrong:
✘ Shigella dysenteriae: Causes bacillary dysentery.
✘ Vibrio cholerae: Causes cholera.
✘ Entamoeba histolytica: Causes amoebic dysentery.'),
('GNS 123–313 · Primary Health Care & Community Health', 'The most reliable test to confirm typhoid fever in the first week of illness is', '["Widal test alone", "Malaria parasite test", "Stool microscopy for ova", "Blood culture"]'::jsonb, 3, '✔ Blood culture: Salmonella Typhi is in the blood early. Stool and urine culture become positive later. The Widal test is unreliable (many false positives).

Why the other options are wrong:
✘ Widal test alone: Often falsely positive in endemic areas.
✘ Stool microscopy for ova: For worms.
✘ Malaria parasite test: For malaria.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Which is NOT a feature of typhoid fever?', '["\"Pea-soup\" stools", "A high white blood cell count with many neutrophils (polymorphonuclear leucocytosis)", "Typhoid psychosis (toxic confusion)", "Leucopenia"]'::jsonb, 1, '✔ A high white blood cell count with many neutrophils (polymorphonuclear leucocytosis): Typhoid usually causes leucopenia. Other features include step-ladder fever, relative bradycardia, rose spots, pea-soup diarrhoea or constipation, and toxic confusion.

Why the other options are wrong:
✘ Leucopenia: Typical of typhoid.
✘ "Pea-soup" stools: Can occur in typhoid.
✘ Typhoid psychosis (toxic confusion): Can occur in severe typhoid.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A patient with typhoid fever in the third week suddenly develops severe abdominal pain, a rigid abdomen, a rapid pulse and falling blood pressure. The likely complication is', '["Meningitis", "Pneumonia", "Intestinal perforation with peritonitis", "Hepatitis"]'::jsonb, 2, '✔ Intestinal perforation with peritonitis: It needs urgent surgery. Intestinal bleeding is another serious complication in the third week.

Why the other options are wrong:
✘ Pneumonia: Respiratory signs would be expected.
✘ Hepatitis: Causes jaundice.
✘ Meningitis: Causes neck stiffness and headache.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Bacillary dysentery (shigellosis) spreads easily because', '["A very small number of organisms (10–100) can cause infection", "It is airborne", "It only spreads through blood", "It needs a mosquito vector"]'::jsonb, 0, '✔ A very small number of organisms (10–100) can cause infection: It spreads by the "4 Fs": food, fingers, faeces and flies. Hand washing is the key preventive measure.

Why the other options are wrong:
✘ It is airborne: It is faeco-oral.
✘ It needs a mosquito vector: No vector is needed.
✘ It only spreads through blood: It is faeco-oral.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A child with bloody diarrhoea due to Shigella should NOT receive', '["Antimotility drugs such as loperamide", "Zinc supplements", "Oral rehydration solution", "Continued feeding"]'::jsonb, 0, '✔ Antimotility drugs such as loperamide: They keep the organisms in the gut and can make the illness worse. Give ORS, zinc and an appropriate antibiotic (e.g. ciprofloxacin or azithromycin).

Why the other options are wrong:
✘ Oral rehydration solution: Essential.
✘ Zinc supplements: Recommended for children with diarrhoea.
✘ Continued feeding: Recommended.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A pregnant woman is advised to avoid cleaning cat litter, wear gloves when gardening and avoid undercooked meat. These measures prevent', '["Toxoplasmosis", "Malaria", "Hookworm", "Listeriosis only"]'::jsonb, 0, '✔ Toxoplasmosis: Toxoplasma gondii can cross the placenta and cause miscarriage, hydrocephalus, brain calcification and eye damage in the baby.

Why the other options are wrong:
✘ Malaria: Prevented by nets and IPTp.
✘ Listeriosis only: Prevented by avoiding unpasteurised dairy and chilled ready-to-eat foods; litter has no role.
✘ Hookworm: Prevented by wearing shoes.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Ascaris (roundworm) larvae migrating through the lungs may cause', '["Bloody urine", "Cough, wheeze and breathlessness (Loeffler''s syndrome)", "Perianal itching", "Anaemia from blood sucking"]'::jsonb, 1, '✔ Cough, wheeze and breathlessness (Loeffler''s syndrome): Adult worms in the intestine can cause abdominal pain, malnutrition and intestinal obstruction in heavy infections.

Why the other options are wrong:
✘ Bloody urine: Typical of urinary schistosomiasis.
✘ Anaemia from blood sucking: Typical of hookworm.
✘ Perianal itching: Typical of pinworm.'),
('GNS 123–313 · Primary Health Care & Community Health', 'Foul-smelling, greasy, floating stools with bloating after drinking stream water suggest', '["Giardiasis", "Amoebic dysentery", "Typhoid", "Cholera"]'::jsonb, 0, '✔ Giardiasis: Giardia lamblia infects the small intestine and causes malabsorption. Treated with metronidazole or tinidazole; prevented by safe water.

Why the other options are wrong:
✘ Cholera: Rice-water stools.
✘ Amoebic dysentery: Blood and mucus in stool.
✘ Typhoid: Fever is the main feature.'),
('GNS 123–313 · Primary Health Care & Community Health', 'A woman has a frothy, greenish-yellow, foul-smelling vaginal discharge with itching. The likely cause and treatment are', '["Syphilis; vitamin C", "Candidiasis; nystatin pessaries", "Gonorrhoea; tetracycline eye ointment", "Trichomoniasis; metronidazole for her AND her sexual partner(s)"]'::jsonb, 3, '✔ Trichomoniasis; metronidazole for her AND her sexual partner(s): Treating partners prevents reinfection. Advise no alcohol during and 48 hours after metronidazole.

Why the other options are wrong:
✘ Candidiasis; nystatin pessaries: Candida causes a thick, white, curd-like discharge.
✘ Gonorrhoea; tetracycline eye ointment: Eye ointment is for newborn prophylaxis.
✘ Syphilis; vitamin C: Syphilis causes a painless ulcer.'),
('GNS 125–223 · Pharmacology', 'Which antibiotic is specifically effective against anaerobic bacteria and protozoa?', '["Gentamicin", "Amphotericin B", "Erythromycin", "Metronidazole"]'::jsonb, 3, '✔ Metronidazole: It is used for anaerobic infections (e.g. after bowel surgery), amoebiasis, giardiasis and trichomoniasis. Patients must avoid alcohol.

Why the other options are wrong:
✘ Gentamicin: Not active against anaerobes.
✘ Erythromycin: Mainly for Gram-positive and atypical organisms.
✘ Amphotericin B: An antifungal.'),
('GNS 125–223 · Pharmacology', 'A patient with G6PD deficiency may develop haemolysis (destruction of red cells) when given', '["Erythromycin", "Isoniazid", "Sulphonamides (e.g. co-trimoxazole)", "Cephalosporins"]'::jsonb, 2, '✔ Sulphonamides (e.g. co-trimoxazole): Other triggers include primaquine, dapsone, nitrofurantoin and fava beans.

Why the other options are wrong:
✘ Erythromycin: Not a typical trigger.
✘ Cephalosporins: Not a typical trigger.
✘ Isoniazid: Not a typical trigger.'),
('GNS 125–223 · Pharmacology', 'Which antibiotic group can cause neuromuscular blockade (muscle weakness and breathing difficulty), as well as kidney damage and deafness?', '["Penicillins", "Macrolides", "Aminoglycosides (e.g. gentamicin, streptomycin)", "Cephalosporins"]'::jsonb, 2, '✔ Aminoglycosides (e.g. gentamicin, streptomycin): Use with caution in myasthenia gravis and with muscle relaxants. Monitor kidney function and drug levels.

Why the other options are wrong:
✘ Macrolides: Mainly cause GI upset.
✘ Cephalosporins: Mainly cause allergy.
✘ Penicillins: Mainly cause allergy.'),
('GNS 125–223 · Pharmacology', 'Which drug is NOT a macrolide antibiotic?', '["Clarithromycin", "Gentamicin", "Azithromycin", "Erythromycin"]'::jsonb, 1, '✔ Gentamicin: Gentamicin is an aminoglycoside. Macrolides include erythromycin, azithromycin and clarithromycin.

Why the other options are wrong:
✘ Erythromycin: A macrolide.
✘ Azithromycin: A macrolide.
✘ Clarithromycin: A macrolide.'),
('GNS 125–223 · Pharmacology', 'Bone marrow depression (aplastic anaemia) and "grey baby syndrome" in newborns are associated with', '["Azithromycin", "Tetracycline", "Chloramphenicol", "Vancomycin"]'::jsonb, 2, '✔ Chloramphenicol: Newborns cannot break the drug down, so it accumulates, causing abdominal distension, grey colour and circulatory collapse.

Why the other options are wrong:
✘ Vancomycin: Causes "red man syndrome" when infused too fast.
✘ Tetracycline: Stains teeth and affects bones in children.
✘ Azithromycin: Mainly causes GI upset.'),
('GNS 125–223 · Pharmacology', 'Flushing and a red rash over the face, neck and upper body during a rapid intravenous infusion is "red man syndrome", caused by', '["Gentamicin", "Vancomycin", "Chloramphenicol", "Erythromycin"]'::jsonb, 1, '✔ Vancomycin: Prevent it by infusing slowly (over at least 60 minutes).

Why the other options are wrong:
✘ Chloramphenicol: Causes grey baby syndrome.
✘ Gentamicin: Causes ototoxicity and nephrotoxicity.
✘ Erythromycin: Causes GI upset.'),
('GNS 125–223 · Pharmacology', 'Nitrofurantoin is mainly used to treat', '["Skin infections", "Urinary tract infections", "Pneumonia", "Meningitis"]'::jsonb, 1, '✔ Urinary tract infections: It concentrates in urine. It colours urine brown and should be avoided at term in pregnancy and in G6PD deficiency.

Why the other options are wrong:
✘ Pneumonia: Not effective for lung infections.
✘ Meningitis: Not used.
✘ Skin infections: Not used.'),
('GNS 125–223 · Pharmacology', 'Ciprofloxacin belongs to which group of antibiotics?', '["Fluoroquinolones", "Macrolides", "Aminoglycosides", "Cephalosporins"]'::jsonb, 0, '✔ Fluoroquinolones: Others are levofloxacin and ofloxacin. They are generally avoided in children and pregnancy and can cause tendon damage.

Why the other options are wrong:
✘ Macrolides: Erythromycin, azithromycin.
✘ Cephalosporins: Ceftriaxone, cefuroxime.
✘ Aminoglycosides: Gentamicin, amikacin.'),
('GNS 125–223 · Pharmacology', 'Which is an oral first-generation cephalosporin?', '["Cephalexin", "Ceftazidime", "Ceftriaxone", "Cefuroxime"]'::jsonb, 0, '✔ Cephalexin: Ceftriaxone is a third-generation injectable; cefazolin is first-generation but injectable.

Why the other options are wrong:
✘ Ceftriaxone: Third generation, given by injection.
✘ Ceftazidime: Third generation, given by injection.
✘ Cefuroxime: Second generation.'),
('GNS 125–223 · Pharmacology', 'Tetracyclines should be avoided in pregnancy and in children under 8 years because they', '["Cause red man syndrome", "Stain developing teeth and affect bone growth", "Cause grey baby syndrome", "Are inactive against all bacteria"]'::jsonb, 1, '✔ Stain developing teeth and affect bone growth: They bind to calcium in teeth and bones. They should not be taken with milk or antacids.

Why the other options are wrong:
✘ Cause grey baby syndrome: That is chloramphenicol.
✘ Cause red man syndrome: That is vancomycin.
✘ Are inactive against all bacteria: They are broad-spectrum.'),
('GNS 124 · Microbiology & Infection Control', 'The bacterium that causes plague is', '["Vibrio cholerae", "Yersinia pestis", "Clostridium perfringens", "Staphylococcus aureus"]'::jsonb, 1, '✔ Yersinia pestis: It is spread by fleas from rats. Bubonic plague causes painful swollen lymph nodes (buboes).

Why the other options are wrong:
✘ Clostridium perfringens: Causes gas gangrene and food poisoning.
✘ Staphylococcus aureus: Causes boils, wound infections and abscesses.
✘ Vibrio cholerae: Causes cholera.'),
('GNS 124 · Microbiology & Infection Control', 'Mycobacterium tuberculosis (1882) and Vibrio cholerae (1883) were identified by', '["Louis Pasteur", "Antonie van Leeuwenhoek", "Joseph Lister", "Robert Koch"]'::jsonb, 3, '✔ Robert Koch: He also described Koch''s postulates for proving that a germ causes a disease.

Why the other options are wrong:
✘ Louis Pasteur: Developed pasteurisation and rabies vaccine.
✘ Antonie van Leeuwenhoek: First saw micro-organisms with a microscope.
✘ Joseph Lister: Introduced antiseptic surgery.'),
('GNS 110–220 · Anatomy & Physiology', 'The urinary bladder receives its arterial blood supply mainly from the', '["Superior and inferior vesical arteries", "Uterine arteries only", "Renal arteries", "Inguinal arteries"]'::jsonb, 0, '✔ Superior and inferior vesical arteries: These are branches of the internal iliac arteries. In women, branches of the uterine and vaginal arteries also contribute.

Why the other options are wrong:
✘ Uterine arteries only: They contribute only a small supply in women.
✘ Inguinal arteries: There are no "inguinal arteries".
✘ Renal arteries: They supply the kidneys.'),
('GNS 110–220 · Anatomy & Physiology', 'The lining of the urinary bladder is made of', '["Simple squamous epithelium", "Transitional epithelium (urothelium)", "Ciliated columnar epithelium", "Keratinised stratified squamous epithelium"]'::jsonb, 1, '✔ Transitional epithelium (urothelium): Its cells can stretch and flatten as the bladder fills, then return to shape when it empties.

Why the other options are wrong:
✘ Ciliated columnar epithelium: Lines the respiratory tract.
✘ Simple squamous epithelium: Lines alveoli and blood vessels.
✘ Keratinised stratified squamous epithelium: Forms the skin.'),
('GNS 110–220 · Anatomy & Physiology', 'The temporal lobe of the brain is mainly concerned with', '["Voluntary movement", "Vision", "Hearing (auditory perception) and memory", "Body sensation (touch, pain)"]'::jsonb, 2, '✔ Hearing (auditory perception) and memory: It contains the primary auditory cortex and, deep inside, the hippocampus for memory. Temporal lobe epilepsy can cause hallucinations of smell or taste.

Why the other options are wrong:
✘ Vision: The occipital lobe.
✘ Voluntary movement: The frontal lobe (motor cortex).
✘ Body sensation (touch, pain): The parietal lobe.'),
('GNS 110–220 · Anatomy & Physiology', 'The adult human skeleton has', '["306 bones", "186 bones", "106 bones", "206 bones"]'::jsonb, 3, '✔ 206 bones: A newborn has about 270–300 bones, some of which fuse during growth.

Why the other options are wrong:
✘ 106 bones: Too few.
✘ 306 bones: Too many.
✘ 186 bones: Too few.'),
('GNS 110–220 · Anatomy & Physiology', 'A non-vascular, flexible but firm supporting connective tissue, as found in the ear and nose, is', '["Ligament", "Bone", "Tendon", "Cartilage"]'::jsonb, 3, '✔ Cartilage: Because it has no blood vessels, cartilage heals slowly.

Why the other options are wrong:
✘ Ligament: Dense fibrous tissue joining bone to bone.
✘ Tendon: Dense fibrous tissue joining muscle to bone.
✘ Bone: Rigid and highly vascular.'),
('GNS 110–220 · Anatomy & Physiology', 'The main hormone secreted by the pineal gland is', '["Prolactin", "Histamine", "Melatonin", "Serotonin"]'::jsonb, 2, '✔ Melatonin: It helps regulate the sleep–wake (circadian) rhythm; secretion increases in darkness.

Why the other options are wrong:
✘ Serotonin: A neurotransmitter, mainly from the brain and gut.
✘ Prolactin: From the anterior pituitary.
✘ Histamine: From mast cells.'),
('GNS 110–220 · Anatomy & Physiology', 'The pituitary hormone that stimulates milk PRODUCTION by the breast is', '["Oestrogen", "Progesterone", "Prolactin", "Oxytocin"]'::jsonb, 2, '✔ Prolactin: It comes from the anterior pituitary. Oxytocin (posterior pituitary) causes milk EJECTION (the let-down reflex).

Why the other options are wrong:
✘ Oxytocin: Causes milk ejection and uterine contraction.
✘ Oestrogen: From the ovary; prepares breast tissue.
✘ Progesterone: From the ovary and placenta.'),
('GNS 110–220 · Anatomy & Physiology', 'The hormone that raises blood calcium by releasing calcium from bone, increasing reabsorption in the kidney and increasing absorption from the gut (through vitamin D) is', '["Parathyroid hormone", "Testosterone", "Aldosterone", "Calcitonin"]'::jsonb, 0, '✔ Parathyroid hormone: Calcitonin from the thyroid has the opposite effect (lowers blood calcium).

Why the other options are wrong:
✘ Calcitonin: Lowers blood calcium.
✘ Aldosterone: Regulates sodium and potassium.
✘ Testosterone: Male sex hormone.'),
('GNS 110–220 · Anatomy & Physiology', 'Which cells are NOT involved in bone healing after a fracture?', '["Fibroblasts", "Osteoclasts", "Fibroclasts", "Osteoblasts"]'::jsonb, 2, '✔ Fibroclasts: There are no "fibroclasts". Fibroblasts make collagen, osteoblasts build new bone and osteoclasts remove dead bone and remodel the callus.

Why the other options are wrong:
✘ Fibroblasts: Form the fibrous callus.
✘ Osteoblasts: Lay down new bone.
✘ Osteoclasts: Remodel bone.'),
('GNS 110–220 · Anatomy & Physiology', 'Which is NOT a function of plasma proteins?', '["Buffering of blood pH", "Transport of hormones and drugs", "Killing bacteria directly as antibiotics do", "Maintaining colloid osmotic (oncotic) pressure"]'::jsonb, 2, '✔ Killing bacteria directly as antibiotics do: Plasma proteins transport substances, buffer pH, maintain oncotic pressure, clot blood (fibrinogen) and give immunity (antibodies), but they are not antibiotics.

Why the other options are wrong:
✘ Transport of hormones and drugs: A function (e.g. albumin).
✘ Buffering of blood pH: A function.
✘ Maintaining colloid osmotic (oncotic) pressure: A function, mainly of albumin.'),
('GNS 110–220 · Anatomy & Physiology', 'The natural pacemaker of the heart, firing at 60–100 beats per minute, is the', '["Purkinje fibres", "Bundle of His", "Sinoatrial (SA) node", "Atrioventricular (AV) node"]'::jsonb, 2, '✔ Sinoatrial (SA) node: If it fails, the AV node can take over at 40–60/min and the Purkinje fibres at 20–40/min.

Why the other options are wrong:
✘ Atrioventricular (AV) node: A backup pacemaker at 40–60/min; delays the impulse so the atria can empty.
✘ Bundle of His: Conducts the impulse to the ventricles.
✘ Purkinje fibres: A slow backup at 20–40/min.'),
('GNS 110–220 · Anatomy & Physiology', 'Cardiac output is calculated as', '["Heart rate × blood pressure", "Stroke volume ÷ heart rate", "Systolic minus diastolic pressure", "Stroke volume × heart rate"]'::jsonb, 3, '✔ Stroke volume × heart rate: Normal adult cardiac output at rest is about 5 L/min (e.g. 70 ml × 72 beats ≈ 5 L).

Why the other options are wrong:
✘ Systolic minus diastolic pressure: That is pulse pressure.
✘ Heart rate × blood pressure: Not the formula.
✘ Stroke volume ÷ heart rate: Incorrect.'),
('GNS 110–220 · Anatomy & Physiology', 'Which valve lies between the left atrium and left ventricle?', '["Pulmonary valve", "Mitral (bicuspid) valve", "Tricuspid valve", "Aortic valve"]'::jsonb, 1, '✔ Mitral (bicuspid) valve: The tricuspid valve lies between the right atrium and right ventricle. The aortic and pulmonary valves are semilunar valves.

Why the other options are wrong:
✘ Tricuspid valve: Right side of the heart.
✘ Aortic valve: Between left ventricle and aorta.
✘ Pulmonary valve: Between right ventricle and pulmonary artery.'),
('GNS 110–220 · Anatomy & Physiology', 'How many lobes does the right lung have?', '["Two", "Four", "Three", "One"]'::jsonb, 2, '✔ Three: The right lung has upper, middle and lower lobes; the left has two (upper and lower) to make room for the heart.

Why the other options are wrong:
✘ Two: That is the left lung.
✘ Four: Incorrect.
✘ One: Incorrect.'),
('GNS 110–220 · Anatomy & Physiology', 'The volume of air breathed in or out during quiet, normal breathing is the', '["Residual volume", "Tidal volume (about 500 ml in an adult)", "Vital capacity", "Total lung capacity"]'::jsonb, 1, '✔ Tidal volume (about 500 ml in an adult): Vital capacity is the maximum air breathed out after a maximum breath in. Residual volume is the air left after a maximum breath out.

Why the other options are wrong:
✘ Vital capacity: The maximum exhaled after a maximum inspiration.
✘ Residual volume: Air left in the lungs after forced expiration.
✘ Total lung capacity: All the air the lungs hold after maximum inspiration.'),
('GNS 110–220 · Anatomy & Physiology', 'During inspiration', '["The diaphragm contracts and moves down, the chest cavity enlarges, and air flows in", "The chest cavity becomes smaller", "The diaphragm relaxes and moves up", "The pressure inside the lungs rises above atmospheric pressure"]'::jsonb, 0, '✔ The diaphragm contracts and moves down, the chest cavity enlarges, and air flows in: Expiration at rest is passive: the muscles relax and the elastic lungs recoil.

Why the other options are wrong:
✘ The diaphragm relaxes and moves up: That happens in expiration.
✘ The pressure inside the lungs rises above atmospheric pressure: That happens in expiration.
✘ The chest cavity becomes smaller: That happens in expiration.'),
('GNS 110–220 · Anatomy & Physiology', 'The pericardial sac normally contains about', '["2 litres of fluid", "15–50 ml of serous fluid", "No fluid at all", "500 ml of fluid"]'::jsonb, 1, '✔ 15–50 ml of serous fluid: The fluid reduces friction as the heart beats. A rapid build-up of fluid or blood (cardiac tamponade) stops the heart filling.

Why the other options are wrong:
✘ 500 ml of fluid: That would be a large effusion.
✘ No fluid at all: A small amount is normal.
✘ 2 litres of fluid: Far too much.'),
('GNS 110–220 · Anatomy & Physiology', 'The layer of the eye that contains the rods and cones is the', '["Choroid", "Sclera", "Cornea", "Retina"]'::jsonb, 3, '✔ Retina: Rods work in dim light; cones see colour and fine detail and are concentrated in the fovea centralis of the macula.

Why the other options are wrong:
✘ Choroid: The vascular middle layer that nourishes the retina.
✘ Sclera: The tough white outer coat.
✘ Cornea: The clear front window of the eye.'),
('GNS 110–220 · Anatomy & Physiology', 'The clear fluid that fills the space in front of the lens and nourishes the cornea and lens is', '["Tears", "Aqueous humour", "Vitreous humour", "Cerebrospinal fluid"]'::jsonb, 1, '✔ Aqueous humour: It is made by the ciliary body and drains through the canal of Schlemm. Poor drainage raises eye pressure (glaucoma). The vitreous humour is the jelly behind the lens.

Why the other options are wrong:
✘ Vitreous humour: Jelly-like substance behind the lens.
✘ Tears: Wash the outer surface of the eye.
✘ Cerebrospinal fluid: Surrounds the brain and spinal cord.'),
('GNS 110–220 · Anatomy & Physiology', 'The point where the optic nerve leaves the eye, which has no rods or cones, is the', '["Optic disc (blind spot)", "Macula lutea", "Ciliary body", "Fovea centralis"]'::jsonb, 0, '✔ Optic disc (blind spot): The macula lutea (yellow spot) with the fovea is the area of sharpest vision.

Why the other options are wrong:
✘ Macula lutea: Area of sharpest vision.
✘ Fovea centralis: Contains only cones; sharpest vision.
✘ Ciliary body: Makes aqueous humour and adjusts the lens.'),
('GNS 110–220 · Anatomy & Physiology', 'A condition in which light from distant objects is focused in front of the retina is', '["Myopia (short-sightedness)", "Hypermetropia", "Astigmatism", "Presbyopia"]'::jsonb, 0, '✔ Myopia (short-sightedness): It is corrected with concave (diverging) lenses. Hypermetropia focuses light behind the retina and is corrected with convex lenses.

Why the other options are wrong:
✘ Hypermetropia: Long-sightedness; focus behind the retina.
✘ Presbyopia: Age-related loss of near focusing.
✘ Astigmatism: Uneven curvature of the cornea.'),
('GNS 110–220 · Anatomy & Physiology', 'Damage to the 8th cranial nerve (vestibulocochlear) is most likely to cause', '["Loss of vision", "Difficulty swallowing", "Vertigo, loss of balance and hearing loss", "Facial paralysis"]'::jsonb, 2, '✔ Vertigo, loss of balance and hearing loss: It carries hearing (cochlear part) and balance (vestibular part). Aminoglycosides can damage it.

Why the other options are wrong:
✘ Facial paralysis: 7th nerve (facial).
✘ Loss of vision: 2nd nerve (optic).
✘ Difficulty swallowing: 9th and 10th nerves.'),
('GNS 110–220 · Anatomy & Physiology', 'In sickle cell disease, glutamic acid in the beta chain of haemoglobin is replaced by', '["Valine", "Lysine", "Glycine", "Leucine"]'::jsonb, 0, '✔ Valine: This single change makes haemoglobin S, which polymerises when deoxygenated and sickles the red cell.

Why the other options are wrong:
✘ Lysine: The substitution in haemoglobin C.
✘ Glycine: Incorrect.
✘ Leucine: Incorrect.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An abrasion is a wound caused by', '["Tearing of the skin with irregular edges", "A deep cut with a sharp knife", "Rubbing or scraping of the skin against a rough surface", "A sharp pointed object"]'::jsonb, 2, '✔ Rubbing or scraping of the skin against a rough surface: Clean it well to remove dirt and prevent infection and tattooing.

Why the other options are wrong:
✘ A deep cut with a sharp knife: An incised wound.
✘ A sharp pointed object: A puncture wound.
✘ Tearing of the skin with irregular edges: A laceration.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The specific treatment of cervical cancer depends mainly on the', '["Educational status of the woman", "Colour of the discharge", "Stage of the cancer", "Woman''s religion"]'::jsonb, 2, '✔ Stage of the cancer: Early stages may be treated by surgery; advanced stages by radiotherapy and chemotherapy. Regular screening (VIA, Pap smear, HPV test) finds disease early.

Why the other options are wrong:
✘ Educational status of the woman: Does not decide treatment.
✘ Woman''s religion: Does not decide treatment.
✘ Colour of the discharge: Does not decide treatment.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Removal of the whole prostate, the seminal vesicles, the ends of the vasa deferentia and surrounding tissue for cancer is called', '["Partial prostatectomy", "Radical prostatectomy", "Transurethral resection of the prostate (TURP)", "Prostatic massage"]'::jsonb, 1, '✔ Radical prostatectomy: Possible complications include urinary incontinence and erectile dysfunction.

Why the other options are wrong:
✘ Transurethral resection of the prostate (TURP): Removes inner prostate tissue through the urethra, mainly for benign enlargement.
✘ Partial prostatectomy: Not complete removal.
✘ Prostatic massage: Not an operation.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A degenerative, non-inflammatory "wear and tear" disease of joints is', '["Gout", "Rheumatoid arthritis", "Osteomyelitis", "Osteoarthritis"]'::jsonb, 3, '✔ Osteoarthritis: It mainly affects weight-bearing joints (knees, hips) in older and overweight people. Rheumatoid arthritis is inflammatory and autoimmune.

Why the other options are wrong:
✘ Osteomyelitis: Infection of bone.
✘ Rheumatoid arthritis: Inflammatory autoimmune disease.
✘ Gout: Inflammatory arthritis from uric acid crystals.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Adequate calcium and vitamin D intake with regular weight-bearing exercise helps prevent', '["Osteomyelitis", "Osteoporosis", "Osteoarthritis", "Gout"]'::jsonb, 1, '✔ Osteoporosis: Osteoporosis is loss of bone mass, especially after menopause, raising the risk of fractures of the hip, wrist and spine.

Why the other options are wrong:
✘ Osteomyelitis: A bone infection.
✘ Osteoarthritis: A joint degeneration, not prevented by calcium.
✘ Gout: Related to uric acid.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A harsh, high-pitched sound during inspiration that signals upper airway narrowing is called', '["Crackles", "Wheeze", "Stridor", "Cheyne-Stokes respiration"]'::jsonb, 2, '✔ Stridor: It occurs in croup, epiglottitis, foreign body and laryngeal oedema. It is an emergency sign.

Why the other options are wrong:
✘ Wheeze: A whistling sound, mainly on expiration, from narrowed small airways.
✘ Crackles: Fine bubbling sounds from fluid in the alveoli.
✘ Cheyne-Stokes respiration: Cycles of deep breathing and apnoea.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Raised pressure inside the eye that can damage the optic nerve is called', '["Glaucoma", "Entropion", "Uveitis", "Cataract"]'::jsonb, 0, '✔ Glaucoma: Acute angle-closure glaucoma is an emergency with a painful red eye, halos around lights and vomiting. Avoid atropine-like drugs.

Why the other options are wrong:
✘ Cataract: Clouding of the lens.
✘ Uveitis: Inflammation of the uveal tract.
✘ Entropion: Inward turning of the eyelid.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The commonest cause of cataract is', '["Ageing (senile cataract)", "Hypertension alone", "Myopia", "Conjunctivitis"]'::jsonb, 0, '✔ Ageing (senile cataract): Other causes are trauma, diabetes, long-term steroids, radiation, congenital infection (rubella) and other eye disease.

Why the other options are wrong:
✘ Myopia: Not a cause.
✘ Conjunctivitis: Not a usual cause.
✘ Hypertension alone: Not a main cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'After cataract surgery, the nurse teaches the patient to', '["Lift heavy objects to regain strength quickly", "Lie on the operated side", "Remove the eye shield and rub the eye if it itches", "Avoid bending, lifting, straining, rubbing the eye and lying on the operated side, and wear the eye shield at night"]'::jsonb, 3, '✔ Avoid bending, lifting, straining, rubbing the eye and lying on the operated side, and wear the eye shield at night: These prevent raised eye pressure and injury. Report pain, reduced vision or discharge at once.

Why the other options are wrong:
✘ Lift heavy objects to regain strength quickly: Raises eye pressure.
✘ Remove the eye shield and rub the eye if it itches: Risks injury and infection.
✘ Lie on the operated side: Puts pressure on the eye.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The diagnosis of hepatitis B infection is confirmed by', '["Serological blood tests such as HBsAg", "Stool culture", "Urine culture", "Blood culture for bacteria"]'::jsonb, 0, '✔ Serological blood tests such as HBsAg: HBsAg shows current infection; anti-HBs shows immunity; HBeAg shows high infectivity.

Why the other options are wrong:
✘ Stool culture: Not used for hepatitis B.
✘ Urine culture: Not used.
✘ Blood culture for bacteria: Hepatitis B is a virus.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A child presents with fever, running nose, red watery eyes, cough and white spots inside the mouth. The most likely diagnosis is', '["Tetanus", "Measles", "Poliomyelitis", "Diphtheria"]'::jsonb, 1, '✔ Measles: These are the prodromal features with Koplik''s spots; a rash then spreads from the face downwards. Give vitamin A and treat complications.

Why the other options are wrong:
✘ Diphtheria: A grey membrane on the tonsils and a bull neck.
✘ Poliomyelitis: Acute flaccid paralysis.
✘ Tetanus: Muscle spasms and lockjaw.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Haemophilia is usually treated by giving', '["Warfarin", "The missing clotting factor concentrate (factor VIII for haemophilia A, factor IX for haemophilia B)", "Aspirin for pain", "Intramuscular iron"]'::jsonb, 1, '✔ The missing clotting factor concentrate (factor VIII for haemophilia A, factor IX for haemophilia B): Avoid IM injections and aspirin. Cryoprecipitate or fresh frozen plasma is used only if concentrates are unavailable.

Why the other options are wrong:
✘ Aspirin for pain: Worsens bleeding.
✘ Intramuscular iron: IM injections cause bleeding.
✘ Warfarin: An anticoagulant; worsens bleeding.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The chest pain of angina pectoris results from', '["Reduced oxygen supply to the heart muscle with build-up of lactic acid during anaerobic metabolism", "Death of heart muscle tissue", "Raised pressure in the brain", "Inflammation of the pericardium"]'::jsonb, 0, '✔ Reduced oxygen supply to the heart muscle with build-up of lactic acid during anaerobic metabolism: Pain is relieved by rest and glyceryl trinitrate (GTN). In myocardial infarction the muscle dies and pain is not relieved by rest.

Why the other options are wrong:
✘ Death of heart muscle tissue: That is myocardial infarction.
✘ Inflammation of the pericardium: That is pericarditis.
✘ Raised pressure in the brain: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The oedema of nephrotic syndrome is caused by', '["High blood pressure alone", "High plasma albumin", "Blood clotting in veins", "Low plasma oncotic pressure due to loss of albumin in the urine"]'::jsonb, 3, '✔ Low plasma oncotic pressure due to loss of albumin in the urine: Features are heavy proteinuria, low serum albumin, generalised oedema and high cholesterol.

Why the other options are wrong:
✘ High plasma albumin: Albumin is low.
✘ High blood pressure alone: Not the main cause.
✘ Blood clotting in veins: Not the main cause, although clots are a complication.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Drugs that dilate arterioles by blocking the movement of calcium into muscle cells (e.g. nifedipine, amlodipine) are', '["Calcium channel blockers", "Diuretics", "Beta-blockers", "ACE inhibitors"]'::jsonb, 0, '✔ Calcium channel blockers: Side effects include headache, flushing and ankle swelling.

Why the other options are wrong:
✘ Beta-blockers: Block adrenaline receptors.
✘ ACE inhibitors: Block the conversion of angiotensin I to II.
✘ Diuretics: Increase urine output.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The classic signs of a fracture are', '["Itching and hair loss", "Fever and rash", "Tingling and loss of appetite", "Pain, swelling, deformity and loss of function"]'::jsonb, 3, '✔ Pain, swelling, deformity and loss of function: Others include abnormal movement and crepitus. Immobilise the limb and check circulation beyond the injury.

Why the other options are wrong:
✘ Tingling and loss of appetite: Not typical.
✘ Fever and rash: Not typical.
✘ Itching and hair loss: Not typical.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which is NOT a risk factor for atherosclerosis?', '["Hyperkalaemia", "Hypertension", "Hyperlipidaemia", "Diabetes mellitus"]'::jsonb, 0, '✔ Hyperkalaemia: Major risk factors are hypertension, high cholesterol, diabetes, smoking, obesity, inactivity, older age and family history.

Why the other options are wrong:
✘ Hypertension: A major risk factor.
✘ Hyperlipidaemia: A major risk factor.
✘ Diabetes mellitus: A major risk factor.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Abnormal accumulation of fluid in the peritoneal cavity is called', '["Pleural effusion", "Emphysema", "Hydrocele", "Ascites"]'::jsonb, 3, '✔ Ascites: Common causes include liver cirrhosis, heart failure, kidney disease and cancer.

Why the other options are wrong:
✘ Pleural effusion: Fluid in the pleural space.
✘ Emphysema: Destruction of alveolar walls.
✘ Hydrocele: Fluid around the testis.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The four defects of Tetralogy of Fallot are ventricular septal defect, overriding aorta, pulmonary stenosis and', '["Coarctation of the aorta", "Left ventricular hypertrophy", "Atrial septal defect", "Right ventricular hypertrophy"]'::jsonb, 3, '✔ Right ventricular hypertrophy: The child is cyanosed and may have "tet spells", relieved by squatting or the knee-chest position.

Why the other options are wrong:
✘ Left ventricular hypertrophy: Not part of the tetralogy.
✘ Atrial septal defect: Not part of the tetralogy.
✘ Coarctation of the aorta: Not part of the tetralogy.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In patent ductus arteriosus, the abnormal connection is between the', '["Right and left ventricles", "Superior vena cava and aorta", "Aorta and pulmonary artery", "Right and left atria"]'::jsonb, 2, '✔ Aorta and pulmonary artery: Normally the ductus closes soon after birth. Indomethacin or ibuprofen may close it in preterm babies.

Why the other options are wrong:
✘ Right and left atria: Atrial septal defect.
✘ Right and left ventricles: Ventricular septal defect.
✘ Superior vena cava and aorta: Not the ductus.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Ascending, symmetrical muscle weakness starting in the legs and spreading to the arms, trunk and breathing muscles, often after an infection, is', '["Myasthenia gravis", "Parkinson''s disease", "Bell''s palsy", "Guillain-Barré syndrome"]'::jsonb, 3, '✔ Guillain-Barré syndrome: Monitor vital capacity closely because respiratory failure can develop. Most patients recover.

Why the other options are wrong:
✘ Bell''s palsy: Facial nerve paralysis on one side.
✘ Parkinson''s disease: Tremor, rigidity and slow movement.
✘ Myasthenia gravis: Fatigable weakness, often of eye muscles first.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A nursing goal for a patient with myocardial infarction and the diagnosis "activity intolerance" should be', '["\"Will walk 15 metres in the ward without breathlessness by day 3\"", "\"Will never be breathless again\"", "\"Will adjust to life\"", "\"Will tolerate activity well\""]'::jsonb, 0, '✔ "Will walk 15 metres in the ward without breathlessness by day 3": A good goal is specific, measurable and time-bound. Vague goals like "tolerating activity well" cannot be evaluated.

Why the other options are wrong:
✘ "Will tolerate activity well": Not measurable.
✘ "Will adjust to life": Vague.
✘ "Will never be breathless again": Unrealistic.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which disease is NOT spread by a vector?', '["Tinea capitis (scalp ringworm)", "Malaria", "Yellow fever", "Trypanosomiasis (sleeping sickness)"]'::jsonb, 0, '✔ Tinea capitis (scalp ringworm): It is a fungal infection spread by contact with infected people, animals, combs or caps.

Why the other options are wrong:
✘ Malaria: Spread by Anopheles mosquitoes.
✘ Trypanosomiasis (sleeping sickness): Spread by tsetse flies.
✘ Yellow fever: Spread by Aedes mosquitoes.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Projectile vomiting in a 3–6-week-old baby is most typical of', '["Intussusception", "Oesophageal atresia", "Volvulus", "Hypertrophic pyloric stenosis"]'::jsonb, 3, '✔ Hypertrophic pyloric stenosis: The thickened pylorus blocks the stomach outlet; the vomit has no bile and an olive-shaped mass may be felt.

Why the other options are wrong:
✘ Volvulus: Causes bile-stained vomiting.
✘ Intussusception: Colicky pain and redcurrant jelly stool.
✘ Oesophageal atresia: Excess drooling and choking at first feed.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Allergic rhinitis very often occurs together with', '["Mastoiditis", "Peptic ulcer", "Pneumonia", "Asthma"]'::jsonb, 3, '✔ Asthma: Both are atopic (allergic) conditions with the same triggers; treating rhinitis improves asthma control.

Why the other options are wrong:
✘ Mastoiditis: An ear complication.
✘ Pneumonia: An infection.
✘ Peptic ulcer: Not related.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The most common cause of early spontaneous miscarriage is', '["Sexual intercourse", "Physical exercise", "Emotional stress alone", "Chromosomal abnormalities of the embryo"]'::jsonb, 3, '✔ Chromosomal abnormalities of the embryo: About half of first-trimester miscarriages are due to chromosomal errors. Others include infection, uterine abnormalities, cervical weakness and uncontrolled maternal disease.

Why the other options are wrong:
✘ Physical exercise: Normal exercise does not cause miscarriage.
✘ Emotional stress alone: Not proven as a main cause.
✘ Sexual intercourse: Not a cause in a normal pregnancy.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Allergy to common environmental allergens (pollen, dust mites), often running in families and causing hay fever, eczema and asthma, is called', '["Neurogenic reaction", "Atopy (atopic reaction)", "Delayed hypersensitivity", "Cytotoxic reaction"]'::jsonb, 1, '✔ Atopy (atopic reaction): It is IgE-mediated (type I hypersensitivity).

Why the other options are wrong:
✘ Cytotoxic reaction: Type II; antibodies destroy cells (e.g. transfusion reaction).
✘ Neurogenic reaction: Not an allergy type.
✘ Delayed hypersensitivity: Type IV (e.g. Mantoux, contact dermatitis).'),
('GNS 122–320 · Medical-Surgical Nursing', 'Malignant overproduction of abnormal white blood cell precursors by the bone marrow is', '["Leukaemia", "Leucocytosis", "Leucopenia", "Polycythaemia"]'::jsonb, 0, '✔ Leukaemia: It crowds out normal cells, causing anaemia, infection and bleeding.

Why the other options are wrong:
✘ Leucopenia: A low white cell count.
✘ Leucocytosis: A raised white cell count, often due to infection.
✘ Polycythaemia: Too many red cells.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The recommended solution for cleaning a pressure ulcer is', '["Hydrogen peroxide", "Normal saline", "Povidone-iodine routinely", "Methylated spirit"]'::jsonb, 1, '✔ Normal saline: It does not damage new tissue. Hydrogen peroxide and povidone-iodine can harm healing cells and are not used routinely.

Why the other options are wrong:
✘ Hydrogen peroxide: Damages granulation tissue.
✘ Povidone-iodine routinely: Can be toxic to healing cells.
✘ Methylated spirit: Very damaging to wound tissue.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The most appropriate IV fluid to treat extracellular fluid volume deficit (e.g. from vomiting or bleeding) is', '["3% saline", "5% dextrose in water", "0.45% saline", "Ringer''s lactate (or 0.9% saline)"]'::jsonb, 3, '✔ Ringer''s lactate (or 0.9% saline): These isotonic crystalloids stay in the extracellular space. 5% dextrose quickly moves into cells and does not expand the circulation well.

Why the other options are wrong:
✘ 5% dextrose in water: Becomes free water.
✘ 0.45% saline: Hypotonic; moves into cells.
✘ 3% saline: Hypertonic; used only for severe hyponatraemia.'),
('GNS 122–320 · Medical-Surgical Nursing', 'During a sickle cell pain crisis, the key nursing interventions are', '["Fluid restriction", "Cold compresses", "Strong pain relief (including opioids), generous fluids, warmth, rest and oxygen if hypoxic", "Frequent strenuous walking"]'::jsonb, 2, '✔ Strong pain relief (including opioids), generous fluids, warmth, rest and oxygen if hypoxic: Dehydration, cold and hypoxia worsen sickling.

Why the other options are wrong:
✘ Fluid restriction: Dehydration worsens sickling.
✘ Cold compresses: Cold causes vasoconstriction and more sickling.
✘ Frequent strenuous walking: Increases oxygen demand.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Drugs that may cause gum overgrowth (gingival hyperplasia) include', '["Paracetamol", "Amoxicillin", "Metformin", "Phenytoin"]'::jsonb, 3, '✔ Phenytoin: Good oral hygiene reduces this. Other side effects include drowsiness, unsteadiness, nystagmus and hairiness.

Why the other options are wrong:
✘ Paracetamol: Not a cause.
✘ Amoxicillin: Not a cause.
✘ Metformin: Not a cause.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A cephalexin dose of 500 mg is ordered; 250 mg tablets are available. The nurse gives', '["2 tablets", "½ tablet", "1½ tablets", "1 tablet"]'::jsonb, 0, '✔ 2 tablets: 500 mg ÷ 250 mg = 2 tablets.

Why the other options are wrong:
✘ ½ tablet: That gives 125 mg.
✘ 1 tablet: That gives 250 mg.
✘ 1½ tablets: That gives 375 mg.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An intradermal injection (e.g. Mantoux test or BCG) is given at an angle of', '["45 degrees", "60 degrees", "10–15 degrees", "90 degrees"]'::jsonb, 2, '✔ 10–15 degrees: The bevel faces up and a small bleb should form. Subcutaneous is 45° and intramuscular 90°.

Why the other options are wrong:
✘ 45 degrees: Subcutaneous.
✘ 90 degrees: Intramuscular.
✘ 60 degrees: Not a standard angle.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The gradual return of a high temperature to normal over several days is called', '["Rigor", "Pyrexia", "Crisis", "Lysis"]'::jsonb, 3, '✔ Lysis: A sudden fall within hours is a crisis, which may be followed by sweating and collapse.

Why the other options are wrong:
✘ Crisis: A sudden fall.
✘ Pyrexia: Raised temperature.
✘ Rigor: Shivering as temperature rises.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Which feature of the pulse describes how regular the beats are?', '["Rate", "Volume", "Tension", "Rhythm"]'::jsonb, 3, '✔ Rhythm: Rate is the number of beats per minute; volume (amplitude) is the strength of the beat.

Why the other options are wrong:
✘ Volume: Strength of the pulse.
✘ Tension: How hard the artery is to compress.
✘ Rate: Number of beats per minute.'),
('GNS 122–320 · Medical-Surgical Nursing', 'Temporary cessation of breathing is called', '["Hyperpnoea", "Apnoea", "Dyspnoea", "Orthopnoea"]'::jsonb, 1, '✔ Apnoea: Dyspnoea is difficult breathing; hyperpnoea is deep breathing.

Why the other options are wrong:
✘ Dyspnoea: Difficult breathing.
✘ Hyperpnoea: Deep breathing.
✘ Orthopnoea: Breathlessness when lying flat.'),
('GNS 122–320 · Medical-Surgical Nursing', 'An oxygen tent is particularly useful for', '["Middle-aged adults", "Young children who do not tolerate masks or cannulas", "Adults in cardiac arrest", "Patients with COPD needing exact oxygen doses"]'::jsonb, 1, '✔ Young children who do not tolerate masks or cannulas: Tents give humidified oxygen, but the concentration is hard to control and the child is harder to observe.

Why the other options are wrong:
✘ Middle-aged adults: Masks and cannulas are preferred.
✘ Adults in cardiac arrest: Bag-valve-mask ventilation is used.
✘ Patients with COPD needing exact oxygen doses: Venturi masks give exact oxygen.'),
('GNS 122–320 · Medical-Surgical Nursing', 'A substance that counteracts the effect of a poison is called', '["An antiemetic", "An antiseptic", "An antidote", "A placebo"]'::jsonb, 2, '✔ An antidote: Examples: naloxone for opioids, atropine for organophosphates, N-acetylcysteine for paracetamol.

Why the other options are wrong:
✘ An antiemetic: Stops vomiting.
✘ A placebo: An inactive substance.
✘ An antiseptic: Kills germs on the skin.'),
('GNS 122–320 · Medical-Surgical Nursing', 'In children with bronchopneumonia, a pause in the breathing cycle after INSPIRATION rather than after expiration is called', '["Inverse (inverted) respiration", "Cheyne-Stokes respiration", "Kussmaul respiration", "Biot''s respiration"]'::jsonb, 0, '✔ Inverse (inverted) respiration: Normally the pause follows expiration. Cheyne-Stokes respiration is cycles of gradually deeper breaths followed by apnoea.

Why the other options are wrong:
✘ Cheyne-Stokes respiration: Waxing and waning breathing with apnoea.
✘ Kussmaul respiration: Deep rapid breathing in metabolic acidosis.
✘ Biot''s respiration: Irregular breaths with sudden apnoea.'),
('GNS 122–320 · Medical-Surgical Nursing', 'The nursing history (health history) is mainly used in which phase of the nursing process?', '["Nursing diagnosis", "Implementation", "Assessment", "Evaluation"]'::jsonb, 2, '✔ Assessment: The nursing history collects subjective data from the patient and family, which guide nursing diagnosis.

Why the other options are wrong:
✘ Nursing diagnosis: Uses the data collected in assessment.
✘ Implementation: Carrying out care.
✘ Evaluation: Measuring if goals were met.'),
('GNS 112/227 · Nutrition & Dietetics', 'A nutritional deficiency in a child who lacks both protein and energy (calories), with severe wasting but no oedema, is', '["Scurvy", "Marasmus", "Kwashiorkor", "Rickets"]'::jsonb, 1, '✔ Marasmus: The child looks like "skin and bones". Kwashiorkor is mainly protein deficiency with oedema, skin and hair changes.

Why the other options are wrong:
✘ Kwashiorkor: Oedema is present.
✘ Rickets: Vitamin D deficiency.
✘ Scurvy: Vitamin C deficiency.'),
('GNS 112/227 · Nutrition & Dietetics', 'Positive nitrogen balance occurs when', '["Only fat is eaten", "No protein is eaten", "Protein breakdown exceeds synthesis", "Protein synthesis exceeds protein breakdown"]'::jsonb, 3, '✔ Protein synthesis exceeds protein breakdown: It occurs in growth, pregnancy and recovery. Negative balance (breakdown exceeds synthesis) occurs in starvation, burns and major illness.

Why the other options are wrong:
✘ Protein breakdown exceeds synthesis: Negative balance.
✘ No protein is eaten: Causes negative balance.
✘ Only fat is eaten: Not related.'),
('GNS 112/227 · Nutrition & Dietetics', 'Fluoride mainly promotes the development of', '["Eyelashes", "Strong tooth enamel", "Muscles", "Red blood cells"]'::jsonb, 1, '✔ Strong tooth enamel: It reduces dental caries. Too much causes dental fluorosis (mottled teeth).

Why the other options are wrong:
✘ Eyelashes: Not related.
✘ Muscles: Not related.
✘ Red blood cells: Iron is needed for red cells.'),
('GNS 112/227 · Nutrition & Dietetics', 'Riboflavin is another name for', '["Vitamin B6", "Vitamin B12", "Vitamin B2", "Vitamin B1"]'::jsonb, 2, '✔ Vitamin B2: Deficiency causes angular stomatitis, cheilosis and a sore magenta tongue.

Why the other options are wrong:
✘ Vitamin B1: Thiamine.
✘ Vitamin B6: Pyridoxine.
✘ Vitamin B12: Cobalamin.'),
('GNS 112/227 · Nutrition & Dietetics', 'Any substance that is digested, absorbed and used to promote body function is called a', '["Nutrient", "Diet", "Fibre", "Drug"]'::jsonb, 0, '✔ Nutrient: The six classes are carbohydrates, proteins, fats, vitamins, minerals and water.

Why the other options are wrong:
✘ Diet: The total food a person eats.
✘ Fibre: Not absorbed.
✘ Drug: Not a nutrient.'),
('GNS 112/227 · Nutrition & Dietetics', 'When examining the abdomen, the correct order is', '["Percussion, palpation, inspection, auscultation", "Inspection, auscultation, percussion, palpation", "Palpation, percussion, auscultation, inspection", "Auscultation, inspection, palpation, percussion"]'::jsonb, 1, '✔ Inspection, auscultation, percussion, palpation: Listening before touching avoids changing bowel sounds through palpation.

Why the other options are wrong:
✘ Palpation, percussion, auscultation, inspection: Touching first alters bowel sounds.
✘ Percussion, palpation, inspection, auscultation: Incorrect order.
✘ Auscultation, inspection, palpation, percussion: Inspection comes first.'),
('GNS 112/227 · Nutrition & Dietetics', 'Redness and soreness of the palate and gums under an upper denture, often due to Candida, is', '["Gingival hyperplasia", "Aphthous ulcer", "Leukoplakia", "Denture stomatitis"]'::jsonb, 3, '✔ Denture stomatitis: Advise removing dentures at night, cleaning them daily and good oral hygiene; antifungal treatment may be needed.

Why the other options are wrong:
✘ Aphthous ulcer: Small painful round ulcers.
✘ Leukoplakia: White patches that cannot be scraped off.
✘ Gingival hyperplasia: Overgrowth of the gums.'),
('GNS 112/227 · Nutrition & Dietetics', 'The commonest cause of bleeding gums (gingivitis) is', '["Eating fruit", "Using fluoride toothpaste", "Poor removal of dental plaque", "Brushing too gently"]'::jsonb, 2, '✔ Poor removal of dental plaque: Plaque bacteria inflame the gums. Correct brushing and flossing reverse early gingivitis. Vitamin C deficiency and anticoagulants are less common causes.

Why the other options are wrong:
✘ Brushing too gently: Not the cause.
✘ Eating fruit: Not the cause.
✘ Using fluoride toothpaste: Fluoride protects teeth.'),
('GNS 112/227 · Nutrition & Dietetics', 'Which mouth-care product is no longer recommended because it dries the mouth and damages tooth enamel?', '["Glycerine and lemon swabs", "Chlorhexidine mouthwash when prescribed", "Normal saline mouthwash", "A soft toothbrush with toothpaste"]'::jsonb, 0, '✔ Glycerine and lemon swabs: The acid damages enamel and glycerine dries the mucosa. Use a soft toothbrush, toothpaste and water or prescribed mouthwash.

Why the other options are wrong:
✘ A soft toothbrush with toothpaste: Recommended.
✘ Normal saline mouthwash: Acceptable.
✘ Chlorhexidine mouthwash when prescribed: Acceptable.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient needs to be weighed for a weight-based drug but is in severe pain when standing. The nurse should', '["Omit the drug without telling anyone", "Guess the weight", "Give pain relief and use bed scales or a hoist with built-in scales", "Force the patient to stand on scales"]'::jsonb, 2, '✔ Give pain relief and use bed scales or a hoist with built-in scales: Guessing weight can cause dosing errors.

Why the other options are wrong:
✘ Guess the weight: Unsafe.
✘ Omit the drug without telling anyone: Unsafe and undocumented.
✘ Force the patient to stand on scales: Causes pain and risks a fall.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient has difficulty chewing and swallowing in a nursing home. The nurse should refer him to the', '["Podiatrist", "Speech and language therapist", "Pharmacist", "Physiotherapist"]'::jsonb, 1, '✔ Speech and language therapist: They assess swallowing and advise on safe food textures and thickened fluids to prevent aspiration.

Why the other options are wrong:
✘ Physiotherapist: Deals with mobility.
✘ Pharmacist: Deals with medicines.
✘ Podiatrist: Deals with feet.'),
('GNS 112/227 · Nutrition & Dietetics', 'A body mass index (BMI) of 29 kg/m² is classified as', '["Overweight", "Underweight", "Obese", "Normal"]'::jsonb, 0, '✔ Overweight: Underweight is below 18.5, normal 18.5–24.9, overweight 25–29.9 and obese 30 or above.

Why the other options are wrong:
✘ Normal: 18.5–24.9.
✘ Obese: 30 and above.
✘ Underweight: Below 18.5.'),
('GNS 112/227 · Nutrition & Dietetics', 'Using the Malnutrition Universal Screening Tool (MUST), a total score of 2 or more means', '["No further action is needed", "Low risk; routine screening only", "The patient is overweight", "High risk of malnutrition; treat, refer to the dietitian and monitor"]'::jsonb, 3, '✔ High risk of malnutrition; treat, refer to the dietitian and monitor: A score of 0 is low risk and 1 is medium risk (observe and document intake).

Why the other options are wrong:
✘ Low risk; routine screening only: That is a score of 0.
✘ No further action is needed: High risk requires action.
✘ The patient is overweight: MUST assesses malnutrition risk.'),
('GNS 112/227 · Nutrition & Dietetics', 'Before giving a feed through a nasogastric tube, the safest bedside check of tube position is', '["Placing the tube end in water to look for bubbles", "Listening for air blown in with a syringe (the whoosh test)", "Checking that the patient can talk", "Testing aspirate with pH paper (pH 5.5 or below) and checking the external length mark"]'::jsonb, 3, '✔ Testing aspirate with pH paper (pH 5.5 or below) and checking the external length mark: If there is no aspirate or pH is above 5.5, do not feed; a chest X-ray may be needed. Never use the "whoosh" test with air.

Why the other options are wrong:
✘ Listening for air blown in with a syringe (the whoosh test): Unreliable and no longer recommended.
✘ Placing the tube end in water to look for bubbles: Unreliable and dangerous.
✘ Checking that the patient can talk: Does not confirm the position.'),
('GNS 112/227 · Nutrition & Dietetics', 'To reduce the risk of aspiration during enteral tube feeding, the patient should be positioned', '["With the head of the bed raised to at least 30–45° during the feed and for about 30–60 minutes afterwards", "Prone", "Head down (Trendelenburg)", "Flat on the back"]'::jsonb, 0, '✔ With the head of the bed raised to at least 30–45° during the feed and for about 30–60 minutes afterwards: This reduces reflux of feed into the airway.

Why the other options are wrong:
✘ Flat on the back: Increases aspiration risk.
✘ Head down (Trendelenburg): Greatly increases aspiration risk.
✘ Prone: Not appropriate.'),
('GNS 112/227 · Nutrition & Dietetics', 'When giving medicines through a nasogastric tube, the nurse should', '["Add all the drugs to the feed bag", "Crush modified-release tablets and mix them together", "Avoid flushing the tube", "Use liquid forms where possible, give each drug separately and flush with water before, between and after drugs"]'::jsonb, 3, '✔ Use liquid forms where possible, give each drug separately and flush with water before, between and after drugs: Never crush enteric-coated or modified-release tablets, and never add drugs to the feed bag.

Why the other options are wrong:
✘ Crush modified-release tablets and mix them together: Dangerous; releases the whole dose at once.
✘ Add all the drugs to the feed bag: Causes interactions and blockage.
✘ Avoid flushing the tube: Leads to blockage.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient started a hyperosmolar enteral feed yesterday and now has diarrhoea without fever. The most likely cause is', '["Typhoid fever", "Constipation", "Dehydration", "The feed itself (high osmolality or too fast a rate)"]'::jsonb, 3, '✔ The feed itself (high osmolality or too fast a rate): Review the rate and feed type with the dietitian. Also exclude infection (e.g. C. difficile) and drugs such as antibiotics.

Why the other options are wrong:
✘ Typhoid fever: Would usually cause fever.
✘ Dehydration: Diarrhoea causes dehydration, not the reverse.
✘ Constipation: Not related.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient after laparotomy with a nasogastric tube on suction complains of nausea. The nurse should FIRST', '["Ignore it, as nausea is normal", "Give food by mouth", "Check that the nasogastric tube is patent and draining", "Remove the tube immediately"]'::jsonb, 2, '✔ Check that the nasogastric tube is patent and draining: A blocked tube lets the stomach fill, causing nausea and vomiting.

Why the other options are wrong:
✘ Remove the tube immediately: Not the first action.
✘ Give food by mouth: The patient is nil by mouth.
✘ Ignore it, as nausea is normal: It needs assessment.'),
('GNS 112/227 · Nutrition & Dietetics', 'When the patient''s central venous catheter tubing is changed, the nurse asks the patient to hold their breath and bear down (Valsalva manoeuvre) in order to', '["Increase blood glucose", "Prevent air embolism", "Reduce pain", "Improve venous return"]'::jsonb, 1, '✔ Prevent air embolism: Bearing down raises pressure in the chest so air cannot be sucked into the vein.

Why the other options are wrong:
✘ Reduce pain: Not the purpose.
✘ Increase blood glucose: Not related.
✘ Improve venous return: Not the purpose.'),
('GNS 112/227 · Nutrition & Dietetics', 'After a liver biopsy, the patient is positioned', '["On the left side", "Prone with legs raised", "On the right side for several hours, with frequent checks of pulse and blood pressure", "Sitting up and walking at once"]'::jsonb, 2, '✔ On the right side for several hours, with frequent checks of pulse and blood pressure: Lying on the puncture site compresses the liver and reduces bleeding, the main serious complication.

Why the other options are wrong:
✘ On the left side: Does not compress the biopsy site.
✘ Sitting up and walking at once: Increases bleeding risk.
✘ Prone with legs raised: Not appropriate.'),
('GNS 112/227 · Nutrition & Dietetics', 'Bright red or maroon blood passed from the rectum is called', '["Haemoptysis", "Melaena", "Haematochezia", "Haematemesis"]'::jsonb, 2, '✔ Haematochezia: It usually comes from the lower GI tract. Melaena is black, tarry, offensive stool from upper GI bleeding.

Why the other options are wrong:
✘ Melaena: Black tarry stool.
✘ Haematemesis: Vomiting blood.
✘ Haemoptysis: Coughing up blood.'),
('GNS 112/227 · Nutrition & Dietetics', 'On examining a patient with peritonitis, the nurse expects to find', '["Pain relieved by moving around", "A rigid abdomen with guarding and rebound tenderness", "A soft, non-tender abdomen", "Increased bowel sounds with no pain"]'::jsonb, 1, '✔ A rigid abdomen with guarding and rebound tenderness: The patient lies still because movement worsens pain. Bowel sounds may be absent.

Why the other options are wrong:
✘ A soft, non-tender abdomen: Not peritonitis.
✘ Increased bowel sounds with no pain: Not peritonitis.
✘ Pain relieved by moving around: Movement worsens peritonitis pain.'),
('GNS 112/227 · Nutrition & Dietetics', 'Which statement by a patient with hepatitis A shows a need for more teaching?', '["\"I can share towels and cups with my children.\"", "\"I will wash my hands after using the toilet.\"", "\"I will avoid alcohol while my liver heals.\"", "\"I will not prepare food for others while infectious.\""]'::jsonb, 0, '✔ "I can share towels and cups with my children.": Hepatitis A spreads by the faeco-oral route, so personal items must not be shared and hand washing is essential.

Why the other options are wrong:
✘ "I will wash my hands after using the toilet.": Correct.
✘ "I will avoid alcohol while my liver heals.": Correct.
✘ "I will not prepare food for others while infectious.": Correct.'),
('GNS 112/227 · Nutrition & Dietetics', 'Epigastric pain that is WORSE after eating, with weight loss, suggests', '["Appendicitis", "Haemorrhoids", "Gastric ulcer", "Duodenal ulcer"]'::jsonb, 2, '✔ Gastric ulcer: In duodenal ulcer, pain is often relieved by food and wakes the patient at night.

Why the other options are wrong:
✘ Duodenal ulcer: Pain is often relieved by eating.
✘ Appendicitis: Pain moves to the right iliac fossa.
✘ Haemorrhoids: Cause rectal bleeding and itching.'),
('GNS 112/227 · Nutrition & Dietetics', 'The commonest cause of haemorrhoids (piles) is', '["Straining at stool due to constipation", "Regular exercise", "Drinking too much water", "Eating vegetables"]'::jsonb, 0, '✔ Straining at stool due to constipation: Others include pregnancy, obesity and prolonged sitting. A high-fibre diet and fluids help prevent them.

Why the other options are wrong:
✘ Eating vegetables: Fibre helps prevent piles.
✘ Drinking too much water: Fluids help prevent constipation.
✘ Regular exercise: Exercise helps prevent constipation.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient with difficulty swallowing (dysphagia) is most likely to have which investigation?', '["Upper GI endoscopy (gastroscopy)", "Colonoscopy", "Lumbar puncture", "Echocardiogram"]'::jsonb, 0, '✔ Upper GI endoscopy (gastroscopy): It allows direct view and biopsy of the oesophagus and stomach. A barium swallow may also be used.

Why the other options are wrong:
✘ Colonoscopy: Examines the large bowel.
✘ Lumbar puncture: Examines CSF.
✘ Echocardiogram: Examines the heart.'),
('GNS 112/227 · Nutrition & Dietetics', 'Which symptom is more typical of type 1 than type 2 diabetes at diagnosis?', '["Ketones in urine and rapid weight loss", "Obesity", "Acanthosis nigricans", "Slow onset over years"]'::jsonb, 0, '✔ Ketones in urine and rapid weight loss: Type 1 has almost no insulin, so fat breakdown produces ketones and DKA can develop. Type 2 often starts slowly and may be found on routine testing.

Why the other options are wrong:
✘ Slow onset over years: Typical of type 2.
✘ Obesity: More typical of type 2.
✘ Acanthosis nigricans: Linked to insulin resistance in type 2.'),
('GNS 112/227 · Nutrition & Dietetics', 'Which diabetes drug is LEAST likely to cause hypoglycaemia when used alone?', '["Metformin", "Gliclazide", "Glibenclamide", "Insulin"]'::jsonb, 0, '✔ Metformin: It does not increase insulin release. Insulin and sulphonylureas (e.g. glibenclamide) commonly cause hypoglycaemia.

Why the other options are wrong:
✘ Insulin: A common cause.
✘ Glibenclamide: A sulphonylurea; a common cause.
✘ Gliclazide: A sulphonylurea; can cause hypoglycaemia.'),
('GNS 112/227 · Nutrition & Dietetics', 'A patient taking metformin is to have a CT scan with iodinated contrast. The nurse knows that', '["No precaution is needed", "Metformin dose should be doubled", "Metformin is usually withheld around the time of the scan and for 48 hours after, until kidney function is confirmed normal", "Insulin must always be stopped"]'::jsonb, 2, '✔ Metformin is usually withheld around the time of the scan and for 48 hours after, until kidney function is confirmed normal: Contrast can impair kidney function, and metformin may then accumulate and cause lactic acidosis.

Why the other options are wrong:
✘ Metformin dose should be doubled: Dangerous.
✘ Insulin must always be stopped: Not the concern.
✘ No precaution is needed: A precaution is needed.'),
('Midwifery · Family Planning & Reproductive Health', 'Which service falls within the scope of family planning services?', '["Advice on infertility as well as spacing and limiting births", "Cataract surgery", "Immunisation of the elderly", "Treatment of fractures"]'::jsonb, 0, '✔ Advice on infertility as well as spacing and limiting births: Family planning also covers sex and parenthood education, premarital counselling, screening of the reproductive system, pregnancy tests and genetic counselling.

Why the other options are wrong:
✘ Treatment of fractures: Not a family planning service.
✘ Cataract surgery: Not a family planning service.
✘ Immunisation of the elderly: Not a family planning service.'),
('Midwifery · Family Planning & Reproductive Health', 'The Lippes loop, a double-S-shaped polyethylene device containing barium sulphate, is an example of a', '["First-generation (inert, non-medicated) IUD", "Contraceptive implant", "Hormone-releasing IUD", "Copper-bearing IUD"]'::jsonb, 0, '✔ First-generation (inert, non-medicated) IUD: The barium sulphate makes it visible on X-ray. Second-generation IUDs contain copper; third-generation IUDs release hormones.

Why the other options are wrong:
✘ Copper-bearing IUD: Second generation.
✘ Hormone-releasing IUD: Third generation.
✘ Contraceptive implant: Implants are placed under the skin of the arm.'),
('Midwifery · Family Planning & Reproductive Health', 'The copper T 380A IUD is effective for up to', '["6 months", "1 year", "10–12 years", "3 months"]'::jsonb, 2, '✔ 10–12 years: It works mainly by preventing fertilisation (copper is toxic to sperm and ova). It is also the most effective emergency contraceptive if inserted within 5 days.

Why the other options are wrong:
✘ 1 year: Too short.
✘ 3 months: That is DMPA injection.
✘ 6 months: Too short.'),
('Midwifery · Family Planning & Reproductive Health', 'The levonorgestrel intrauterine system (LNG-IUS, e.g. Mirena) releases about 20 micrograms of levonorgestrel a day and is effective for', '["1 month", "About 5 years (or longer, per the product)", "1 week", "12 years"]'::jsonb, 1, '✔ About 5 years (or longer, per the product): It thickens cervical mucus and thins the endometrium, so it also reduces heavy menstrual bleeding.

Why the other options are wrong:
✘ 1 month: Too short.
✘ 12 years: That is closer to the copper T.
✘ 1 week: Too short.'),
('Midwifery · Family Planning & Reproductive Health', 'Which is a possible disadvantage of the copper IUD?', '["Heavier, more painful periods, especially in the first months", "It cannot be removed", "It causes permanent sterility", "It must be taken daily"]'::jsonb, 0, '✔ Heavier, more painful periods, especially in the first months: Other risks are expulsion, uterine perforation at insertion and, rarely, infection soon after insertion. It does not protect against STIs.

Why the other options are wrong:
✘ It cannot be removed: It is easily removed, with quick return of fertility.
✘ It must be taken daily: It is a long-acting method.
✘ It causes permanent sterility: It is fully reversible.'),
('Midwifery · Family Planning & Reproductive Health', 'A good time to insert an IUD in a woman who is not breastfeeding and not postpartum is', '["During or soon after menstruation (within the first 12 days of the cycle), when pregnancy is unlikely", "Between 2 and 4 weeks after delivery", "Only after menopause", "Only during pregnancy"]'::jsonb, 0, '✔ During or soon after menstruation (within the first 12 days of the cycle), when pregnancy is unlikely: It can be inserted at any time if it is reasonably certain she is not pregnant. After delivery it can be inserted within 48 hours or after 4 weeks.

Why the other options are wrong:
✘ Only during pregnancy: IUDs must never be inserted in pregnancy.
✘ Between 2 and 4 weeks after delivery: The risk of perforation and expulsion is higher at that time.
✘ Only after menopause: Contraception is not needed after menopause.'),
('Midwifery · Family Planning & Reproductive Health', 'Combined oral contraceptive pills prevent pregnancy MAINLY by', '["Increasing ovulation", "Suppressing ovulation", "Blocking the fallopian tubes permanently", "Killing sperm in the vagina"]'::jsonb, 1, '✔ Suppressing ovulation: They also thicken cervical mucus and make the endometrium unfavourable for implantation.

Why the other options are wrong:
✘ Killing sperm in the vagina: That is a spermicide.
✘ Blocking the fallopian tubes permanently: That is tubal ligation.
✘ Increasing ovulation: They suppress ovulation.'),
('Midwifery · Family Planning & Reproductive Health', 'Which woman should NOT use combined oral contraceptive pills?', '["A 22-year-old non-smoker with normal blood pressure", "A 25-year-old woman with acne", "A 30-year-old woman with painful periods", "A 38-year-old woman who smokes 20 cigarettes a day"]'::jsonb, 3, '✔ A 38-year-old woman who smokes 20 cigarettes a day: Smoking at 35 years or older greatly raises the risk of heart attack and stroke. Other contraindications are previous blood clots, migraine with aura, breast cancer, active liver disease and BP of 160/100 mmHg or more.

Why the other options are wrong:
✘ A 22-year-old non-smoker with normal blood pressure: Suitable.
✘ A 30-year-old woman with painful periods: COCs often help painful periods.
✘ A 25-year-old woman with acne: COCs may improve acne.'),
('Midwifery · Family Planning & Reproductive Health', 'Progestogen-only pills (the "mini-pill") are especially suitable for', '["Breastfeeding mothers and women who cannot take oestrogen", "Women who often forget pills", "Women who want to stop all bleeding reliably", "Women who want to take pills only once a week"]'::jsonb, 0, '✔ Breastfeeding mothers and women who cannot take oestrogen: They mainly thicken cervical mucus. They must be taken at the same time every day without a break.

Why the other options are wrong:
✘ Women who want to take pills only once a week: POPs are taken daily.
✘ Women who often forget pills: They need strict timing.
✘ Women who want to stop all bleeding reliably: Irregular bleeding is a common side effect.'),
('Midwifery · Family Planning & Reproductive Health', 'The standard levonorgestrel emergency contraceptive pill dose is', '["It must be taken before sex only", "1.5 mg daily for a week", "0.03 mg once", "1.5 mg as a single dose, as soon as possible and preferably within 72 hours of unprotected sex"]'::jsonb, 3, '✔ 1.5 mg as a single dose, as soon as possible and preferably within 72 hours of unprotected sex: The sooner it is taken the better; it works mainly by delaying ovulation. A copper IUD within 5 days is more effective.

Why the other options are wrong:
✘ 1.5 mg daily for a week: Not the regimen.
✘ 0.03 mg once: Far too low.
✘ It must be taken before sex only: It is taken after sex.'),
('Midwifery · Family Planning & Reproductive Health', 'Gossypol, an experimental male contraceptive pill, was derived from', '["Groundnut oil", "Coconut oil", "Cotton seed oil", "Palm oil"]'::jsonb, 2, '✔ Cotton seed oil: It reduces sperm production but proved toxic and can cause permanent infertility and low potassium, so it is not used.

Why the other options are wrong:
✘ Palm oil: Incorrect.
✘ Groundnut oil: Incorrect.
✘ Coconut oil: Incorrect.'),
('Midwifery · Family Planning & Reproductive Health', 'Which contraceptive method protects against sexually transmitted infections, including HIV?', '["Copper IUD", "Male or female condoms", "Combined pill", "Implant"]'::jsonb, 1, '✔ Male or female condoms: Hormonal methods and IUDs do not protect against STIs. "Dual protection" means using a condom with another method.

Why the other options are wrong:
✘ Copper IUD: No STI protection.
✘ Combined pill: No STI protection.
✘ Implant: No STI protection.'),
('GST 310 · Management, Ethics & Professional Practice', 'Entrepreneurship is best defined as', '["Saving money in a bank", "Avoiding all risk in business", "Creating something new of value by devoting time and effort, taking financial, psychological and social risks, and receiving the rewards of money and personal satisfaction", "Working for a salary in a government office"]'::jsonb, 2, '✔ Creating something new of value by devoting time and effort, taking financial, psychological and social risks, and receiving the rewards of money and personal satisfaction: This is Hisrich and Peters'' definition. It stresses innovation, risk-taking and reward.

Why the other options are wrong:
✘ Working for a salary in a government office: That is employment.
✘ Saving money in a bank: Saving is not entrepreneurship.
✘ Avoiding all risk in business: Entrepreneurs accept calculated risks.'),
('GST 310 · Management, Ethics & Professional Practice', 'The economist who linked entrepreneurship with innovation and described "creative destruction" was', '["Joseph Schumpeter", "Karl Marx", "Richard Cantillon", "Adam Smith"]'::jsonb, 0, '✔ Joseph Schumpeter: He saw the entrepreneur as an innovator who replaces old products and methods with new ones, driving economic development.

Why the other options are wrong:
✘ Adam Smith: Wrote "The Wealth of Nations" (1776) and stressed capital, division of labour and the "invisible hand".
✘ Richard Cantillon: Early economist who first used the term "entrepreneur" in economics.
✘ Karl Marx: Wrote on capital and class struggle.'),
('GST 310 · Management, Ethics & Professional Practice', 'The early economist whose essay first described the entrepreneur as a risk-bearer in economics was', '["Peter Drucker", "Richard Cantillon", "Adam Smith", "Joseph Schumpeter"]'::jsonb, 1, '✔ Richard Cantillon: His "Essay on the Nature of Trade in General" (written about 1730, published 1755) described the entrepreneur as one who buys at a known price and sells at an uncertain price.

Why the other options are wrong:
✘ Joseph Schumpeter: Linked entrepreneurship with innovation in the 20th century.
✘ Adam Smith: Classical economist; gave little role to the entrepreneur.
✘ Peter Drucker: Management writer of the 20th century.'),
('GST 310 · Management, Ethics & Professional Practice', 'Entrepreneurial behaviour by an employee within an existing organisation is called', '["Intrapreneurship", "Franchising", "Social entrepreneurship", "Small business entrepreneurship"]'::jsonb, 0, '✔ Intrapreneurship: Intrapreneurs develop new ideas, services or products inside their organisation; Pinchot called them "dreamers who do". A nurse who starts a new clinic service in a hospital is an example.

Why the other options are wrong:
✘ Social entrepreneurship: Business aimed mainly at solving social problems.
✘ Small business entrepreneurship: An independent small business.
✘ Franchising: Operating a business under another firm''s brand.'),
('GST 310 · Management, Ethics & Professional Practice', 'A nurse starts a business that sells low-cost auto-disable syringes to rural clinics, aiming mainly to improve safety rather than make large profits. This is an example of', '["Social entrepreneurship", "Intrapreneurship", "Large company entrepreneurship", "Scalable start-up entrepreneurship"]'::jsonb, 0, '✔ Social entrepreneurship: Social entrepreneurs use business methods to solve social, health or environmental problems.

Why the other options are wrong:
✘ Scalable start-up entrepreneurship: Aims at rapid growth with venture capital.
✘ Large company entrepreneurship: Innovation within big corporations.
✘ Intrapreneurship: Innovation by an employee within an organisation.'),
('GST 310 · Management, Ethics & Professional Practice', 'Which is a typical characteristic of a successful entrepreneur?', '["Waiting for others to make every decision", "Avoiding contact with customers", "Willingness to take calculated risks and accept failure as a lesson", "Fear of all new ideas"]'::jsonb, 2, '✔ Willingness to take calculated risks and accept failure as a lesson: Other traits are vision, creativity, initiative, self-motivation, a high need for achievement, hard work, time management and good human relations.

Why the other options are wrong:
✘ Fear of all new ideas: Entrepreneurs are innovative.
✘ Waiting for others to make every decision: Entrepreneurs show initiative.
✘ Avoiding contact with customers: Good human relations are essential.'),
('GST 310 · Management, Ethics & Professional Practice', 'The psychologist who described the "need for achievement" (n-Ach) as a key motive of entrepreneurs was', '["Abraham Maslow", "David McClelland", "Frederick Herzberg", "Sigmund Freud"]'::jsonb, 1, '✔ David McClelland: People with high n-Ach prefer moderately challenging goals, personal responsibility and feedback on performance.

Why the other options are wrong:
✘ Abraham Maslow: Hierarchy of needs.
✘ Sigmund Freud: Psychoanalysis.
✘ Frederick Herzberg: Two-factor (motivation-hygiene) theory.'),
('GST 310 · Management, Ethics & Professional Practice', 'Hairdressers, grocery shops, tailoring and small private clinics funded by personal savings or family are examples of', '["Large company entrepreneurship", "Small business entrepreneurship", "Scalable start-up entrepreneurship", "Intrapreneurship"]'::jsonb, 1, '✔ Small business entrepreneurship: These businesses mainly support the owner''s family and local employment; they rarely attract venture capital.

Why the other options are wrong:
✘ Scalable start-up entrepreneurship: Seeks rapid, large growth with venture capital.
✘ Large company entrepreneurship: Innovation in big corporations.
✘ Intrapreneurship: Innovation by employees.'),
('GST 310 · Management, Ethics & Professional Practice', 'Entrepreneurs contribute to economic development MAINLY by', '["Reducing the production of goods", "Increasing unemployment", "Creating jobs, mobilising savings into investment (capital formation) and introducing new products and services", "Discouraging innovation"]'::jsonb, 2, '✔ Creating jobs, mobilising savings into investment (capital formation) and introducing new products and services: They also promote balanced regional development and raise living standards.

Why the other options are wrong:
✘ Increasing unemployment: They reduce unemployment.
✘ Discouraging innovation: They drive innovation.
✘ Reducing the production of goods: They increase production.'),
('GST 310 · Management, Ethics & Professional Practice', 'An entrepreneur sets the goal "Open a home-nursing service with 20 regular clients within 12 months". This goal is good because it is', '["Without a time limit", "SMART (specific, measurable, achievable, realistic and time-bound)", "Vague", "Impossible to measure"]'::jsonb, 1, '✔ SMART (specific, measurable, achievable, realistic and time-bound): Clear goals guide planning, motivation and evaluation of progress.

Why the other options are wrong:
✘ Vague: It is specific.
✘ Without a time limit: It has a 12-month time frame.
✘ Impossible to measure: 20 clients can be counted.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Past Papers & Community Notes (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

select count(*) as gen_community_notes_questions
  from public.questions
 where programme = 'gen' and source = 'General Nursing Past Papers & Community Notes (Dec 2026)';

commit;
