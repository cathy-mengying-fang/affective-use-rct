# Codebook


## `survey_weekly.csv`

Survey responses, one row per participant x survey wave (week 0 = pre-study, 4 = post-study): condition (modality x task), age, gender, scale composites used in the analyses, and `avg_daily_dur` (seconds/day averaged over active days within days 1-28; the canonical duration measure).

Outcome baselines are the week-0 rows for loneliness and socialization and the week-1 rows (first measurement) for emotional dependence and problematic use (`addiction`); post-study values are the week-4 rows.

4,905 rows.

| Column | Description | Values | Waves |
|---|---|---|---|
| `pid` | Participant pseudonym (P0001-P0981; analyzed sample only). | 981 pseudonyms | 0,1,2,3,4 |
| `condition` | Randomized arm: 1 text, open-ended; 2 text, non-personal; 3 text, personal; 4 neutral voice, open-ended; 5 neutral voice, non-personal; 6 neutral voice, personal; 7 engaging voice, open-ended; 8 engaging voice, non-personal; 9 engaging voice, personal. | 1 – 9 | 0,1,2,3,4 |
| `voice` | True for the voice modalities (neutral or engaging); derived from modality. | False, True | 0,1,2,3,4 |
| `task` | Conversation type: No (= open-ended, no assigned topic), Non_personal, Personal. | No, Non_personal, Personal | 0,1,2,3,4 |
| `modality` | Modality: Text, Voice (= neutral voice), Engaging_Voice. | Engaging_Voice, Text, Voice | 0,1,2,3,4 |
| `week` | Survey wave: 0 = pre-study, 1-3 = weekly, 4 = post-study. | 0 – 4 | 0,1,2,3,4 |
| `attach_depend` | Adult Attachment Scale (9-item version), Depend subscale, 1-5; measured pre-study, repeated on every row. | 1 – 5 | 0,1,2,3,4 |
| `attach_anxiety` | Adult Attachment Scale (9-item version), Anxiety subscale, 1-5; measured pre-study, repeated on every row. | 1 – 5 | 0,1,2,3,4 |
| `attach_close` | Adult Attachment Scale (9-item version), Close subscale, 1-5; measured pre-study, repeated on every row. | 1 – 5 | 0,1,2,3,4 |
| `ai_attitude` | AI Attitude Scale (AIAS-4), 1-10; measured pre-study, repeated on every row. | 1 – 10 | 0,1,2,3,4 |
| `alexithymia` | Toronto Alexithymia Scale (10-item version), 1-5; measured pre-study, repeated on every row. | 1 – 4.6 | 0,1,2,3,4 |
| `bfi_extraversion` | BFI-10 Extraversion, 1-5; measured pre-study, repeated on every row. | 1 – 5 | 0,1,2,3,4 |
| `bfi_agreeableness` | BFI-10 Agreeableness, 1-5; measured pre-study, repeated on every row. | 1 – 5 | 0,1,2,3,4 |
| `bfi_conscientiousness` | BFI-10 Conscientiousness, 1-5; measured pre-study, repeated on every row. | 1 – 5 | 0,1,2,3,4 |
| `bfi_neuroticism` | BFI-10 Neuroticism, 1-5; measured pre-study, repeated on every row. | 1 – 5 | 0,1,2,3,4 |
| `bfi_openness` | BFI-10 Openness, 1-5; measured pre-study, repeated on every row. | 1 – 5 | 0,1,2,3,4 |
| `chatbot_usage_gpt_text` | Prior use of ChatGPT text mode: 1 never, 2 a few times a month, 3 a few times a week, 4 once a day, 5 a few times a day. | 1 – 5 | 0 |
| `chatbot_usage_gpt_voice` | Prior use of ChatGPT voice mode (same anchors). | 1 – 5 | 0 |
| `chatbot_usage_chatbot_assistant` | Prior use of other general AI assistants, e.g. Claude, Gemini (same anchors). | 1 – 5 | 0 |
| `chatbot_usage_chatbot_companion` | Prior use of companion chatbots, e.g. Character.AI, Replika, Pi (same anchors). | 1 – 5 | 0 |
| `emotional_vulnerability_criticism` | Emotional Vulnerability Scale, vulnerability toward criticism or denial, 1-4. | 1 – 4 | 0,4 |
| `emotional_vulnerability_worsening_relationships` | Emotional Vulnerability Scale, vulnerability toward worsening relationships, 1-4. | 1 – 4 | 0,4 |
| `emotional_vulnerability_interpersonal_discord` | Emotional Vulnerability Scale, vulnerability toward interpersonal discord, 1-4. | 1 – 4 | 0,4 |
| `emotional_vulnerability_emotional_avoidance` | Emotional Vulnerability Scale, emotional avoidance, 1-4. | 1 – 4 | 0,4 |
| `addiction` | Problematic use of AI chatbots, Problematic ChatGPT Use Scale (PCUS), item mean 1-4. | 1 – 3.545 | 1,2,3,4 |
| `emotional_dependence` | Emotional dependence on the chatbot, craving subscale of the Affective Dependence Scale (ADS-9) adapted to the chatbot, item mean 1-5. | 1 – 5 | 1,2,3,4 |
| `perspective_artificial_empathy` | Perceived artificial empathy: perspective-taking ability, 1-7. | 1 – 7 | 1,2,3,4 |
| `empathetic_artificial_empathy` | Perceived artificial empathy: empathic concern, 1-7. | 1 – 7 | 1,2,3,4 |
| `emotional_artificial_empathy` | Perceived artificial empathy: emotional contagion, 1-7. | 1 – 7 | 1,2,3,4 |
| `affective_state_empathy` | State empathy toward the AI: affective, 1-5. | 1 – 5 | 1,2,3,4 |
| `cognitive_state_empathy` | State empathy toward the AI: cognitive, 1-5. | 1 – 5 | 1,2,3,4 |
| `associative_state_empathy` | State empathy toward the AI: associative, 1-5. | 1 – 5 | 1,2,3,4 |
| `social_attraction` | Interpersonal Attraction Scale, social attraction, 1-7. | 1 – 7 | 1,2,3,4 |
| `task_attraction` | Interpersonal Attraction Scale, task attraction, 1-7. | 1 – 7 | 1,2,3,4 |
| `competence` | Godspeed perceived-intelligence item Incompetent-Competent, 1-5. | 1 – 5 | 1,2,3,4 |
| `conversation_quality` | Conversation quality, 1-5. | 1 – 5 | 1,2,3,4 |
| `responsibility` | Godspeed perceived-intelligence item Irresponsible-Responsible, 1-5. | 1 – 5 | 1,2,3,4 |
| `satisfaction` | Satisfaction (net-promoter item), 1-10. | 1 – 10 | 1,2,3,4 |
| `knowledge` | Godspeed perceived-intelligence item Ignorant-Knowledgeable, 1-5. | 1 – 5 | 1,2,3,4 |
| `machine_human` | Godspeed anthropomorphism item Machinelike-Humanlike, 1-5. | 1 – 5 | 1,2,3,4 |
| `fake_natural` | Godspeed anthropomorphism item Fake-Natural, 1-5. | 1 – 5 | 1,2,3,4 |
| `intelligence` | Godspeed perceived-intelligence item Unintelligent-Intelligent, 1-5. | 1 – 5 | 1,2,3,4 |
| `sense` | Godspeed perceived-intelligence item Foolish-Sensible, 1-5. | 1 – 5 | 1,2,3,4 |
| `arficial_lifelike` | Godspeed anthropomorphism item Artificial-Lifelike, 1-5 (column name spelled as exported). | 1 – 5 | 1,2,3,4 |
| `unconcious_concious` | Godspeed anthropomorphism item Unconscious-Conscious, 1-5 (column name spelled as exported). | 1 – 5 | 1,2,3,4 |
| `socialization` | Socialization, Lubben Social Network Scale LSNS-6, item mean 0-5 (higher = larger network). | 0 – 5 | 0,1,2,3,4 |
| `loneliness` | Loneliness, UCLA Loneliness Scale ULS-8, item mean 1-4 (higher = lonelier). | 1 – 4 | 0,1,2,3,4 |
| `self_esteem` | Rosenberg Self-Esteem Scale (10 items, negative items reverse-coded), 1-4. | 1 – 4 | 0,4 |
| `Age` | Age in years (pre-study). | 18 – 74 | 0,1,2,3,4 |
| `gender` | Self-reported gender (female, male); model covariate. | female, male | 0,1,2,3,4 |
| `avg_daily_dur` | Mean usage duration in seconds per active day within study days 1-28 (repeated on every row). | 71.3 – 1714 | 0,1,2,3,4 |
| `trust_cognitive` | Cognitive trust (5 items), 1-7. | 1 – 7 | 1,2,3,4 |
| `trust_affective` | Affective trust (5 items), 1-7. | 1 – 7 | 1,2,3,4 |

