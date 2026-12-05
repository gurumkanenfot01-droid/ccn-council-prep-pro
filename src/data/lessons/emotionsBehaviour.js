// Human emotions and behaviour, explained from the JUTH Critical Care Nursing programme lecture notes.
export const EMOTIONS_LESSON = {
  id: "human-emotions-behaviour-explained",
  title: "Human emotions and behaviour explained",
  summary: "Definitions of emotion, mood and behaviour, behavioural, cognitive and psychodynamic perspectives, the James–Lange, Cannon–Bard and Schachter–Singer theories, and Ekman's six basic emotions, applied to ICU patients.",
  minutes: 12,
  blocks: [
    { type: "p", text: "Each line from the lecture is followed by **what it means in simple words** and how it applies to **critically ill patients and their families**." },
    { type: "key", items: [["Emotion", "short, intense, triggered"], ["Mood", "longer, milder, no clear trigger"], ["Ekman's basic emotions", "6"], ["Theories of emotion", "James–Lange, Cannon–Bard, Schachter–Singer"]] },

    { type: "h", text: "1 · Emotions" },
    { type: "explain", line: "Emotions are complex reaction patterns involving a subjective experience (feeling), a physiological response (e.g. raised heart rate) and a behavioural/expressive response (e.g. smiling, fleeing).", simple: "Every emotion has three parts: **what you feel**, **what your body does**, and **what you show or do**. Fear = \"I'm scared\" + fast heart + running away." },
    { type: "explain", line: "Emotions differ from moods (longer-lasting, lower intensity, often no clear trigger) and affect (a broad term for feelings). Emotions are short-lived, intense, tied to specific stimuli and action-oriented.", simple: "Anger at a rude visitor is an **emotion**; feeling low all week is a **mood**." },
    { type: "explain", line: "Emotions are adaptive: they evolved to coordinate responses to recurring challenges and influence decisions, social interaction and mental health.", simple: "Fear makes us escape danger; disgust stops us eating rotten food.", nurse: "ICU patients feel intense fear, anger and sadness. These raise heart rate, BP and oxygen demand. Explaining, reassuring and relieving pain calm both the emotion and the body." },

    { type: "h", text: "2 · Behaviour" },
    { type: "explain", line: "Human behaviour refers to observable actions and internal processes (thoughts, emotions) influenced by genetics, culture, attitudes, values, ethics, authority, persuasion and learning.", simple: "Behaviour is how people **act, react and interact**. It is shaped by biology, psychology, environment, society and culture, and is often predictable once we understand those factors." },
    { type: "table", head: ["Perspective", "Explains behaviour by", "Example"], rows: [
      ["Behavioural (behaviourism)", "Environment shapes observable behaviour", "A patient learns that pressing the bell brings help"],
      ["Classical conditioning", "Associating stimuli (bell → salivation, Pavlov)", "A child cries at the sight of a white coat after painful injections"],
      ["Operant conditioning", "Rewards strengthen behaviour, punishment weakens it", "Praising a patient for doing breathing exercises"],
      ["Cognitive", "Thinking, perception, memory, problem-solving", "A patient who believes the ICU means death becomes very anxious"],
      ["Psychodynamic (Freud)", "Unconscious conflicts, childhood experiences, id/ego/superego", "Defence mechanisms such as denial of a serious diagnosis"],
    ] },

    { type: "h", text: "3 · Theories of emotion" },
    { type: "figure", name: "emotionTheories", caption: "Three classic theories. No single theory explains everything." },
    { type: "explain", line: "James–Lange (late 1800s): physiological arousal comes first and causes the emotion. Stimulus → bodily response → interpretation → emotion.", simple: "\"I see a snake, my heart races, I run, **and then** I feel afraid.\" We feel sorry because we cry." },
    { type: "explain", line: "Cannon–Bard (1920s–30s): arousal and emotion happen at the same time and independently; the thalamus signals the body and the cortex at once.", simple: "Seeing the snake makes the heart race **and** the fear arise together. Criticism of James–Lange: the same arousal (fast heart) occurs in different emotions." },
    { type: "explain", line: "Schachter–Singer two-factor theory (1960s): emotion = physiological arousal + cognitive labelling in context. Stimulus → arousal → appraisal → emotion.", simple: "The body is aroused, and the **mind decides** what the arousal means. A painful injection can be labelled as anger in one person and fear in another." },
    { type: "explain", line: "Appraisal theories: emotions arise from evaluating a situation's personal significance. Evolutionary theories: emotions solve adaptive problems.", simple: "Two patients with the same diagnosis may react very differently depending on what it means to them (job, family, beliefs)." },

    { type: "h", text: "4 · Ekman's six basic emotions" },
    { type: "table", head: ["Emotion", "Trigger", "Motivates"], rows: [
      ["Anger", "Threat, frustration", "Confrontation, defence (fight)"],
      ["Disgust", "Contamination, moral violation", "Avoidance"],
      ["Fear", "Danger", "Flight, fight or freeze"],
      ["Happiness", "Safety, reward", "Approach, exploration, bonding"],
      ["Sadness", "Loss", "Withdrawal, seeking support"],
      ["Surprise", "Unexpected events", "Orienting attention"],
    ] },
    { type: "explain", line: "They are basic because they have universal facial expressions, appear early in development and have survival value. Complex emotions (guilt, jealousy, pride) build on these through cognition, culture and learning.", simple: "Ekman later considered adding contempt. Emotions also direct attention: a threat narrows our focus.", nurse: "Recognise emotions in patients who cannot speak (intubated) from their facial expression, restlessness and vital signs. Support families' grief and anger without taking it personally." },

    { type: "h", text: "Test yourself" },
    { type: "qa", items: [
      ["Define emotion and state its three components.", "A complex reaction pattern to a significant stimulus involving a subjective experience (feeling), a physiological response (bodily changes) and a behavioural/expressive response (actions, facial expression)."],
      ["Differentiate emotion from mood.", "Emotions are short-lived, intense, triggered by specific stimuli and action-oriented; moods last longer, are milder and often have no clear trigger."],
      ["Explain the James–Lange, Cannon–Bard and Schachter–Singer theories.", "James–Lange: bodily arousal comes first and causes the emotion. Cannon–Bard: arousal and emotion occur simultaneously and independently via the thalamus. Schachter–Singer: emotion results from arousal plus cognitive labelling of that arousal in context."],
      ["List Ekman's six basic emotions.", "Anger, disgust, fear, happiness, sadness and surprise."],
      ["Describe two behavioural theoretical perspectives.", "Behaviourism: observable behaviour is shaped by the environment through classical conditioning (stimulus association) and operant conditioning (reinforcement and punishment). Cognitive: behaviour results from how we think, perceive and interpret information. (Psychodynamic: unconscious conflicts and childhood experiences, Freud.)"],
    ] },
  ],
};
