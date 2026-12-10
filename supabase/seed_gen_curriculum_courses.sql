-- General Nursing & Midwifery: starter practice question bank (Basic Nursing curriculum GNS codes + Midwifery section)
-- (67 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in the
-- General Nursing & Midwifery bank (same wording) is skipped. Only the General Nursing & Midwifery app sees these.
--   GNS 315 · Emergency & Disaster Nursing: 10
--   GST 110–321 · General Studies: 50
--   GST 310 · Management, Ethics & Professional Practice: 7
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GNS 315 · Emergency & Disaster Nursing', 'The main difference between an emergency and a disaster is that a disaster', '["Overwhelms the affected community''s ability to cope with its own resources, so outside help is needed", "Always involves fire", "Is always man-made", "Affects only one person"]'::jsonb, 0, '✔ Overwhelms the affected community''s ability to cope with its own resources, so outside help is needed: An emergency can usually be handled by local services.

Why the other options are wrong:
✘ Always involves fire: Disasters include floods, epidemics, crashes and conflict.
✘ Affects only one person: Disasters affect many people.
✘ Is always man-made: Many disasters are natural.'),
('GNS 315 · Emergency & Disaster Nursing', 'The correct order of the disaster management cycle is', '["Mitigation, preparedness, response, recovery", "Response, mitigation, recovery, preparedness", "Recovery, response, preparedness, mitigation", "Preparedness, recovery, mitigation, response"]'::jsonb, 0, '✔ Mitigation, preparedness, response, recovery: Recovery then feeds back into mitigation for the next event.

Why the other options are wrong:
✘ Response, mitigation, recovery, preparedness: Wrong order.
✘ Recovery, response, preparedness, mitigation: Wrong order.
✘ Preparedness, recovery, mitigation, response: Wrong order.'),
('GNS 315 · Emergency & Disaster Nursing', 'Training staff, holding drills and stockpiling supplies before a disaster belong to the', '["Response phase", "Preparedness phase", "Impact phase", "Recovery phase"]'::jsonb, 1, '✔ Preparedness phase: Mitigation reduces the risk itself (e.g. drainage to prevent floods).

Why the other options are wrong:
✘ Response phase: Response is action during the disaster.
✘ Recovery phase: Recovery is rebuilding after.
✘ Impact phase: The time the disaster strikes.'),
('GNS 315 · Emergency & Disaster Nursing', 'The aim of triage in a mass-casualty incident is to', '["Treat only children", "Do the greatest good for the greatest number of casualties with the resources available", "Treat the most severely injured first, whatever the chance of survival", "Treat patients in order of arrival"]'::jsonb, 1, '✔ Do the greatest good for the greatest number of casualties with the resources available: Casualties are sorted by urgency and likelihood of benefit, not by order of arrival.

Why the other options are wrong:
✘ Treat patients in order of arrival: Not effective in mass casualties.
✘ Treat the most severely injured first, whatever the chance of survival: Expectant casualties may receive comfort care only.
✘ Treat only children: All ages are triaged.'),
('GNS 315 · Emergency & Disaster Nursing', 'Using START triage, a casualty who is walking around after a bus crash is tagged', '["Black (dead/expectant)", "Yellow (delayed)", "Green (minor)", "Red (immediate)"]'::jsonb, 2, '✔ Green (minor): The walking wounded can wait; they are reassessed later.

Why the other options are wrong:
✘ Red (immediate): For life-threatening but treatable injuries.
✘ Yellow (delayed): For serious but stable injuries who cannot walk.
✘ Black (dead/expectant): For those not breathing after the airway is opened.'),
('GNS 315 · Emergency & Disaster Nursing', 'A casualty is breathing at 36 breaths per minute after an explosion. Using START, the tag is', '["Yellow (delayed)", "Red (immediate)", "Black (expectant)", "Green (minor)"]'::jsonb, 1, '✔ Red (immediate): A respiratory rate over 30 per minute is a red sign.

Why the other options are wrong:
✘ Green (minor): Not walking wounded with normal breathing.
✘ Yellow (delayed): Breathing over 30 is immediate.
✘ Black (expectant): The casualty is breathing.'),
('GNS 315 · Emergency & Disaster Nursing', 'A casualty is not breathing. The nurse opens the airway and the casualty still does not breathe. Using START, the tag is', '["Red (immediate)", "Black (dead or expectant)", "Yellow (delayed)", "Green (minor)"]'::jsonb, 1, '✔ Black (dead or expectant): If breathing starts after opening the airway, the tag is red.

Why the other options are wrong:
✘ Red (immediate): Red if breathing returns after opening the airway.
✘ Yellow (delayed): Not appropriate.
✘ Green (minor): Not appropriate.'),
('GNS 315 · Emergency & Disaster Nursing', 'The federal agency that coordinates disaster response in Nigeria is', '["NEMA (National Emergency Management Agency)", "NAFDAC", "NHIA", "NPC"]'::jsonb, 0, '✔ NEMA (National Emergency Management Agency): States have SEMA; NCDC leads disease outbreak response.

Why the other options are wrong:
✘ NAFDAC: Regulates food and drugs.
✘ NPC: Conducts the census.
✘ NHIA: Health insurance.'),
('GNS 315 · Emergency & Disaster Nursing', 'The three actions of psychological first aid are', '["Look, listen and link", "Restrain, sedate and isolate", "Diagnose, prescribe and discharge", "Ignore, wait and review"]'::jsonb, 0, '✔ Look, listen and link: Look for safety and needs, listen calmly without forcing talk, and link people to support and services.

Why the other options are wrong:
✘ Diagnose, prescribe and discharge: Not psychological first aid.
✘ Restrain, sedate and isolate: Harmful as a routine.
✘ Ignore, wait and review: Not helpful.'),
('GNS 315 · Emergency & Disaster Nursing', 'After a flood, the most important nursing action to prevent outbreaks in a camp for displaced people is', '["Banning all visitors to the camp", "Giving antibiotics to everyone", "Ensuring safe water, sanitation, hygiene and immunisation (e.g. measles) with disease surveillance", "Closing the clinic"]'::jsonb, 2, '✔ Ensuring safe water, sanitation, hygiene and immunisation (e.g. measles) with disease surveillance: Cholera, diarrhoea, measles and malaria are common after floods.

Why the other options are wrong:
✘ Giving antibiotics to everyone: Not appropriate.
✘ Closing the clinic: Services are needed more.
✘ Banning all visitors to the camp: Not the main measure.'),
('GST 110–321 · General Studies', 'The correct order of the communication process is', '["Message, sender, channel, encoding", "Sender, encoding, message through a channel, receiver decoding, feedback", "Feedback, channel, sender, receiver", "Receiver, feedback, sender, message"]'::jsonb, 1, '✔ Sender, encoding, message through a channel, receiver decoding, feedback: Feedback shows whether the message was understood.

Why the other options are wrong:
✘ Receiver, feedback, sender, message: Wrong order.
✘ Message, sender, channel, encoding: Wrong order.
✘ Feedback, channel, sender, receiver: Wrong order.'),
('GST 110–321 · General Studies', 'Which is an example of non-verbal communication?', '["A telephone conversation", "A written care plan", "A text message", "Facial expression, posture and touch"]'::jsonb, 3, '✔ Facial expression, posture and touch: Non-verbal cues often express feelings more strongly than words.

Why the other options are wrong:
✘ A written care plan: Written words are verbal communication.
✘ A telephone conversation: Spoken words are verbal.
✘ A text message: Written words are verbal.'),
('GST 110–321 · General Studies', 'A patient says, "I am scared about the operation." The most therapeutic response is', '["\"Don''t worry, everything will be fine.\"", "\"Let us talk about your lunch instead.\"", "\"You are feeling scared. Tell me more about what worries you.\"", "\"Why are you scared? It is a simple operation.\""]'::jsonb, 2, '✔ "You are feeling scared. Tell me more about what worries you.": This reflects the feeling and invites the patient to talk (open-ended).

Why the other options are wrong:
✘ "Don''t worry, everything will be fine.": False reassurance blocks discussion.
✘ "Why are you scared? It is a simple operation.": "Why" questions and dismissing feelings are non-therapeutic.
✘ "Let us talk about your lunch instead.": Changing the subject is non-therapeutic.'),
('GST 110–321 · General Studies', 'Empathy differs from sympathy because empathy', '["Is the same as sympathy", "Means agreeing with everything the person says", "Means understanding the person''s feelings from their point of view while remaining objective", "Means feeling sorry for the person"]'::jsonb, 2, '✔ Means understanding the person''s feelings from their point of view while remaining objective: Sympathy is feeling pity, which can make the helper lose objectivity.

Why the other options are wrong:
✘ Means feeling sorry for the person: That is sympathy.
✘ Means agreeing with everything the person says: Not empathy.
✘ Is the same as sympathy: They differ.'),
('GST 110–321 · General Studies', 'The three phases of the nurse–patient relationship described by Peplau are', '["Orientation, working and termination", "Alarm, resistance and exhaustion", "Forming, storming and norming", "Assessment, diagnosis and evaluation"]'::jsonb, 0, '✔ Orientation, working and termination: Trust and goals are set in orientation; problems are worked on in the working phase; the relationship ends with review in termination.

Why the other options are wrong:
✘ Assessment, diagnosis and evaluation: Part of the nursing process.
✘ Forming, storming and norming: Tuckman''s team stages.
✘ Alarm, resistance and exhaustion: Selye''s stress stages.'),
('GST 110–321 · General Studies', 'Carl Rogers'' core conditions for effective counselling are', '["Punishment, reward and reinforcement", "Empathy, genuineness and unconditional positive regard", "Speed, firmness and control", "Advice, instruction and correction"]'::jsonb, 1, '✔ Empathy, genuineness and unconditional positive regard: These create a trusting relationship in which the client can explore problems.

Why the other options are wrong:
✘ Advice, instruction and correction: The counsellor does not decide for the client.
✘ Punishment, reward and reinforcement: Behavioural concepts.
✘ Speed, firmness and control: Not core conditions.'),
('GST 110–321 · General Studies', 'In counselling, the counsellor''s main role is to', '["Help the client understand the problem, explore options and make his or her own decision", "Make decisions for the client", "Keep talking so the client does not have to", "Tell the client what is morally right"]'::jsonb, 0, '✔ Help the client understand the problem, explore options and make his or her own decision: The client remains responsible for the decision.

Why the other options are wrong:
✘ Make decisions for the client: Removes the client''s autonomy.
✘ Tell the client what is morally right: Counselling is non-judgemental.
✘ Keep talking so the client does not have to: The client should do most of the talking.'),
('GST 110–321 · General Studies', 'Blood group (A, B, AB, O) is an example of which type of data?', '["Discrete quantitative", "Nominal (qualitative categories with no order)", "Continuous quantitative", "Ordinal"]'::jsonb, 1, '✔ Nominal (qualitative categories with no order): Ordinal data have an order (e.g. mild, moderate, severe).

Why the other options are wrong:
✘ Ordinal: Blood groups have no order.
✘ Continuous quantitative: Not measured on a scale.
✘ Discrete quantitative: Not a count.'),
('GST 110–321 · General Studies', 'For the values 3, 5, 5, 7 and 10, the mean is', '["7", "6", "5", "30"]'::jsonb, 1, '✔ 6: 3 + 5 + 5 + 7 + 10 = 30; 30 ÷ 5 = 6. The median is 5 and the mode is 5.

Why the other options are wrong:
✘ 5: That is the median and mode.
✘ 7: That is the range.
✘ 30: That is the sum.'),
('GST 110–321 · General Studies', 'Which measure of central tendency is best for skewed data such as income or length of hospital stay?', '["Median", "Mode", "Range", "Mean"]'::jsonb, 0, '✔ Median: It is not pulled by extreme values, unlike the mean.

Why the other options are wrong:
✘ Mean: Affected by extreme values.
✘ Mode: May not represent the centre.
✘ Range: A measure of spread, not central tendency.'),
('GST 110–321 · General Studies', 'In a normal distribution, about what percentage of values lie within two standard deviations of the mean?', '["99.7%", "95%", "68%", "50%"]'::jsonb, 1, '✔ 95%: About 68% lie within 1 SD and 99.7% within 3 SD.

Why the other options are wrong:
✘ 50%: Too low.
✘ 68%: That is within 1 SD.
✘ 99.7%: That is within 3 SD.'),
('GST 110–321 · General Studies', 'Selecting every 10th patient from an admission register is called', '["Systematic sampling", "Snowball sampling", "Quota sampling", "Convenience sampling"]'::jsonb, 0, '✔ Systematic sampling: It is a probability method after a random start.

Why the other options are wrong:
✘ Convenience sampling: Taking whoever is available.
✘ Snowball sampling: Participants recruit others.
✘ Quota sampling: Filling set numbers of groups non-randomly.'),
('GST 110–321 · General Studies', 'A study result with p = 0.03 is usually interpreted as', '["Proof that the hypothesis is 100% true", "Not significant", "Statistically significant at the 5% level", "A sample size of 3"]'::jsonb, 2, '✔ Statistically significant at the 5% level: There is less than a 5% probability the result happened by chance alone.

Why the other options are wrong:
✘ Not significant: p < 0.05 is significant.
✘ Proof that the hypothesis is 100% true: Statistics show probability, not proof.
✘ A sample size of 3: p is not sample size.'),
('GST 110–321 · General Studies', 'Rejecting a true null hypothesis is called a', '["Type I error (false positive)", "Sampling frame", "Standard deviation", "Type II error"]'::jsonb, 0, '✔ Type I error (false positive): A Type II error is failing to reject a false null hypothesis (false negative).

Why the other options are wrong:
✘ Type II error: That is accepting a false null hypothesis.
✘ Sampling frame: A list from which a sample is drawn.
✘ Standard deviation: A measure of spread.'),
('GST 110–321 · General Studies', 'A chart in which bars touch each other and show continuous data, such as birth weights, is a', '["Line graph", "Histogram", "Pie chart", "Bar chart"]'::jsonb, 1, '✔ Histogram: Bar charts show separate categories with gaps between bars.

Why the other options are wrong:
✘ Pie chart: Shows parts of a whole.
✘ Bar chart: For separate categories.
✘ Line graph: Shows trends over time.'),
('GST 110–321 · General Studies', 'Maslow placed which needs at the base of his hierarchy?', '["Love and belonging", "Self-actualisation", "Physiological needs such as air, food, water and sleep", "Self-esteem"]'::jsonb, 2, '✔ Physiological needs such as air, food, water and sleep: Nurses meet these first (ABC) before higher needs such as esteem.

Why the other options are wrong:
✘ Self-actualisation: The top of the hierarchy.
✘ Self-esteem: A higher need.
✘ Love and belonging: A middle need.'),
('GST 110–321 · General Studies', 'In Freud''s theory, the part of the personality that acts as the conscience is the', '["Id", "Libido", "Ego", "Superego"]'::jsonb, 3, '✔ Superego: The id seeks pleasure; the ego balances the id, superego and reality.

Why the other options are wrong:
✘ Id: Instinctive pleasure-seeking part.
✘ Ego: Works on the reality principle.
✘ Libido: Sexual energy, not a structure.'),
('GST 110–321 · General Studies', 'A dog salivating at the sound of a bell that was repeatedly paired with food is an example of', '["Social learning", "Insight learning", "Classical conditioning (Pavlov)", "Operant conditioning"]'::jsonb, 2, '✔ Classical conditioning (Pavlov): Learning by association of two stimuli.

Why the other options are wrong:
✘ Operant conditioning: Learning from consequences of behaviour.
✘ Insight learning: Sudden understanding of a problem.
✘ Social learning: Learning by watching others.'),
('GST 110–321 · General Studies', 'Learning by watching and imitating others, as described by Bandura, is', '["Classical conditioning", "Operant conditioning", "Social (observational) learning", "Trial and error only"]'::jsonb, 2, '✔ Social (observational) learning: Role models, including nurses, influence patients'' behaviour.

Why the other options are wrong:
✘ Classical conditioning: Association of stimuli.
✘ Operant conditioning: Reinforcement and punishment.
✘ Trial and error only: Thorndike''s view.'),
('GST 110–321 · General Studies', 'Selye''s General Adaptation Syndrome has three stages in the order', '["Denial, anger, acceptance", "Resistance, alarm, recovery", "Alarm, resistance, exhaustion", "Orientation, working, termination"]'::jsonb, 2, '✔ Alarm, resistance, exhaustion: Prolonged stress leads to exhaustion and illness.

Why the other options are wrong:
✘ Resistance, alarm, recovery: Wrong.
✘ Denial, anger, acceptance: Stages of grief (Kübler-Ross).
✘ Orientation, working, termination: Peplau''s phases.'),
('GST 110–321 · General Studies', 'According to Erikson, the developmental task of infancy is', '["Integrity versus despair", "Identity versus role confusion", "Trust versus mistrust", "Industry versus inferiority"]'::jsonb, 2, '✔ Trust versus mistrust: Consistent, loving care builds trust. Old age is integrity versus despair.

Why the other options are wrong:
✘ Integrity versus despair: Old age.
✘ Identity versus role confusion: Adolescence.
✘ Industry versus inferiority: School age.'),
('GST 110–321 · General Studies', 'The process by which a person learns the culture of his or her society is', '["Acculturation only", "Stratification", "Socialisation", "Urbanisation"]'::jsonb, 2, '✔ Socialisation: The family is the primary agent, followed by school, peers, religion and the media.

Why the other options are wrong:
✘ Stratification: Ranking people into social layers.
✘ Urbanisation: Growth of towns and cities.
✘ Acculturation only: Cultural change from contact between groups.'),
('GST 110–321 · General Studies', 'A family made up of parents, children, grandparents, uncles and cousins living together is', '["A single-parent family", "A nuclear family", "An extended family", "A blended family"]'::jsonb, 2, '✔ An extended family: A nuclear family is parents and their children only.

Why the other options are wrong:
✘ A nuclear family: Parents and children only.
✘ A single-parent family: One parent and children.
✘ A blended family: Step-parents and step-children.'),
('GST 110–321 · General Studies', 'A marriage in which one man has more than one wife is called', '["Polygyny", "Endogamy", "Polyandry", "Monogamy"]'::jsonb, 0, '✔ Polygyny: Polyandry is one woman with several husbands; both are forms of polygamy.

Why the other options are wrong:
✘ Polyandry: One woman, several husbands.
✘ Monogamy: One spouse.
✘ Endogamy: Marrying within one''s group.'),
('GST 110–321 · General Studies', 'According to Parsons'' sick role, the sick person has the duty to', '["Continue all normal duties", "Want to get well and seek and cooperate with competent help", "Refuse medical treatment", "Blame others for the illness"]'::jsonb, 1, '✔ Want to get well and seek and cooperate with competent help: In return the person is exempt from normal duties and not blamed for the illness.

Why the other options are wrong:
✘ Continue all normal duties: The sick role exempts them.
✘ Refuse medical treatment: Contrary to the sick role.
✘ Blame others for the illness: Not part of the sick role.'),
('GST 110–321 · General Studies', 'Income, education, housing and access to clean water that affect health are called', '["Clinical signs", "Genetic factors", "Vital statistics", "Social determinants of health"]'::jsonb, 3, '✔ Social determinants of health: They explain many differences in health between groups.

Why the other options are wrong:
✘ Genetic factors: Inherited factors.
✘ Vital statistics: Births, deaths and rates.
✘ Clinical signs: Findings on examination.'),
('GST 110–321 · General Studies', 'In economics, the value of the next best alternative given up when a choice is made is the', '["Inflation", "Marginal cost", "Fixed cost", "Opportunity cost"]'::jsonb, 3, '✔ Opportunity cost: E.g. money used for a new monitor cannot be used to employ another nurse.

Why the other options are wrong:
✘ Marginal cost: The cost of one extra unit.
✘ Fixed cost: Costs that do not change with output.
✘ Inflation: A general rise in prices.'),
('GST 110–321 · General Studies', 'The main source of health financing for most families in Nigeria is', '["Donor funding for all services", "Fully free government care for all", "Private insurance for everyone", "Out-of-pocket payment at the point of service"]'::jsonb, 3, '✔ Out-of-pocket payment at the point of service: It can cause catastrophic spending; health insurance (NHIA and state schemes) aims to reduce this.

Why the other options are wrong:
✘ Fully free government care for all: Not the current situation.
✘ Private insurance for everyone: Coverage is low.
✘ Donor funding for all services: Donors fund specific programmes only.'),
('GST 110–321 · General Studies', 'Comparing two programmes by the cost per life saved is an example of', '["Cost-effectiveness analysis", "Cost-benefit analysis", "Cost-minimisation analysis", "SWOT analysis"]'::jsonb, 0, '✔ Cost-effectiveness analysis: Cost-benefit analysis values outcomes in money; cost-utility uses QALYs or DALYs.

Why the other options are wrong:
✘ Cost-benefit analysis: Outcomes are valued in money.
✘ Cost-minimisation analysis: Used when outcomes are equal.
✘ SWOT analysis: A planning tool.'),
('GST 110–321 · General Studies', 'In the Abuja Declaration (2001), African governments pledged to spend at least what share of their national budget on health?', '["5%", "50%", "15%", "25%"]'::jsonb, 2, '✔ 15%: Few countries, including Nigeria, have reached this target.

Why the other options are wrong:
✘ 5%: Too low.
✘ 25%: Too high.
✘ 50%: Far too high.'),
('GST 110–321 · General Studies', 'Which sentence is grammatically correct?', '["The nurse and the doctor be present during the procedure.", "The nurse and the doctor is present during the procedure yesterday.", "The nurse and the doctor were present during the procedure.", "The nurse and the doctor was present during the procedure."]'::jsonb, 2, '✔ The nurse and the doctor were present during the procedure.: A compound subject joined by "and" takes a plural verb.

Why the other options are wrong:
✘ The nurse and the doctor was present during the procedure.: Wrong subject–verb agreement.
✘ The nurse and the doctor is present during the procedure yesterday.: Wrong verb and tense.
✘ The nurse and the doctor be present during the procedure.: Wrong verb form.'),
('GST 110–321 · General Studies', 'Choose the correct sentence.', '["The doctor gave the patient some advices about diet.", "The doctor advices the patient some diet.", "The doctor gave the patient some advice about diet.", "The doctor gave the patient some advise about diet."]'::jsonb, 2, '✔ The doctor gave the patient some advice about diet.: "Advice" is the noun; "advise" is the verb.

Why the other options are wrong:
✘ The doctor gave the patient some advise about diet.: "Advise" is a verb.
✘ The doctor gave the patient some advices about diet.: "Advice" is uncountable.
✘ The doctor advices the patient some diet.: Wrong word and structure.'),
('GST 110–321 · General Studies', 'In the sentence "The patient breathed rapidly", the word "rapidly" is', '["An adjective", "A preposition", "An adverb", "A noun"]'::jsonb, 2, '✔ An adverb: It describes the verb "breathed".

Why the other options are wrong:
✘ An adjective: Adjectives describe nouns.
✘ A noun: It does not name anything.
✘ A preposition: It shows no relationship between words.'),
('GST 110–321 · General Studies', 'An error in a nursing record should be corrected by', '["Scribbling over the error until it cannot be read", "Using correction fluid", "Tearing out the page", "Drawing a single line through it, writing the correction, and initialling, dating and timing it"]'::jsonb, 3, '✔ Drawing a single line through it, writing the correction, and initialling, dating and timing it: The original entry must remain readable. Never use correction fluid or tear out pages.

Why the other options are wrong:
✘ Using correction fluid: Not acceptable in legal records.
✘ Tearing out the page: Not acceptable.
✘ Scribbling over the error until it cannot be read: Not acceptable.'),
('GST 110–321 · General Studies', 'A formal letter that begins "Dear Sir/Madam" should end with', '["Love from", "Cheers", "Yours sincerely", "Yours faithfully"]'::jsonb, 3, '✔ Yours faithfully: "Yours sincerely" is used when the recipient is addressed by name.

Why the other options are wrong:
✘ Yours sincerely: Used with a named recipient.
✘ Love from: Informal.
✘ Cheers: Informal.'),
('GST 110–321 · General Studies', 'When writing a term paper, presenting another person''s words or ideas as your own without acknowledgement is', '["Paraphrasing", "Referencing", "Summarising", "Plagiarism"]'::jsonb, 3, '✔ Plagiarism: Avoid it by quoting with quotation marks and citations, paraphrasing in your own words and listing references.

Why the other options are wrong:
✘ Paraphrasing: Restating in your own words, with a citation.
✘ Referencing: Acknowledging sources.
✘ Summarising: Shortening, with a citation.'),
('GST 110–321 · General Studies', 'In APA style, an in-text citation for a 2022 article by Adeyemi is written', '["(Adeyemi, 2022)", "Adeyemi, page 1", "[Adeyemi 22]", "(2022 Adeyemi article)"]'::jsonb, 0, '✔ (Adeyemi, 2022): The full details go in the reference list in alphabetical order by author.

Why the other options are wrong:
✘ [Adeyemi 22]: Not APA style.
✘ Adeyemi, page 1: Not APA in-text style.
✘ (2022 Adeyemi article): Not APA style.'),
('GST 310 · Management, Ethics & Professional Practice', 'Teaching a diabetic patient to inject insulin correctly is mainly learning in which domain?', '["Psychomotor", "Cognitive", "Social", "Affective"]'::jsonb, 0, '✔ Psychomotor: Cognitive covers knowledge; affective covers attitudes and feelings.

Why the other options are wrong:
✘ Cognitive: Knowledge and thinking.
✘ Affective: Attitudes and values.
✘ Social: Not one of Bloom''s three domains.'),
('GST 310 · Management, Ethics & Professional Practice', 'Helping a patient accept a new colostomy is learning mainly in the', '["Affective domain", "Spiritual domain only", "Psychomotor domain", "Cognitive domain"]'::jsonb, 0, '✔ Affective domain: It involves attitudes, feelings and acceptance.

Why the other options are wrong:
✘ Cognitive domain: Knowledge.
✘ Psychomotor domain: Skills.
✘ Spiritual domain only: Not one of Bloom''s domains.'),
('GST 310 · Management, Ethics & Professional Practice', 'Which is the best-written learning objective?', '["\"To talk about ORS.\"", "\"Mothers will know about ORS.\"", "\"By the end of the session, mothers will demonstrate correct preparation of ORS.\"", "\"Mothers will understand diarrhoea.\""]'::jsonb, 2, '✔ "By the end of the session, mothers will demonstrate correct preparation of ORS.": It uses a measurable action verb and states the expected behaviour.

Why the other options are wrong:
✘ "Mothers will know about ORS.": "Know" cannot be measured.
✘ "Mothers will understand diarrhoea.": "Understand" is vague.
✘ "To talk about ORS.": States the teacher''s activity, not the learner''s outcome.'),
('GST 310 · Management, Ethics & Professional Practice', 'The best way to evaluate whether a patient has learned a skill such as breastfeeding positioning is', '["Repeating the lecture", "Giving a written test only", "Return demonstration", "Asking \"Do you understand?\""]'::jsonb, 2, '✔ Return demonstration: The learner shows the skill while the nurse observes and corrects.

Why the other options are wrong:
✘ Asking "Do you understand?": Patients often say yes without understanding.
✘ Giving a written test only: Does not test the skill.
✘ Repeating the lecture: Not evaluation.'),
('GST 310 · Management, Ethics & Professional Practice', 'According to Knowles, adult learners learn best when', '["The topic has no relation to their life", "They are threatened with punishment", "They are passive listeners only", "The content is relevant to their current problems and they can apply it immediately"]'::jsonb, 3, '✔ The content is relevant to their current problems and they can apply it immediately: Adults are self-directed and bring experience to learning.

Why the other options are wrong:
✘ They are passive listeners only: Adults prefer active participation.
✘ The topic has no relation to their life: Relevance motivates adults.
✘ They are threatened with punishment: Fear blocks learning.'),
('GST 310 · Management, Ethics & Professional Practice', 'Evaluation carried out during a teaching session to improve it is called', '["Terminal evaluation", "Summative evaluation", "Formative evaluation", "Peer review only"]'::jsonb, 2, '✔ Formative evaluation: Summative evaluation is at the end to judge overall results.

Why the other options are wrong:
✘ Summative evaluation: At the end.
✘ Terminal evaluation: Another name for end evaluation.
✘ Peer review only: Not the definition.'),
('GST 310 · Management, Ethics & Professional Practice', 'The most suitable teaching method for teaching mothers how to prepare oral rehydration solution is', '["Demonstration followed by return demonstration", "Lecture only", "Debate", "Reading a textbook"]'::jsonb, 0, '✔ Demonstration followed by return demonstration: Skills are best learned by seeing and then doing.

Why the other options are wrong:
✘ Lecture only: Does not build the skill.
✘ Reading a textbook: Not practical for most mothers.
✘ Debate: Not suited to a skill.'),
('GST 110–321 · General Studies', 'When lifting a patient, the nurse stands with feet apart and the load close to the body because this', '["Makes the patient lighter", "Increases friction on the bed", "Widens the base of support and keeps the centre of gravity over it, giving stability and less back strain", "Raises the centre of gravity"]'::jsonb, 2, '✔ Widens the base of support and keeps the centre of gravity over it, giving stability and less back strain: Bend the knees and use the strong leg muscles, not the back.

Why the other options are wrong:
✘ Makes the patient lighter: Weight does not change.
✘ Increases friction on the bed: Not the reason.
✘ Raises the centre of gravity: It should stay low and within the base.'),
('GST 110–321 · General Studies', 'Pressure ulcers form over bony prominences mainly because', '["Skin over bone is thicker", "Pressure equals force divided by area, so body weight on a small bony area gives high pressure that blocks blood flow", "Bones attract bacteria", "Bones are always cold"]'::jsonb, 1, '✔ Pressure equals force divided by area, so body weight on a small bony area gives high pressure that blocks blood flow: Regular turning and pressure-relieving mattresses spread the load.

Why the other options are wrong:
✘ Bones are always cold: Not the reason.
✘ Bones attract bacteria: Not the reason.
✘ Skin over bone is thicker: It is usually thinner.'),
('GST 110–321 · General Studies', 'Raising an IV infusion bag higher above the patient makes the fluid run faster because', '["The greater height increases the hydrostatic (gravity) pressure pushing fluid into the vein", "The vein becomes wider", "The fluid becomes thinner", "Air enters the line"]'::jsonb, 0, '✔ The greater height increases the hydrostatic (gravity) pressure pushing fluid into the vein: Always control the rate with the roller clamp or a pump.

Why the other options are wrong:
✘ The fluid becomes thinner: Height does not change viscosity.
✘ Air enters the line: Not the reason.
✘ The vein becomes wider: Not the reason.'),
('GST 110–321 · General Studies', 'Cooling a feverish patient with a fan works mainly by', '["Conduction", "Insulation", "Radiation", "Convection (moving air carries heat away)"]'::jsonb, 3, '✔ Convection (moving air carries heat away): Tepid sponging works by evaporation; ice packs by conduction.

Why the other options are wrong:
✘ Radiation: Heat lost as rays from the skin.
✘ Conduction: Direct contact, e.g. ice packs.
✘ Insulation: Keeps heat in.'),
('GST 110–321 · General Studies', 'A temperature of 39 °C is equal to about', '["104 °F", "98.6 °F", "102.2 °F", "100.4 °F"]'::jsonb, 2, '✔ 102.2 °F: °F = (°C × 9/5) + 32 = 70.2 + 32 = 102.2.

Why the other options are wrong:
✘ 98.6 °F: That is 37 °C.
✘ 104 °F: That is 40 °C.
✘ 100.4 °F: That is 38 °C.'),
('GST 110–321 · General Studies', 'An underwater-seal chest drainage bottle must always be kept below the level of the patient''s chest because', '["It reduces noise", "It keeps the bottle cool", "It sterilises the drainage", "Fluid and air drain by gravity, and lifting it could siphon water back into the chest"]'::jsonb, 3, '✔ Fluid and air drain by gravity, and lifting it could siphon water back into the chest: Never lift it above chest level; clamp only as instructed.

Why the other options are wrong:
✘ It keeps the bottle cool: Not the reason.
✘ It reduces noise: Not the reason.
✘ It sterilises the drainage: Not the reason.'),
('GST 110–321 · General Studies', 'The normal pH of arterial blood is', '["7.35–7.45", "8.0–8.5", "6.35–6.45", "7.0 exactly"]'::jsonb, 0, '✔ 7.35–7.45: Below 7.35 is acidosis and above 7.45 is alkalosis.

Why the other options are wrong:
✘ 6.35–6.45: Too acidic; incompatible with life.
✘ 7.0 exactly: Neutral water, not blood.
✘ 8.0–8.5: Too alkaline.'),
('GST 110–321 · General Studies', 'How many grams of sodium chloride does 1 litre of 0.9% saline contain?', '["90 g", "9 g", "0.9 g", "0.09 g"]'::jsonb, 1, '✔ 9 g: 0.9% means 0.9 g per 100 ml, so 9 g per 1,000 ml.

Why the other options are wrong:
✘ 0.9 g: That is per 100 ml.
✘ 90 g: Ten times too much.
✘ 0.09 g: Far too little.'),
('GST 110–321 · General Studies', 'Red blood cells placed in a hypotonic solution will', '["Stay the same size", "Take in water by osmosis, swell and may burst (haemolysis)", "Turn into white cells", "Shrink"]'::jsonb, 1, '✔ Take in water by osmosis, swell and may burst (haemolysis): In a hypertonic solution they lose water and shrink (crenation).

Why the other options are wrong:
✘ Shrink: That happens in hypertonic solutions.
✘ Stay the same size: That happens in isotonic solutions.
✘ Turn into white cells: Not possible.'),
('GST 110–321 · General Studies', 'The movement of water across a semi-permeable membrane from a weaker to a stronger solute concentration is', '["Osmosis", "Diffusion", "Active transport", "Filtration"]'::jsonb, 0, '✔ Osmosis: Diffusion is the movement of particles from higher to lower concentration.

Why the other options are wrong:
✘ Diffusion: Movement of particles down a concentration gradient.
✘ Filtration: Movement under pressure.
✘ Active transport: Needs energy, against a gradient.'),
('GST 110–321 · General Studies', 'An antacid relieves heartburn by', '["Increasing acid production", "Blocking the oesophagus", "Neutralising stomach acid (acid + base → salt + water)", "Killing all gut bacteria"]'::jsonb, 2, '✔ Neutralising stomach acid (acid + base → salt + water): Examples are magnesium trisilicate and aluminium hydroxide.

Why the other options are wrong:
✘ Increasing acid production: The opposite effect.
✘ Killing all gut bacteria: Not its action.
✘ Blocking the oesophagus: Not its action.'),
('GST 110–321 · General Studies', 'A 0.5% chlorine solution in health facilities is mainly used for', '["Washing wounds routinely", "Drinking water treatment at that strength", "Skin antisepsis before injection", "Decontaminating surfaces, spills and soiled items"]'::jsonb, 3, '✔ Decontaminating surfaces, spills and soiled items: It corrodes metal instruments, so rinse after soaking.

Why the other options are wrong:
✘ Washing wounds routinely: Too irritant.
✘ Drinking water treatment at that strength: Far too strong for drinking water.
✘ Skin antisepsis before injection: Alcohol or chlorhexidine is used.'),
('GST 110–321 · General Studies', 'Smoking or naked flames are forbidden near oxygen therapy because oxygen', '["Strongly supports combustion, so fires start easily and burn fiercely", "Is itself explosive at room pressure", "Puts out fires", "Becomes poisonous when heated"]'::jsonb, 0, '✔ Strongly supports combustion, so fires start easily and burn fiercely: Oxygen itself does not burn, but it makes other materials burn faster.

Why the other options are wrong:
✘ Is itself explosive at room pressure: It supports burning rather than burning itself.
✘ Becomes poisonous when heated: Not the main reason.
✘ Puts out fires: The opposite.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Curriculum Courses (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

select count(*) as gen_curriculum_course_questions
  from public.questions
 where programme = 'gen' and source = 'General Nursing Curriculum Courses (Dec 2026)';

commit;