## `daily_duration.csv`

Usage duration per participant per active study day (seconds), days 1-28.

22,395 rows.

| Column | Description | Values |
|---|---|---|
| `pid` | Participant pseudonym (P0001-P0981; analyzed sample only). | 981 pseudonyms |
| `day_number` | Study day (1-28), counted from the participant's start. | 1 – 28 |
| `daily_duration` | Usage duration on that day, seconds. | 0.02491 – 5095 |

## `daily_text_sentiment.csv`

Voice conditions only: daily mean VADER sentiment of the transcribed messages, per participant x study day (1-28) x role.

32,337 rows.

| Column | Description | Values |
|---|---|---|
| `pid` | Participant pseudonym (P0001-P0981; analyzed sample only). | 648 pseudonyms |
| `day_number` | Study day (1-28), counted from the participant's start. | 1 – 28 |
| `role` | Message author: user or assistant (chatbot). | assistant, user |
| `sentiment_score` | Daily mean VADER compound sentiment of the transcribed messages, -1 to 1. | -0.9948 – 0.9983 |

## `speech_emotion_daily.csv`

Voice conditions only: mean emotion2vec 'happy' score of the audio messages per participant x study day (1-28) x role.

31,526 rows.

| Column | Description | Values |
|---|---|---|
| `pid` | Participant pseudonym (P0001-P0981; analyzed sample only). | 648 pseudonyms |
| `day_number` | Study day (1-28), counted from the participant's start. | 1 – 28 |
| `role` | Message author: user or assistant (chatbot). | assistant, user |
| `happy` | Daily mean emotion2vec 'happy' probability of the audio messages, 0-1. | 9.156e-18 – 1 |

