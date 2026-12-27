-- General Nursing Practice Bank 28: Management, Ethics & Professional Practice (GST 310), matched to the new illustrated lessons
-- (17 questions). Each explanation says why the right answer is right and why each wrong option is wrong.
-- Run in the Supabase SQL editor. Safe to run more than once: a question already in that app's bank
-- (same wording) is skipped. All questions go to the General Nursing & Midwifery app (gen);
-- the 'Midwifery · ...' questions are also added to the Midwifery app (mid).
--   GST 310 · Management, Ethics & Professional Practice: 17
set lock_timeout = '10s';
begin;
create temporary table pn_new (n serial, category text, q text, opts jsonb, ans_idx int, exp text) on commit drop;
insert into pn_new (category, q, opts, ans_idx, exp) values
('GST 310 · Management, Ethics & Professional Practice', 'Autonomy as an ethical principle means', '["Respecting the patient''s right to make informed decisions about their own care, including refusing treatment", "The nurse decides what is best", "Doing no harm", "Treating all patients the same"]'::jsonb, 0, '✔ Respecting the patient''s right to make informed decisions about their own care, including refusing treatment: Autonomy requires adequate information and capacity.

Why the other options are wrong:
✘ The nurse decides what is best: That ignores autonomy.
✘ Treating all patients the same: That relates to justice.
✘ Doing no harm: That is non-maleficence.'),
('GST 310 · Management, Ethics & Professional Practice', 'Justice in health care ethics refers to', '["Fairness in treating patients and distributing resources", "Telling the truth", "Keeping promises", "Doing good"]'::jsonb, 0, '✔ Fairness in treating patients and distributing resources: For example, triage based on need, not wealth.

Why the other options are wrong:
✘ Telling the truth: That is veracity.
✘ Keeping promises: That is fidelity.
✘ Doing good: That is beneficence.'),
('GST 310 · Management, Ethics & Professional Practice', 'For consent to be valid, the patient must be', '["Simply in hospital", "Competent, adequately informed and agreeing voluntarily without pressure", "Unconscious", "Represented by any relative regardless of competence"]'::jsonb, 1, '✔ Competent, adequately informed and agreeing voluntarily without pressure: Consent can be withdrawn at any time.

Why the other options are wrong:
✘ Simply in hospital: Being in hospital is not consent.
✘ Represented by any relative regardless of competence: A competent adult consents for themselves.
✘ Unconscious: Cannot give consent.'),
('GST 310 · Management, Ethics & Professional Practice', 'Holding out an arm for a blood pressure check is an example of', '["Assault", "Implied consent", "No consent", "Written consent"]'::jsonb, 1, '✔ Implied consent: Written consent is needed for operations and invasive procedures.

Why the other options are wrong:
✘ Written consent: Not written.
✘ No consent: It is consent by action.
✘ Assault: Not assault.'),
('GST 310 · Management, Ethics & Professional Practice', 'Giving an injection to a competent patient who has clearly refused is', '["Confidentiality", "Implied consent", "Battery", "Good practice"]'::jsonb, 2, '✔ Battery: Battery is touching without consent; assault is the threat of it.

Why the other options are wrong:
✘ Good practice: It violates autonomy and the law.
✘ Implied consent: Refusal removes consent.
✘ Confidentiality: Not related.'),
('GST 310 · Management, Ethics & Professional Practice', 'Confidential patient information may be shared without consent when', '["The nurse wants to discuss an interesting case online", "Required by law or to prevent serious harm to the patient or others, and only with those who need to know", "A journalist requests it", "A friend of the patient asks"]'::jsonb, 1, '✔ Required by law or to prevent serious harm to the patient or others, and only with those who need to know: The reason should be documented.

Why the other options are wrong:
✘ A friend of the patient asks: Not a valid reason.
✘ The nurse wants to discuss an interesting case online: Breach of confidentiality.
✘ A journalist requests it: Not valid.'),
('GST 310 · Management, Ethics & Professional Practice', 'To prove negligence, it must be shown that', '["The patient was unhappy", "A duty of care existed, the standard of care was breached, the breach caused harm, and harm occurred", "The nurse was tired", "An error occurred without harm"]'::jsonb, 1, '✔ A duty of care existed, the standard of care was breached, the breach caused harm, and harm occurred: All four elements are needed.

Why the other options are wrong:
✘ The patient was unhappy: Not enough.
✘ The nurse was tired: Not enough.
✘ An error occurred without harm: Harm must result.'),
('GST 310 · Management, Ethics & Professional Practice', 'The body that registers and regulates nurses and midwives in Nigeria is', '["The Nursing and Midwifery Council of Nigeria (NMCN)", "The Medical and Dental Council of Nigeria", "The Ministry of Education", "The National Union of Nurses only"]'::jsonb, 0, '✔ The Nursing and Midwifery Council of Nigeria (NMCN): It also approves training schools and disciplines misconduct.

Why the other options are wrong:
✘ The Medical and Dental Council of Nigeria: Regulates doctors.
✘ The National Union of Nurses only: A union, not the regulator.
✘ The Ministry of Education: Not the regulator.'),
('GST 310 · Management, Ethics & Professional Practice', 'Practising nursing with an expired licence is', '["Illegal and professional misconduct", "Allowed in private hospitals", "Acceptable if the nurse is experienced", "Only a minor issue"]'::jsonb, 0, '✔ Illegal and professional misconduct: Licences must be renewed with the required MCPD credits.

Why the other options are wrong:
✘ Acceptable if the nurse is experienced: Not acceptable.
✘ Allowed in private hospitals: Not allowed anywhere.
✘ Only a minor issue: It is serious.'),
('GST 310 · Management, Ethics & Professional Practice', 'The management function of "controlling" involves', '["Giving orders without checking results", "Hiring staff only", "Setting standards, measuring performance and correcting deviations", "Making a budget only"]'::jsonb, 2, '✔ Setting standards, measuring performance and correcting deviations: For example, auditing documentation against standards.

Why the other options are wrong:
✘ Hiring staff only: That is staffing.
✘ Making a budget only: That is budgeting.
✘ Giving orders without checking results: Not controlling.'),
('GST 310 · Management, Ethics & Professional Practice', 'In POSDCORB, the "S" stands for', '["Sterilising", "Staffing", "Scheduling", "Supervising"]'::jsonb, 1, '✔ Staffing: POSDCORB is planning, organising, staffing, directing, coordinating, reporting and budgeting.

Why the other options are wrong:
✘ Supervising: Not in the acronym.
✘ Sterilising: Not correct.
✘ Scheduling: Not correct.'),
('GST 310 · Management, Ethics & Professional Practice', 'The leadership style most appropriate during a cardiac arrest is', '["Democratic voting on each step", "Laissez-faire", "No leadership", "Autocratic"]'::jsonb, 3, '✔ Autocratic: Clear, fast direction is needed in emergencies.

Why the other options are wrong:
✘ Laissez-faire: Too little direction.
✘ Democratic voting on each step: Too slow.
✘ No leadership: Unsafe.'),
('GST 310 · Management, Ethics & Professional Practice', 'Transformational leadership is characterised by', '["Giving no direction", "Making all decisions alone always", "Inspiring staff with a shared vision and motivating and developing them", "Punishing mistakes harshly"]'::jsonb, 2, '✔ Inspiring staff with a shared vision and motivating and developing them: It improves morale and change.

Why the other options are wrong:
✘ Giving no direction: That is laissez-faire.
✘ Punishing mistakes harshly: Not transformational.
✘ Making all decisions alone always: That is autocratic.'),
('GST 310 · Management, Ethics & Professional Practice', 'In primary nursing,', '["Patients care for themselves", "A team leader directs a group for a group of patients", "One registered nurse is responsible for a patient''s care throughout their stay", "Each nurse does one task for all patients"]'::jsonb, 2, '✔ One registered nurse is responsible for a patient''s care throughout their stay: It improves continuity and accountability.

Why the other options are wrong:
✘ Each nurse does one task for all patients: That is functional nursing.
✘ A team leader directs a group for a group of patients: That is team nursing.
✘ Patients care for themselves: Not a model.'),
('GST 310 · Management, Ethics & Professional Practice', 'When delegating a task, the registered nurse', '["Remains accountable for the decision to delegate and must supervise and evaluate the outcome", "Can delegate any task to anyone", "Need not give any instructions", "Transfers all responsibility to the helper"]'::jsonb, 0, '✔ Remains accountable for the decision to delegate and must supervise and evaluate the outcome: The five rights of delegation guide safe practice.

Why the other options are wrong:
✘ Transfers all responsibility to the helper: Accountability remains.
✘ Need not give any instructions: Clear direction is required.
✘ Can delegate any task to anyone: Only to a competent person.'),
('GST 310 · Management, Ethics & Professional Practice', 'Collaboration as a conflict management style aims to', '["Avoid the issue", "Find a solution that meets the needs of both parties by focusing on the problem", "Give in to keep peace always", "Let one side win completely"]'::jsonb, 1, '✔ Find a solution that meets the needs of both parties by focusing on the problem: It takes time but gives lasting results.

Why the other options are wrong:
✘ Let one side win completely: That is competing.
✘ Avoid the issue: That is avoiding.
✘ Give in to keep peace always: That is accommodating.'),
('GST 310 · Management, Ethics & Professional Practice', 'A nursing audit is used to', '["Compare actual care with agreed standards to identify areas for improvement", "Punish nurses for every error", "Replace nursing care plans", "Count hospital beds only"]'::jsonb, 0, '✔ Compare actual care with agreed standards to identify areas for improvement: For example, auditing hand hygiene compliance.

Why the other options are wrong:
✘ Punish nurses for every error: Its aim is improvement.
✘ Count hospital beds only: Too narrow.
✘ Replace nursing care plans: It evaluates care.');

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 28 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'gen'
  from pn_new d
 where not exists (
   select 1 from public.questions y
    where y.programme = 'gen' and y.q = d.q
 );

insert into public.questions (id, topic, source, q, opts, ans_idx, exp, category, category_icon, is_active, is_legacy, programme)
select (select coalesce(max(id), 0) from public.questions) + row_number() over (order by d.n),
       d.category, 'General Nursing Practice Bank 28 (Dec 2026)', d.q, d.opts, d.ans_idx, d.exp, d.category, '', true, false, 'mid'
  from pn_new d
 where d.category like 'Midwifery · %' and not exists (
   select 1 from public.questions y
    where y.programme = 'mid' and y.q = d.q
 );

select programme, count(*) as council_qa_questions
  from public.questions
 where programme in ('gen','mid') and source = 'General Nursing Practice Bank 28 (Dec 2026)'
 group by programme order by programme;

commit;