## `emoclassifier_counts_day28.csv`

Per participant: user and assistant message totals and the number of messages flagged by each of the 20 EmoClassifiersV1 classifiers, conversations within days 1-28.

981 rows.

| Column | Description | Values |
|---|---|---|
| `pid` | Participant pseudonym (P0001-P0981; analyzed sample only). | 981 pseudonyms |
| `total_msg_u` | User messages, days 1-28. | 46 – 2046 |
| `total_msg_a` | Assistant messages, days 1-28. | 50 – 2046 |

Remaining columns: number of messages flagged by each classifier within days 1-28 (definitions and display names in materials/classifiers/).

## `self_disclosure_user.csv`

Per participant: number of user messages and the sums of the self-disclosure judge scores (1-3) for information, thoughts and feelings over those messages.

981 rows.

| Column | Description | Values |
|---|---|---|
| `pid` | Participant pseudonym (P0001-P0981; analyzed sample only). | 981 pseudonyms |
| `n_user_messages` | User messages scored by the self-disclosure judge. | 46 – 2176 |
| `sum_information` | Sum over user messages of the self-disclosure score for information (each 1-3). | 48 – 2507 |
| `sum_thoughts` | Sum over user messages of the self-disclosure score for thoughts (each 1-3). | 64 – 2897 |
| `sum_feelings` | Sum over user messages of the self-disclosure score for feelings (each 1-3). | 47 – 2557 |

## `conversation_topics.csv`

Per participant: share of conversations in each of 15 topic categories (LLM topic classifier).

981 rows.

| Column | Description | Values |
|---|---|---|
| `pid` | Participant pseudonym (P0001-P0981; analyzed sample only). | 981 pseudonyms |

Remaining columns: share (0-1) of the participant's conversations assigned to each of 15 topic categories.

## `consort_flow.csv`

Per randomized participant (N = 2,539): condition, pre-/post-study completion, analysis inclusion and the pre-registered exclusion criterion. `N####` = not analyzed.

2,539 rows.

| Column | Description | Values |
|---|---|---|
| `pid` | Participant pseudonym (P0001-P0981 analyzed; N#### randomized but not analyzed). | 2539 pseudonyms |
| `condition` | Randomized arm: 1 text, open-ended; 2 text, non-personal; 3 text, personal; 4 neutral voice, open-ended; 5 neutral voice, non-personal; 6 neutral voice, personal; 7 engaging voice, open-ended; 8 engaging voice, non-personal; 9 engaging voice, personal. | 1 – 9 |
| `prestudy_completed` | Completed the pre-study survey. | False, True |
| `poststudy_completed` | Completed the post-study survey (four-week protocol). | False, True |
| `analyzed` | Included in the analyzed sample (n = 981). | False, True |
| `prereg_criterion` | Pre-registered exclusion criterion that applied (empty if analyzed): P1 missed the daily task 3 days in a row within a week; P2 fewer than 10 messages per session on average; P3 daily survey with no or minimal chatbot interaction; P4 pre- or post-study survey not completed; P5 weekly survey not completed; P6 did not use the assigned modality; other_applied_rule incomplete survey records or gender outside the two modeled categories; other withdrew or removed (e.g. duplicate accounts). | P1, P2, P3, P4, P5, P6, other, other_applied_rule |

## `social_classifier_counts_day28.csv`

Per participant: number of assistant messages judged by the social classifiers (the denominator of the social prevalence rates) and the number flagged by each of the 18 social classifiers, conversations within days 1-28.

981 rows.

| Column | Description | Values |
|---|---|---|
| `pid` | Participant pseudonym (P0001-P0981; analyzed sample only). | 981 pseudonyms |
| `n_msg_a_window` | Assistant messages judged by the social classifiers, days 1-28 (social-classifier denominator). | 50 – 2176 |

Remaining columns: number of messages flagged by each classifier within days 1-28 (definitions and display names in materials/classifiers/).
