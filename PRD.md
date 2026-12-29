# Kawan Atlas

**Product requirements document · Android · v1.0 · 29 December 2026**  
Product owner Naufal Arya Maulana (Arya) · Working name pending clearance · Specification for implementation

> **A first step you can take today, alone or in good company.**  
> **Satu langkah hari ini, sendiri atau bersama.**

A beginner opens the app between classes. She learns that walking to the bus stop counts as physical activity. She can try a short walk by herself or find a free beginner group that meets on Saturday. She saves the plan privately. Next week she can help the group decide whether to add a morning session. Nobody on the map can see her, her meals or her medical reminders.

The test of this product is whether someone who felt unsure what to do can **explain one useful idea and take one manageable action**. Counting launches or time spent in the app would miss that outcome.

## How to use this document

This is a build specification. No clinical, legal, user testing, store approval or partner verification is represented as complete. Numbers labeled as targets are testable proposals. Examples use fictional people, hosts and events.

| Reader | Start here |
|---|---|
| Founder | [Product decisions](#1-product-decisions) · [Evidence and audience](#2-evidence-and-audience) · [Impact](#15-impact-and-launch) |
| Designer | [First session](#4-first-session) · [Community map](#5-community-map) · [Screens](#9-screens-and-interaction) |
| Health and AI team | [Education](#6-health-education) · [Private tools](#7-private-tracking-and-reminders) · [AI behavior](#8-ai-and-fallback-behavior) |
| Engineer | [Architecture](#10-architecture) · [Data and sync](#11-data-and-sync) · [Interfaces](#12-interfaces) · [Codex build plan](#17-codex-build-plan) |
| Safety or release lead | [Access](#3-access-and-eligibility) · [Health content](#6-health-education) · [Trust](#13-trust-and-operations) · [Release gates](#16-release-gates) |
| Tester | [Acceptance suite](#14-quality-and-acceptance) · [Decision log](#18-decision-log) · [Sources](#19-evidence-register) |

**Start building.** For an empty repository, use the [first Codex CLI prompt](#first-codex-cli-prompt) and the [five-step demonstration](#deterministic-demonstration-for-b03). The first build needs no paid infrastructure. Do not mistake the demo for a launchable health service.

## 1. Product decisions

### The promise

People should be able to learn, try something small, find company and return to a private routine without installing separate products or sharing their health history with a group. A person can open Kawan Atlas several times a day. Nothing penalizes them for taking a break.

**The differentiator is a community that can respond to local demand.** A vetted group posts a public activity. People save it privately or vote for a better time. The host sees a group preference only if enough adults participate. A confirmed new session appears on the map. The product can show whether a suggestion resulted in an actual activity.

| What Arya asked for | Product decision | Evidence needed to keep it |
|---|---|---|
| Broad health coverage and social impact | One home screen connects short lessons, private tools and local opportunities. Six topics share a content format. | A new user can learn and act without learning the app's structure. |
| Community with a map | Start with verified hosts, public venues, recurring sessions, private plans and a vote on the next session. | A host publishes a follow-up and a beginner can find it without GPS. |
| Ages 7+, worldwide | Design the public product for ages 7+ with a protected youth experience. Test the connected features with adults first. Expand by reviewed market and language. | Child-safety review, policy and language gates in sections 3 and 16. |
| Calorie tracking, exercise counting, medication reminders | Build all three adult tools. Manual tracking always works. Release camera counting per movement only after measurement. | Sections 7, 8 and 14. |
| Google account, local and cloud history | Require an account for adult membership and connected tools. Let everyone see a safe first lesson. Make adult cloud sync opt-in and selective. | Two-device and deletion tests. Under-18 users need no personal account in this release. |
| A helpful, proactive AI | Use on-device movement recognition and transparent local recommendations. No Gemini developer keys, general chatbot or remote health inference. | Clear benefit over manual entry, no camera uploads and safe fallbacks. |
| Low expense, high ambition, no hard date | Start with synthetic fixtures at zero service cost. Spend only after a measured bottleneck or safety need. No ads or consumer paywall in the pilot. | A cost model, staffing plan and phase exit tests. |
| Make it work first | Android first on midrange phones. Maintain portable domain logic for later web and Windows clients. Polish follows complete, tested workflows. | No feature is counted as done with only its happy-path UI. |

### Release boundaries

| Stage | People and delivery | Required outcome |
|---|---|---|
| **D — local demonstration** | One developer using emulators and real test phones. Synthetic data, no cloud credentials. | Complete lesson → local plan → completion and map → saved activity → cancellation. Demonstrate the youth boundary. |
| **C — closed pilot** | Consenting adults in one Jakarta district, Indonesian and English. A separate supervised usability protocol precedes any work with minors. | Verified public events, voting, correction, real reporting, adult account and selected sync. Exercise, food and reminder tools work offline. No public listing with unreviewed content. |
| **R — first public release** | One mixed-audience Flutter app in the approved pilot territory, subject to all release gates. Ages 7+ get meaningful content. | Full core paths in both languages, protected youth mode, adult map, private tools, local help, tested sync, accessible support and sustainable operations. |
| **G — expansion** | Additional cities and the remaining eight languages in reviewed cohorts. Web and Windows follow evidence of demand. | Repeatable launch checklist, regional evidence, community quality and measured cost per useful outcome. |

D and C are milestones toward a complete release. No deadline overrides a safety gate. Hold an unvalidated optional camera mode behind a flag. An unstaffed live map, unsafe youth path or unreliable deletion blocks public launch.

**Outside the first release** are medical diagnosis, individualized treatment, medication or supplement sales, dose decisions, symptom triage, clinical research, skin-image analysis, dietary prescriptions, public user profiles, stranger chat, private meetups, live tracking, open posting, global leaderboards, AI-generated health answers, cash rewards and health-data advertising. Exclude wearables, Health Connect, routes and third-party fitness imports until a specific user benefit and consent design justify them.

## 2. Evidence and audience

### Why test this

WHO estimated that 31% of adults worldwide fell short of recommended physical activity levels in 2022. That describes a public health need. The size of the audience willing to use this product is unknown. [E1]

| Existing product | What its published experience demonstrates | Question for Kawan Atlas |
|---|---|---|
| Strava [E2] | People can discover clubs by location and sport. | Can a first-timer find a suitable public activity without already identifying as an athlete? |
| MyFitnessPal [E3] | A searchable food diary supports quick repeat logging. | Can someone record a meal with meaningful source information and no pressure to pursue a weight goal? |
| Medisafe [E4] | Medication schedules and records justify a dedicated workflow. | Can an adult tell whether a reminder fired and whether they actually recorded a dose? |
| Finch [E5] | Structured encouragement offers a small social interaction. | Can a person influence a local group's next activity without opening a profile or chat? |

These comparisons establish familiar workflows. They do not prove a market gap. The bet is that **a trusted, beginner-friendly next step** connects these needs better than a dashboard full of disconnected trackers.

### Who to serve first

| Illustrative user | Job and constraint | Observable success |
|---|---|---|
| Rani, 20, new to exercise | “I have ten minutes and don't know where to start.” She is uncomfortable sharing her location. | Finds a no-cost activity with a clear pace, entrance and solo alternative. |
| Dani, 34, rotating shifts | “I need to remember what I already did.” Connectivity is intermittent and his phone is shared. | Checks a private log offline, sees whether reminders work and avoids duplicate entries. |
| Mira, 15 | “I have a question about stress and want a trustworthy place to read.” | Reads an age-appropriate card and finds a safe way to ask for help, without a public trace. |
| Jo, 8, with a caregiver | “What can we do together after school?” | Chooses a short movement game and explains the idea in their own words. |
| Ayu, adult volunteer host | “People ask for another time, but I don't know which one to offer.” | Receives a safe group signal, confirms the venue and publishes a new session without seeing participants' histories. |

### Discovery before expansion

Recruit 12 adults across different budgets, abilities and schedules, four organizers and four caregivers. Include people who avoid fitness apps. Conduct separate, age-appropriate testing with consent, assent and a safeguarding lead only after review. No interviews have been conducted for this brief. These are recruitment targets.

1. Ask about the last real attempt to become more active and what stopped it. Do not request diagnoses.
2. Give the same task with a map and a list in alternating order. Observe whether people find the price, accessibility, organizer, meeting point and cancellation state.
3. Ask what a host can see after a save and after a vote. If anyone believes a private record is public or a save reserves a seat, revise that screen.
4. Ask hosts to run a dry cancellation and choose a follow-up time. If they cannot reliably maintain listings, reduce geographic coverage before adding hosts.
5. Record consented task outcomes and barriers. Separate usability research from any future study of health outcomes.

## 3. Access and eligibility

The age check decides which experience can open. A separate check protects all connected adult capabilities.

```mermaid
flowchart TD
    A[Local age screen] --> B{Eligible path}
    B -->|Under 7 or uncertain| C[Caregiver information and help]
    B -->|7 to 17| D["Age-appropriate offline activities"]
    B -->|Adult| E[Bundled starter lesson]
    E --> F{"Wants connected tools?"}
    F -->|No| G[Try a solo activity]
    F -->|Yes| H{"Adult assurance and sign-in"}
    H -->|Confirmed| I[Private tools and activity map]
    H -->|Cancelled or unverified| G
    I -->|Switch to family| J[Lock vault and stop sync]
    J --> A
```

**ACC-01 · Start offline.** The first launch loads only bundled assets, a neutral language selector, privacy summary and age screen. No auth initialization, account lookup, remote flags, telemetry, third-party fonts, push token, IP-based geolocation, identifiers or network calls before routing. Turn off SDK autostart in the merged manifest. If eligibility is missing or uncertain, show only the safe welcome and help pages.

**ACC-02 · Ask neutrally.** Ask for the minimum local age input the market requires. Do not highlight the age that unlocks a feature. For a prototype, derive the band from a locally entered birth date, discard the date immediately and retain only the necessary local band. Do not calculate exact age on a server. A self-declared date and a Google login are insufficient proof for connected adult access. Before real access, configure approved, proportionate age assurance for that territory. The age-assurance record contains only the verified adult result, an opaque provider reference, policy version and expiry. No identity images. No production test bypass.

**ACC-03 · Separate experiences.** Minimum intended age is seven. Region-specific controls can further reduce access. The bands below are product decisions, separate from the Play content rating and regulatory age groupings. [P3] · [L1] · [L2]

| Capability | Under 7 or unresolved | 7–9 and 10–12 | 13–15 and 16–17 | Eligible adult 18+ |
|---|---|---|---|---|
| First screen | Caregiver information and help | Co-use welcome, read-aloud-ready text, age-reviewed learning | Independent reading, approved help and activities | Public lesson preview, then account creation |
| Private routine | None | Session-only play and reflection, no history | Session-only activity and reflection, no durable diary | Encrypted local records and optional selected sync |
| Community | None | Family activity cards with no address or event link | Curated ideas for activities with trusted people, no live listings | Vetted public events, polls and reports |
| Exercise | None | Playful movement choices, no targets | Self-paced movement, no camera or ranking | Manual sets, optional tested camera modes |
| Nutrition | None | Food literacy only | Food literacy only | Optional calories, quantities and history |
| Medicines, skin, mental health, substance use | Help only | Age-reviewed basics, talk to a trusted adult | Reviewed educational paths and help, no diagnostic output | Full education, help and personal medication reminders |
| Sign-in, cloud, notifications, permissions | None | None | None | Explicit, purpose-specific, revocable |
| AI and profiling | None | None | None | Local pose model and explicit preferences only |

**ACC-04 · Shared devices.** A visible “Switch to family mode” locks the adult vault, stops the camera, clears navigation, snapshots and pending screen state, and replaces the task root. Cancel in-flight adult requests, stop token refresh and suspend background sync, retries and analytics before opening the family shell. Discard late responses without rendering them. Adult work resumes only after authenticated return. Reopening adult data requires appropriate local authentication and a valid adult session. Tapping a prior adult notification opens a neutral lock screen. Scheduled adult alerts remain generic. Unverified changes to a band cannot expose an existing profile. No automatic conversion or data migration when a user turns 18.

**ACC-05 · Accounts.** After an adult requests membership and passes the approved age check, offer Google sign-in with minimal identity scopes. Bind a short-lived verification receipt to that sign-in attempt and redeem it once on the server. Never request an identity document in the app. Add a reviewed non-Google option before entering a market where that route is unavailable. Never request Cloud management, contacts, precise location or broad media access. Explain private storage separately from the agreement to join. Accepting terms does not enable analytics, sync or notifications. A cancelled login leaves the lesson accessible. Verification failure offers retry and support without changing age input to get access.

**ACC-06 · Enforce twice.** UI hides disconnected features and the server checks authorization on every protected request. Revocation, expiry, unsupported territory and missing policy version deny the affected remote operation. While offline, an already-enrolled adult with a local unlock can access their own local records and alarms. If adult eligibility has expired, allow only protected record access, export, deletion and existing reminder management until reverified. Do not unlock new social access offline.

**Family release rule.** Review whether even the local youth experience needs caregiver authorization, additional safeguards or a different delivery method in each jurisdiction. Require the applicable verified caregiver action before the relevant processing. If the approved flow is unavailable, hold that rollout. Child safety cannot depend on an optional setting, a hidden tab or a checkbox. Do not market a closed adult pilot to children.

## 4. First session

### The first minute

The clock starts at a cold launch. Offer one understandable lesson before sign-in. Use the times below to test the UX. Never force a timed decision. The language and age screen must remain accessible indefinitely.

| Elapsed | What the person sees | What the app does |
|---|---|---|
| 0–15 seconds | Language, neutral eligibility and a short data explanation | Load a safe bundled path. Do not ask for GPS or camera. |
| 15–30 seconds | “What would help today?” with Move, Understand a habit, Feel calmer and Browse | One tap selects a reviewed card. The choice remains in session memory unless an eligible adult saves it later. |
| 30–45 seconds | One fact, one illustration or example, a source and one comprehension question | Explain either answer immediately. No points or forced quiz. |
| 45–60 seconds | “Try it now”, “Learn more”, and an eligible adult option to find a group | Offer an immediate activity. Explain any account requirement before the tap. |
| After first value | Adults can create an account to keep a plan or open live community features. | Carry the chosen card ID in memory through authentication, then ask before saving. Never transmit the pre-login choice. |

### Walkthrough A — a beginner in Jakarta

These are draft strings for user testing. A health editor and native reviewer must approve production text. The educational basis is WHO's description of everyday physical activity. [H1]

| Element | Bahasa Indonesia | English |
|---|---|---|
| Title | Jalan ke halte juga termasuk gerak aktif. | Walking to the bus stop counts, too. |
| One idea | Aktivitas fisik bisa jadi bagian dari perjalanan sehari-hari. | Physical activity can be part of getting from place to place. |
| Question | Harus ke tempat olahraga dulu supaya gerak kita dihitung? | Do you have to go to a gym for movement to count? |
| Answer | Tidak. Berjalan atau menggunakan kursi roda untuk bepergian juga termasuk aktivitas fisik. | No. Walking or wheeling to get somewhere counts as physical activity. |
| Actions | Coba sendiri · Cari kegiatan bersama | Try it on my own · Find a group |
| Save confirmation | Tersimpan untukmu. Penyelenggara tidak melihat namamu. | Saved privately. The organizer cannot see your name. |

Rani signs in, chooses her area manually, filters to free beginner events and opens **Saturday Easy Loop**. The fictional card says “Saturday, 07.00–07.30 WIB · East Gate · Public park · Easy pace · Seating available · Step-free access unconfirmed.” She picks **Save plan**. A volunteer later cancels. On the next successful refresh the app removes the event reminder, keeps the cancellation visible and offers the solo activity. It never marks her as having attended.

### Walkthrough B — an eight-year-old with a caregiver

Jo chooses a safe movement card. They find three ways to move together in the room, including a seated option. Jo taps a picture that answers “Which one counts as movement?” All shown forms of movement qualify. The explanation is positive. Closing the session removes the responses. No account prompt, location, calorie goal, adult-event deep link or public contribution appears.

### Walkthrough C — a return visit

Dani opens Today while offline. A generic reminder is due. After unlocking, he sees the scheduled time and “No entry yet.” He can record a status or leave without picking one. His other device cannot trigger the same reminder automatically. Later, a short practice set can be logged manually even if the camera is unavailable. A pending sync badge describes exactly which records are waiting.

### Returning home screen rules

Show at most one time-sensitive notice, one chosen action and one optional discovery card above the tools. Changed or cancelled plans take priority over discovery. Reminder notices never state a medicine name on a locked screen. A quiet day shows “Take a break” and “Choose something new.” Never imply that a low score, missed activity or ignored prompt means a person is unhealthy.

## 5. Community map

### What makes it a community

The smallest useful unit is a **recurring public activity with a responsible host**. An adult can save it, influence its next time and privately reflect afterward. A host can adjust a real schedule. A member never needs a follower, public check-in or visible health goal.

**MAP-01 · Choose an area.** Search a shipped list of city and district names and aliases. No GPS, Wi-Fi inference, background tracking, continuous location, saved home address or “nearby people.” The pilot requests a city catalog and applies district filters locally. The user can clear the selection. Explain that the catalog server receives the requested city and normal network metadata. Never infer the user's whereabouts from the last city viewed.

**MAP-02 · Browse.** Open on the last chosen map or list tab with identical results. Cluster nearby venue pins, show one sheet for multiple events at a venue and preserve filter state while switching views. Filters include date, free entry, beginner-friendly, seated options, step-free access, language, type and time of day. Accessibility values are yes, no or unknown. An affirmative filter excludes unknowns. Sort by next confirmed start, then host and stable ID. Omit user-distance labels because the app has no GPS fix. No ads or paid ordering.

**MAP-03 · Know before going.** Every published card requires a named host organization, verification date, public meeting point, venue timezone, start and end, cost, eligibility, language, pace, access notes, capacity policy, weather plan, status and last confirmation time. Display host status as “Organizer identity checked” with its scope and date. It confers no medical endorsement or guarantee of physical safety. Only free, public, walk-in activities enter the pilot. Exclude homes, schools used as youth gathering points, health-sensitive meeting sites, unstaffed one-to-one meetings and events selling treatments.

**MAP-04 · Save privately.** “Save plan” writes a local record and optionally enables a generic reminder. It reserves no seat and sends no attendee information. Let adults opt into a local post-event question, “Did you try this?” with Yes, No and Prefer not to say. Do not derive attendance from GPS, map taps, notification receipt, time or absence. Never show named attendees, popularity heatmaps or a person's activity trail.

**MAP-05 · Decide together.** A verified organizer and reviewer approve two or three feasible time slots for a recurring series. Only an eligible adult may cast one ballot per poll. They may change or withdraw it before closing. Explain that a vote discloses the chosen option to the service. It is separate from a private save. Do not request a reason.

- No live counts or breakdowns. After close, publish a leading slot only if at least **10 distinct eligible adults** voted, at least **5** selected that slot and the lead is unique. Otherwise show “The host will choose the next time.” No subgroup filters, exact turnout, voter list or minority results.
- Example A has 12 votes split 7–5. Show the leading slot. Example B has 9 votes split 8–1. Suppress the result. Example C has 10 votes split 5–5. The host chooses.
- A vote never books or creates an event. The host confirms the next occurrence, a reviewer approves it, then the app links the poll to the actual event. An alternate slot needs a short approved reason. Close without an event after seven days and explain the outcome.
- No promotional notification by default. On returning, a member can see “You helped choose Saturday morning” only from a locally retained participation receipt and a confirmed matching event. Other people see the same event without that label.

**MAP-06 · Freshness.** Require a host confirmation within 72 hours before start. Mark earlier listings as planned. At 24 hours before start, suppress unconfirmed events from discovery and label saved versions “Unconfirmed.” Recheck saved occurrences from the city catalog on open, resume and manual refresh. Do not upload a list of saved IDs or poll a separate event URL for every save. During active use refresh a near-term plan at most once every 15 minutes. A change of time, access, meeting point or venue requires another user confirmation before rescheduling a reminder.

| Condition | Exact behavior |
|---|---|
| Live and unchanged | Show status, local time, venue time if different and last checked timestamp. |
| Offline with cache | Show the last downloaded card with “Offline. Check again before leaving.” Do not present cached events as currently verified. |
| Over six hours since successful refresh or the clock is suspect | Hide stale entries from suggested activities. A saved card shows an explicit warning and a recheck action. Any scheduled alert asks only to recheck status. |
| Cancelled or suspended | Remove from listings, mark saved plan unavailable on refresh, cancel alerts and remove directions. A withdrawal for safety also removes cached venue detail. |
| No events, no city coverage, no basemap or no network | Distinguish these states. Offer clear filters, the accessible list when possible, a verified later date or a solo alternative. No invented activity. |
| Host cannot be contacted or safety service unavailable | Freeze publication. Do not accept new polls or indicate that a report was delivered without a receipt. Provide an independent support channel. |

**MAP-07 · Community operator.** Provide a small authenticated browser console as part of the product, ahead of a consumer web client. A human verifies organizational identity, a publicly verifiable contact channel, authority to run the activity, venue authorization, accessibility claims and cancellation contact. Record the date, reviewer, outcome and reference to the check. Do not retain copies of identity documents. Recheck every 90 days and on a material change. No public self-service publishing.

| Actor | May do | Cannot do |
|---|---|---|
| Host | Propose schedules and polls for its own series, reconfirm or immediately cancel, read released group outcomes | Approve own changes, export voters, contact members or see private records |
| Reviewer | Validate public facts, approve or decline a revision, take down an event with a reason | View health records, edit votes or approve own submission |
| Safety lead | Triage restricted reports, suspend hosts, initiate incident procedures and handle appeals | Browse user journals or casually inspect identity data |
| Member | Save, vote, withdraw, hide, block or report an event or organizer | Publish arbitrary pins, post public text, direct-message or locate another member |

**MAP-08 · State transitions.** Draft → submitted → approved → published → ended. Declined revisions return to draft. Publishing requires a current host check, active territory, approved venue and reviewer distinct from the submitter. Cancellation and suspension take effect server-side immediately. A cancelled occurrence cannot be silently restored. A replacement needs a new ID. A suspended host loses publishing and all active occurrences in one transaction. Changes retain a reasoned audit history.

**MAP-09 · Pilot density.** Before promoting a district, target three independent verified hosts, six upcoming free activities over the next 14 days, two distinct time bands and at least one activity with confirmed accessible entry. If the floor fails, show the available confirmed options honestly, prioritize solo activities and pause acquisition there. An app shell with a map of test pins fails the gate.

## 6. Health education

**EDU-01 · A lesson has one point.** Each card has a question in ordinary language, a short answer, one feasible action, a source, review date, audience band, locale, optional illustration with alt text, and a “Something looks wrong” route for adults. Use one idea per screen. Keep core text under about 80 English words, adapted by reading level rather than literal length. A correct or incorrect response leads to an explanation. Comprehension questions are optional.

| Track | Example lesson and follow-through | Explicit boundary |
|---|---|---|
| Movement [H1] | Recognize walking, wheeling or play as movement. Try a solo activity or view an eligible group. | No fitness diagnosis, injury clearance, form certification or universal intensity prescription. |
| Food [H2] | Understand a serving versus 100 g. Adults can compare a package label with an entry. | No child calorie targets, deficit prompts, weight-loss races or moral ranking of food. |
| Medication literacy [H3] | Find the directions on a label and prepare a question for a pharmacist. Adults may schedule an existing instruction. | No recommendations, pill identification, interaction checking, missed-dose instructions, sales or dose calculation. |
| Mental wellbeing [H4] | Identify a trusted person to speak with and choose a private, low-pressure activity. | No psychological score, diagnosis, crisis prediction, therapy simulation, public distress badge or automated reporting. |
| Skin basics [H5] | Understand a simple care routine and how to ask a professional a question. | No selfie analysis, severity score, prescription, skin-tone ranking or before/after contest. |
| Substance use and recovery [H6] | Learn non-stigmatizing language and how to find qualified support. | No detox or taper plan, withdrawal self-treatment, sourcing instructions, shame-based relapse counters or sensitive map pins. |

**EDU-02 · Minimum catalog for R.** Each pilot language needs 24 adult cards, four per track. Add 12 cards adapted separately for younger children and 12 for teens, at least two per track, subject to suitability review. Across two languages that is **96 reviewed versions**. Add reading variants when required by an age sub-band. If a card is inappropriate for a younger group, substitute another on that topic. Never substitute an adult page. Keep safety, help and the first lesson available offline.

**EDU-03 · Review workflow.** Draft → source check → relevant qualified reviewer → age and safeguarding review → native-language review → publish. Record the source URL and date, allowed use, named internal sign-offs, revision, territory and expiry. A pharmacist reviews medication copy. A qualified mental health or addiction reviewer checks those paths. A pediatric reviewer approves youth adaptations. Machine translations may prepare drafts only. Review sensitive material every 90 days and general lessons every 180 days, sooner after a credible correction or source change. These are proposed operating limits.

**EDU-04 · Safe withdrawal.** Use a versioned manifest with validity dates, minimum app version and withdrawn IDs. Validate the whole pack before replacing the previous compatible one. Never resurrect a withdrawn lesson from cache. Hide expired actionable material and show evergreen navigation or help. Offline youth packs update with reviewed app releases. There is no claim of instantaneous offline recall. Keep crisis navigation independent of recommendations and content expiry.

**EDU-05 · Help is always reachable.** Provide “Get help now” from every screen without login or tracking. Open a reviewed, bundled page with a manual country selector, trusted-adult option and a clear instruction to contact local emergency services if in immediate danger. Display only country-specific resources verified by a responsible local reviewer, with availability, language and last checked date. If a resource is absent or stale, use reviewed generic guidance. No guessed numbers, automatic calls, inferred crisis classification or transmission of location. An app report is never a route to emergency care.

## 7. Private tracking and reminders

### Food and calories

**FOOD-01 · Small, traceable catalog.** Adults may enable calories or keep a quantity-only diary. Search local names and aliases, recent entries and favorites. For catalog foods show preparation state, source, base unit, portion conversion and whether the value is estimated. Start with 100 verified common foods per pilot catalog, including at least 30 familiar Indonesian ingredients or preparations. Document license, provenance and review. USDA FoodData Central supplies a potential reusable subset [H2]. Obtain permission for other datasets. Do not invent a match for a local dish.

**FOOD-02 · Entry contract.** Pick a meal and local date, then grams, a verified serving or a custom amount from a package. Keep user-defined foods private. For per-100 g records, compute `kcal = kcal_per_100g × grams / 100`. For a label, multiply the declared energy per serving by the confirmed portion count. Never silently convert volume to mass. Use fixed decimal arithmetic, retain the unrounded value and round the displayed daily total once. Preserve the original snapshot when a source changes.

- Synthetic example. A record of 130 kcal per 100 g at 150 g yields 195 kcal. Two servings at 82.4 kcal each bring the unrounded total to 359.8 kcal, displayed as 360 kcal.
- Reject a negative, zero or invalid quantity. Unknown energy is “Unknown,” never zero. A known zero is allowed. Mixed totals read “360 kcal recorded · 1 item without energy data.”
- A repeated tap creates one entry. A deliberately repeated meal uses a new ID. Edit, undo and delete recalculate the selected day. Changing time zones preserves the original meal's calendar date.
- No inferred dietary need, negative remaining balance, exercise-to-food compensation or prompts based on intake. A user can hide all numbers immediately. A teen cannot expose the adult tool by changing the unit, opening a link or restoring a screen.

### Workout recording

**MOVE-01 · Core path.** Pick push-ups, squats, jumps or an unscored movement session. Choose manual or camera when eligible. Manual sets use large plus/minus buttons, direct integer entry, pause and correction. Record start, active duration, movement, set number, confirmed count and method. Reps cannot be negative. A zero-count abandoned set is discarded after confirmation. An interrupted draft is recoverable and excluded from totals until confirmed. No training prescriptions or competitions.

**MOVE-02 · Variants.** Start with a standard push-up, a bodyweight squat and a two-foot vertical jump as separate movement definitions. Do not infer jump height or ground impact. Alternative movements, seated activity and adapted forms can be logged manually by name or duration without calling the session invalid. Never use repetitions to estimate calories burned in R.

**MOVE-03 · History.** Group confirmed sets by local date and movement, preserve the original version of the counting logic and show whether the count was edited. No upload of rejected frames, confidence vectors or individual joint angles. A summary can display “You recorded two sessions this week.” Never imply a medical improvement.

### Medication reminders

**MED-01 · Scope.** An adult enters a private label and the timing already provided by their clinician, pharmacist or medicine label. Support a one-off reminder or selected weekdays at specified wall-clock times, a start date, an optional end date and an explicit schedule timezone. Preview the next three occurrences when possible. Do not infer an interval, interpret prescription photos, advise a dose, infer treatment from history or automatically change an existing schedule.

**MED-02 · Reliable state.** Use an opaque schedule ID, revision and occurrence ID. Separate delivery state from the user's record. A notification firing is not evidence of taking medicine.

| Record | Allowed states and transitions |
|---|---|
| Schedule | Draft → active ↔ paused → archived. Edit creates a new revision and cancels obsolete future alarms. Retain confirmed history until deletion. |
| Alert | Planned → scheduled, blocked or scheduling failed. On callback record only what is observable, such as “Alert posted.” A snooze references the same occurrence. |
| User record | Unrecorded → taken, skipped or unsure, by explicit user action after unlock. Allow correction. Keep the scheduled time and actual entry time distinct. |

**MED-03 · Reminders are a convenience.** Explain before enabling that Android may delay or suppress alerts and that users should keep an independent method for time-critical medicines. Use an inexact local Android alarm with an opaque payload. Keep only scheduling metadata needed to fire a generic alert outside the unlocked vault. A callback must not require a background login or read a medication name. Request notifications in context on Android 13+. Do not rely on background cloud jobs, request unrestricted exact-alarm permissions or promise exact timing. Provide a test notification, channel health status, in-app due list, setting shortcut and an explicit “Alerts off” state. “Snooze alert” moves a notification only. [T1] · [T2]

**MED-04 · Safe wording.** Lock screen reads “You have a private reminder.” Opening requires unlock. An unanswered occurrence stays “No entry recorded.” For uncertainty, offer “Check the instructions you were given or ask a pharmacist or clinician.” Never imply that the person should take another dose. No generative text, automatic adherence labels or congratulatory dose streaks.

**MED-05 · Time and device failures.**

- Anchor to the selected IANA timezone. Travel shows both times and a prompt to review, preserving the original schedule until explicitly edited. Never silently reinterpret the medicine schedule.
- A nonexistent wall time or repeated DST hour needs a clearly labeled timing review. Show a single neutral review alert for the affected occurrence. Do not create two medication entries, silently choose a substitute dosing time or shift the whole schedule.
- Reconcile pending alarms on schedule changes, boot after unlock, clock change, timezone change, app replacement, resume and notification permission changes. For an elapsed time, show unresolved history in-app without a burst of catch-up alerts. Distinguish a denied permission, muted channel, force-stop and a missing callback where observable. Do not claim the app can detect every failure.
- Keep medication schedules and logs on the adult's selected phone in R. The new-device screen explains “Reminders stay on the phone where you set them up.” It cannot infer whether another phone has a schedule. No automatic import or duplicate scheduling through cloud sync. Sign-out warns and offers cancellation of the sign-out before removing local reminders. Account deletion, explicit schedule removal or local wipe cancels pending alarms.

## 8. AI and fallback behavior

### Use machine learning where it removes effort

| Capability | Decision for R | When unavailable |
|---|---|---|
| Count movements | CameraX and MediaPipe Pose Landmarker on Android with a bundled, licensed model and local movement rules [T3] · [T4] | Manual counter with the last confirmed total |
| Choose the next lesson | A local rule using a chosen interest, explicit accessibility preferences and recent completed card IDs | Browse the approved catalog |
| Understand text | Local matching of vetted topics, food names and event filters | Show examples or a category picker |
| Proactive help | Local reminders the adult enables, quiet hours and a daily limit for nonessential suggestions | Today card only |
| Photos, audio, video files, PDFs and free-form health chat | No ingestion for R. The camera stream is ephemeral and limited to movement counting. | Guided forms, local content and human support routes |

**AI-01 · Model boundary.** Exclude the Gemini Developer API and BYOK from this mixed-age product. Google's additional terms restrict applications directed at or likely to be used by people under 18, and unpaid services carry sensitive-data restrictions [P8]. An adult switch in a 7+ app is not a sound basis for an exception. Do not solicit provider keys, automate user Cloud projects or send health records to a remote model. The local pose engine needs no generative model, AI Studio setup or multi-gigabyte language download.

**AI-02 · Transparent personalization.** If enabled, use only selected topics, preferred time, accessibility filters, language and recent completion IDs on this device. First exclude wrong-age, wrong-language, expired and dismissed cards. Rank explicit matches ahead of general content. Break ties by least recent completion and stable card ID. A “Why this?” sheet names the relevant preference and lets the user change or forget it. Never learn from medication names, calorie totals, reports, inferred conditions or map history. Suggestions default off, at most one per day, with quiet hours initially 21:00–08:00 local. A change in suggestion settings never alters medication alerts.

**Example.** An adult selects “Move · indoors · seated · 5 minutes.” The approved catalog contains a matching short card. Show its reviewed title and “Because you chose seated activities.” If nothing matches, offer a broader search. Never generate an exercise or pretend to understand a condition. No general chat box creates an expectation of receiving medical advice.

### Camera counting specification

**AI-03 · Consent and framing.** Explain local processing and show the manual option before requesting camera access. Use a visible foreground preview, framing guide, countdown, pause and stop. Request no microphone. If permission is denied, immediately enter manual mode. On background, screen lock, mode switch or stop, release camera resources and clear transient frames and landmarks. Never write frames, screenshots or biometric templates to disk, analytics, the cloud or support tickets.

**AI-04 · Counting logic.** Local native code sends only session states and integers to Flutter. Process the latest available frame, drop stale frames and close image buffers on all paths. Require one visible subject, a stable camera and sufficient visibility of relevant joints. Keep the previously confirmed count across an interruption. Reset an incomplete cycle after a tracking gap, multiple people or a camera movement. Require a fresh start pose. Test orientation and a mirrored preview.

| Movement | One count requires a complete cycle | Do not count |
|---|---|---|
| Push-up | In the selected side view, stable upper position → elbow and shoulder descent → return to the calibrated upper position | Setup motion, a held position, partial return, lost wrists or elbows |
| Squat | Stable standing baseline → knee and hip flexion with lower hips → stable return to baseline | Camera tilt, sitting still or an incomplete return |
| Vertical jump | Stationary full-body baseline with visible feet → both feet rise with body displacement → controlled return to the baseline region | A step, toe rise, phone shake, lost feet or uncertain landing |

Use separate entry and exit thresholds, confidence checks and minimum stable durations. Tune them on consented adult examples with a held-out test set. Version changes per movement. No inference about exercise safety or technique. Display “Estimated count · check before saving.” If the camera repeatedly fails, offer manual immediately, preserving the draft. If a movement misses the quality gate, disable only its camera option.

**AI-05 · Future experiments.** Evaluate a small local retrieval model only if users struggle to find reviewed material. Measure task completion against plain search, device heat, language coverage, disclosure and download size. Keep answers limited to approved passages. A generative product would require a new safety and terms review, in-app output reporting where required [P9], a representative multilingual evaluation and a documented shutdown path. No waiting screen should block a core task for five minutes.

## 9. Screens and interaction

### Navigation

The adult app has five destinations in reading order. **Today · Map · Track · Learn · Me.** Show labels with icons and preserve each tab's scroll state within a session. “Get help now” remains in the header. A youth session uses a separate shell with **Learn · Try together · Help** and a clear exit. It must not construct adult tabs underneath an overlay.

| Screen and route | Primary task | Required alternate state |
|---|---|---|
| Welcome `/start` | Select language, review privacy and enter neutral eligibility | Missing, unsupported and uncertain age stay in the safe flow |
| Starter card `/first` | Read, answer, try | Offline bundled example and “Skip question” |
| Membership `/connect` | Explain account purpose, confirm adult eligibility, sign in, accept policies | Denial, cancellation, unavailable provider and date mismatch |
| Today `/today` | Resume today's chosen activity or check a private reminder | First day, offline, no actions, changes to plans |
| Discover `/map` | Select area, filters, map or list | No matches, unavailable city, stale, missing tiles |
| Activity `/events/:id` | Check time, cost and access, save, hide or report | Changed, withdrawn, cancelled, expired, blocked host |
| Organizer `/hosts/:id` | Read verified scope, recurring sessions and next-time poll | Pending, closed, suppressed result, suspended |
| My plans `/plans` | Review private saves, opt into updates or mark an activity tried | No saves, unavailable event, offline uncertainty |
| Track `/track` | Choose food, exercise or reminders | Hidden calorie feature remains hidden |
| Food `/food` | Search, confirm units, save, edit and inspect totals | Custom dish, unknown energy, deletion undo |
| Session `/move` | Pick movement, count, pause, correct and save | Camera denied, poor framing, low battery, interruption |
| Reminders `/reminders` | Review alerts, create a schedule, view occurrences | No permission, travel, clock change or disputed status |
| Library `/learn` | Choose track, open card, view source and next step | No local match, expired material, withdrawal |
| Help `/help` | Find a reviewed resource or immediate safety information | Unknown country, unavailable resource, offline |
| Report `/report` | Report content, event or host, then obtain receipt | Offline, pending, delivered, follow-up and appeal |
| Me `/me` | Account, language, accessibility, confirmation history, privacy | Locked profile, session expired, pending deletion |
| Data controls `/privacy` | Inspect sync scope, export, erase, revoke access or delete account | Conflicts, offline changes, loss of local-only data |
| Family `/family` | Read or try a session-only activity with a trusted person | Shared-device switch, exit and help |
| Operator console | Approve, schedule, check reports, revoke and audit | Access denied, stale revision and incident freeze |

Navigation middleware validates both eligibility and entity access on every deep link, notification and restored route. Resolve opaque IDs only after authorization. Keep names, medication labels, search terms and selected topics out of URLs. After a mode change clear navigation stacks, drafts, saved route arguments and screenshots from the previous mode.

### Visual direction

Aim for the feel of a calm, futuristic field guide. Build a distinctive map marker from an open ring around a path. Repeat the ring in session countdowns and completion feedback. Rely on a strong typographic hierarchy and legible map labels. Avoid diagnostic-looking gauges, health scores, body ideals and decorative surveillance cues.

| Element | Light | Dark | Interaction intent |
|---|---|---|---|
| Background / surface | `#F5F9FA` / `#FFFFFF` | `#091820` / `#102933` | High legibility outdoors and in low light |
| Primary text | `#102630` | `#ECF7F9` | Plain language and short paragraphs |
| Action | `#006B63` on light | `#69E3C9` on dark | One primary action per screen, use inverse text on a filled button |
| Attention | `#894700` | `#FFCA7A` | Clock icon plus explanation when stale |
| Critical | `#A62035` | `#FFACB8` | Stop icon, clear verb and next action |

- Use a 4 dp spacing grid, at least 48 dp touch targets, 16 sp default body text, scalable labels, accessible focus order, TalkBack announcements for status changes and a full list alternative to the map.
- Verify actual text pairs at 4.5∶1 for normal text and 3∶1 for large text and active controls. Test at 200% font scaling, 320 dp width, landscape and increased contrast. Use WCAG 2.2 AA as a reference [T5].
- Keep motion around 150–220 ms for state changes. Respect reduced motion. No auto-playing sounds. Count feedback and haptics are optional. Never announce sensitive information without an intentional accessibility action.

### Languages and territories

Use first- plus second-language speaker estimates as a planning approximation. The 2026 tables consulted put Indonesian and Urdu inside the first ten [E6] · [E7]. A spoken language ranking does not specify a written script, legal market, translation quality or partner coverage.

| Language | Flutter locale target | Delivery and validation |
|---|---|---|
| Bahasa Indonesia | `id-ID` | Pilot. Test everyday terms, decimal commas and Indonesian food names. |
| English | `en` | Pilot. Plain international wording. |
| Mandarin Chinese | `zh-Hans` | Expansion. Start with Simplified Chinese. Test line breaks and regional terminology. |
| Hindi | `hi-IN` | Expansion. Check Devanagari shaping and mixed numerals. |
| Spanish | `es` | Expansion. Review vocabulary by launch territory. |
| Modern Standard Arabic | `ar` | Expansion. Mirror shell and reading order. Keep geographic orientation. |
| French | `fr` | Expansion. Check expanded labels and regional resource links. |
| Bengali | `bn` | Expansion. Test conjuncts, digits and units. |
| Portuguese | `pt-BR` | Expansion. Brazil first, then region-specific review. |
| Urdu | `ur` | Expansion. Right-to-left text and line height tested on real devices. |

Use Flutter localization resources and generated translations, ICU pluralization, fonts with verified glyph coverage and locale-aware numbers, dates and units [T6]. Keep country, language, measurement preference and event timezone independent. A person reading English in Jakarta gets Jakarta resources. Mirror directional controls for Arabic and Urdu, never mirror a map or camera counting logic. Test Arabic and pseudo-localized strings in D. Unreviewed languages stay out of production selection. A missing health translation cannot fall through silently to an unsafe age or territory variant.

## 10. Architecture

### Reference stack

Choose one implementation for the first working product. Keep vendors behind narrow interfaces. Use a single Flutter codebase with an Android-specific camera, alarm and secure-storage bridge. Separate the internal operator console from the member binary. [T7] · [T8]

| Part | Decision and implementation responsibility |
|---|---|
| Client | Flutter stable and Dart, Material components, Riverpod for view state, go_router with centralized eligibility checks. Pin compatible versions in lockfiles after a clean Android build. |
| Domain | Pure Dart models and use cases. Inject time, timezone, policy, ID generation and data sources. All displayed data comes through repositories. |
| Private device storage | Drift over verified SQLCipher-backed SQLite. Wrap a per-profile database key with Android Keystore. Keep tokens in platform secure storage. If encryption cannot initialize, do not open a plain database. [T9] · [T10] |
| Shared content | Read-only bundled localized cards and starter activities. Signed, versioned adult updates with a withdrawal list. Family content ships in reviewed app releases. |
| Maps | flutter_map with a licensed bundled pilot basemap and public venue coordinates. Store venue details separately from artwork. Keep the searchable local list usable with no basemap. [T11] |
| Native capabilities | Kotlin, CameraX, MediaPipe and AlarmManager through typed Flutter bindings. Keep image buffers native. Treat each permission as revocable. |
| Backend | Supabase Auth with Google for eligible adults, PostgreSQL, migrations and Edge Functions for privileged workflows. Local Supabase for development. No privileged keys in the app. [T12] · [T13] |
| Operators | Small TypeScript web console, separate domain and auth policy, mandatory MFA, per-host permissions and audit trail. No health browser. [T14] |
| Distribution | Signed Android App Bundle. Android 10 / API 29 is a proposed minimum, subject to dependency and device testing. Check current Play target level at release. Use separate app IDs and credentials for demo, test and production. |

### Data paths

1. The family shell reads bundled resources. It cannot resolve the network service, private repositories or camera bridge. Test network silence from process start.
2. The adult app reads its local repositories first. A refresh fetches public host and event data scoped to a city. Personal saves remain separate. On-device search needs no third-party geocoder.
3. A vote, report or moderation action calls a dedicated authenticated service. It cannot attach a user's diary. Server authorization checks the actor, eligibility, scope and current object state.
4. Consented workout summaries and preferences use a separate sync endpoint. All other health records stay on the current device in R. No sensitive data goes to a language model, ad SDK, organizer or mapping vendor.
5. Only public, reviewed content goes into a distribution package. No private API response, member record or credential goes into a public cache, bundle or content build.

### Map distribution and rights

For D, draw an original synthetic neighborhood and clearly label it as a demo. For the live pilot, generate a bounded offline map from data licensed for redistribution or commission appropriate artwork. Use an asset manifest with bounds, zoom range, version, source and attribution. If using OpenStreetMap data, meet ODbL and attribution obligations, including any obligations for derived databases. Do not copy consumer map screenshots, prefetch public OSM raster tiles or build autocomplete on the public Nominatim service. [T15] · [T16] · [T17]

Keep an always-visible attribution control. Use the city list outside supported bounds. Validate that coordinates fall within the approved venue area and that the designated public entrance matches the displayed instructions. No routing engine is required.

### Environment isolation

D starts from a checked-in fixture repository, local clock and synthetic identities. C uses an isolated staging project with production-like permissions. R requires a validated region, provider terms, retention procedure and restore test. Demo identity, synthetic maps and test hosts are compile-time exclusions in release. A feature flag can turn off risky behavior. It can never grant access beyond the current policy or turn a staging identity into an adult member.

## 11. Data and sync

### Data dictionary

Use random stable IDs. Store instants in UTC plus the original timezone and local calendar date where the day matters. Use explicit revisions and atomic transactions. Columns below are the minimum contract. No table inherits an implied right to publish, join or export records.

| Entity and location | Key fields and invariants |
|---|---|
| `audience_session` · memory | Eligibility band, locale, allowed routes. No client-provided role, exact birth date, device fingerprint or youth identifier persists. |
| `member` · private server | Auth subject, territory, eligibility status, verification reference and expiry, policy version, status, revocation epoch. Identity details stay with the auth provider as far as practical. |
| `consent_event` · private server | Member, purpose, notice version, granted or withdrawn, server timestamp. Separate events for each optional purpose. |
| `lesson_revision` · read-only packs | Stable topic ID, revision, band, locale, copy, response options, source, review metadata, published and expiry times. One active revision per topic, audience, territory and locale. |
| `host` and `host_user` · restricted server | Host ID, public name, verified-until, status. Separate private table for scoped staff assignments. |
| `venue` and `occurrence` · reviewed catalog | Venue ID, approved public entrance coordinates, address, city, access, source. Occurrence ID, series ID, host, venue, timezone, times, status, confirmation, revision. End follows start. |
| `poll` and `ballot` · restricted server | Poll belongs to one series. Approved options and close time. Unique pair of poll and voter, option constrained to same poll. No readable ballot list for hosts. |
| `saved_plan` · local adult | Occurrence ID, saved revision, alert preference and optional private outcome. No server reservation. |
| `food_entry` · local adult | Entry ID, meal date, preparation, quantity, unit, conversion, source snapshot, optional kcal and revision. Unknown energy is nullable. |
| `workout` and `set_log` · local adult | IDs, movement, local day, duration, set sequence, confirmed count, method and model revision if applicable. Stable set ID prevents a duplicate save. |
| `med_schedule` and `med_occurrence` · local adult | Versioned rule, private alias, timezone and recurrence. Unique schedule, revision, intended local date and time per occurrence. Separate notification attempts and user record. |
| `sync_item` · restricted server | Owner, object ID, allowed kind, validated minimal payload, revision, server sequence and deletion marker. No arbitrary documents. |
| `outbox` · local adult | Mutation ID, account binding, consent epoch, object ID, operation, expected revision, attempt count and next retry. Commit in the same transaction as its local change. |
| `report` and `moderation_action` · restricted server | Reporter reference, target and revision, category, optional limited text, severity, status and restricted resolution history. Keep audit events separate from report bodies. |
| `block` · private server and local cache | Account and host, unique together. Hide immediately on this device. Apply on other devices after refresh. This is a safety setting, separate from activity-history sync. |

**Sensitive even when minimal.** Workout totals, a vote, a block or a report may reveal personal interests. Explain the necessary data exchange at the action. No member identity is displayed publicly. Never construct a combined “health profile” for organizers, analytics or outreach.

### Sync that survives a second phone

**SYNC-01 · Explicit scope.** R supports two independent opt-ins. Preferences sync includes theme, language and unit system. Workout sync includes confirmed session ID, movement enum, day, total reps when applicable and duration. Exclude raw sets, free text, medicine, food, mood, source searches, city, AI preferences, event plans and lesson history. Start with future records. A separate preview and confirmation is required to include existing eligible records. On another device the synced summary is read-only except for deletion. An edit on the originating device replaces the summary after revision checks. A confirmed deletion on either device removes the shared workout and its linked sets on reconciliation. State this explicitly before the user confirms.

**SYNC-02 · Who can read what.** Use encrypted transport, encrypted server storage, a protected database schema, per-owner row controls and no routine staff browsing. This design permits authorized backend processing of selected summaries. Do not advertise end-to-end encryption. Review vendor access, logs, region, processing agreements and local transfer rules before the first real upload. Unsupported region or failed controls means local records only. If the approved pilot requires end-to-end encryption, hold workout sync pending a vetted solution.

**SYNC-03 · Order and retries.** Write locally first. Send at most 50 queued changes per batch. The server checks auth, scope, consent version, account epoch, payload allowlist and expected revision. Deduplicate by account and mutation ID. Pull by monotonically increasing server cursor, including tombstones. No device clock determines a winner. A network timeout retries with the same mutation ID and exponential backoff with jitter, capped at 15 minutes. Retry on foreground or a user action. A successful round trip updates “Last synced.” A queued change never shows as uploaded.

**SYNC-04 · Conflict policy.** Independent workouts coexist. A stale edit to the same record returns the current revision and requires the originating user to resolve it. Preferences merge by field, with the server returning its committed field value on a collision. A delete wins over a late edit. A device older than the 30-day tombstone window must perform a full reconciliation before uploading. A previously issued ID absent after a cursor reset is never silently recreated.

**SYNC-05 · Withdraw and delete.** A user can stop future uploads, erase cloud copies or do both. Stop outbound work on the current device immediately, remove pending payloads and submit a revocation when connected. Clearly label a pending revocation until the server acknowledges. On acknowledgment, increment the consent epoch, revoke stale queues on all clients and reject old writes. Do not force a cloud restore after opt-out. Account deletion supersedes all queued writes and sends no queued health records first.

### Retention and control targets

| Data | Proposed default and enforcement |
|---|---|
| Youth replies, pose frames, landmarks and in-memory searches | Session or operation only. Never back up, log, sync or attach to reports. |
| Adult journals and saved plans | Keep on that device until removed. Offer one-entry, range and full removal. Warn about local loss before sign-out, reset or uninstall. Exclude vault, keys and queues from Android cloud backup and device transfer. [T18] |
| Optional synced records | Erase from normal reads immediately after accepted deletion. Purge payloads within 30 days. Expire residual backup copies within a verified maximum of 35 days. Record exceptional legal holds separately. |
| Ballots and attendance | Purge individual ballots seven days after closure or upon applicable deletion. Keep only the released outcome. No server attendance records. |
| Routine service logs and deduplication records | Target seven days for sanitized logs. Deduplication receipts for 30 days. Never log payloads, tokens, persistent location, raw queries, medicine labels or calendar text. |
| Reports and moderation | Normally remove case text 90 days after closure. Retain restricted decision records up to 12 months where justified. Escalated cases follow the applicable preservation schedule. |
| Identity and consent | Revoke sessions and block use on accepted account deletion. Set jurisdiction-specific limits for required proof records. Document exceptions before launch. No indefinite default. |

**DATA-01 · Export.** Require recent authentication. Show exactly which local and cloud records exist and let users select categories. Export a versioned, portable JSON file using the system document picker, with a clear warning that the exported file contains private information. Clean temporary files on completion, cancellation and restart. Never include session tokens or another member's data.

**DATA-02 · Delete.** Offer deletion in Me and via a functional public web request page. Verify ownership without requiring app reinstall. Provide a receipt, timeline and status route. Revoke sessions, remove personal data and pending actions, purge caches and cancel alarms on connected clients. An offline device cannot be remotely erased instantly. Explain that limitation and offer immediate local wipe. Prevent deleted data returning from backups by replaying the deletion ledger before traffic resumes. Reconcile provider retention settings with these targets before publishing them. [P6]

## 12. Interfaces

These are proposed first-party contracts for the app and operator console. Implement as an authenticated gateway backed by scoped PostgreSQL functions. Keep sensitive tables out of exposed schemas. Where a schema is exposed, restrict grants and test row-level security. For elevated operations, recheck access on the server even if the gateway bypasses normal row policies.

| Method and route | Input → result | Enforcement |
|---|---|---|
| `POST /v1/eligibility` | Approved proof reference and territory → short-lived eligibility result | Validate independently. Never trust a boolean, claimed role or typed date from the client. |
| `POST /v1/membership` | Authenticated identity, verified eligibility receipt, terms version → private member state | Idempotent. Reject invalid receipt, expired policy or unavailable territory. |
| `GET /v1/catalog/{city}` | Locale, date window and ETag → approved venues, sessions, removals and current revision | Eligible adult. City-level data only, scoped cache. Never include voter or member rows. |
| `GET /v1/events/{id}` | Explicit detail request and known revision → current public card, cancellation or neutral withdrawal | Re-evaluate status and block list before returning access details. |
| `GET /v1/hosts/{id}` | Approved host ID → public credentials, active series, poll choices and released result | Exclude private contacts and all unreleased totals. |
| `PUT /v1/polls/{id}/vote` | Option ID → private receipt | Adult membership, open poll, one voter, server time. `DELETE` removes a vote before close. |
| `PUT /v1/blocks/{host}` | Host ID → blocked state | Owner only. `DELETE` unblocks. Already saved activity stops generating alerts. |
| `POST /v1/reports` | Target ID, revision, reason, optional capped text → receipt and status token | No attachments. Redact extra metadata. A separate public adult support route serves locked-out users. |
| `GET /v1/reports/{id}` | Receipt and authenticated reporter → handling status and public resolution | No staff notes or other reporters. Support follow-up via the case reference. |
| `POST /v1/consent` | Purpose, notice version and choice → new purpose epoch | Reject a stale version, record withdrawal, stop uploads for that purpose. |
| `POST /v1/sync` | Cursor and allowed changes → per-change result, deltas, next cursor and more flag | Owner from token, typed fields only. Deny unknown fields even if nested. |
| `POST /v1/account/export` | Scope and recent reauthentication → member's server-side data | Combine with local categories on the client. Never export another person's report or restricted moderation notes. |
| `DELETE /v1/account` | Recent verification and request ID → receipt and deletion state | Also reachable through the verified web flow. Block reactivation by old tokens. |
| `POST /v1/host/events` | Venue, template, slots and public details → pending revision | Verified host and MFA. No self-approval. |
| `POST /v1/host/events/{id}/status` | Confirm or cancel, expected revision and reason code → updated state | Own event only. A cancellation invalidates feeds. |
| `POST /v1/host/polls` | Series, candidate slots and close time → pending poll | Verify series ownership, MFA and time validity. Publish only after independent approval. |
| `GET /v1/review/queue` | Role, cursor and case filter → assigned work and revision | Separate staff permissions for safety, host verification, lesson revisions and public event approvals. |
| `POST /v1/review/actions` | Case or object, decision, expected revision and rationale → audit ID | Authorized reviewers with MFA. Guard against self-review and stale overwrites. |

**Scheduled server work.** A trusted job finalizes polls after the server deadline, releases only qualifying outcomes, expires stale host checks, processes withdrawals, flags unconfirmed sessions and purges records at their limits. Each job is idempotent. Evaluate deadlines and suspensions at read time too, so a delayed job cannot reveal a poll early or keep an expired event active.

**Common contract.** Use HTTPS, short-lived access tokens and opaque IDs. Require an idempotency key for creation and destructive operations. Use conditional revisions for edits. Reject client-supplied ownership fields. Include a request ID, stable error code, retryability and optional field errors. Localize in the client. Cap page size at 50, private sync batches at 64 KB and report descriptions at 500 characters. Do not echo sensitive input.

`401` prompts reauthentication, `403` disables the affected action, `404` hides unavailable resources, `409` triggers revision resolution, `410` removes withdrawn content, `422` highlights invalid fields, `429` respects the retry window and `5xx` retains a local draft where allowed. Allow a retry after connectivity loss. Never silently queue a vote past its deadline. Deduplicate reports but do not lock someone out of the independent safety channel.

### Contract fixture for a workout sync

The example uses synthetic IDs. Only the workout summary purpose is granted. A second request with the same mutation ID must return the same committed revision without duplicating the workout.

```json
{
  "cursor": "c17",
  "consentEpoch": 3,
  "changes": [
    {
      "mutationId": "test-m41",
      "objectId": "test-w03",
      "kind": "workout_summary",
      "operation": "create",
      "expectedRevision": 0,
      "payload": {
        "localDay": "2026-12-19",
        "movement": "squat",
        "repetitions": 8,
        "activeSeconds": 42
      }
    }
  ]
}
```

```json
{
  "results": [{"mutationId": "test-m41", "state": "committed", "revision": 1}],
  "deltas": [],
  "nextCursor": "c18",
  "hasMore": false
}
```

Add a negative fixture containing `medicationName` or `latitude`. Reject the entire invalid change, redact the body from logs and leave valid independent changes idempotent. Never advance beyond an unseen concurrent change.

## 13. Trust and operations

### Safety is part of the product

**SAFE-01 · Visible help and reporting.** Every published event, host and adult lesson has Report. Hosts can be blocked without submitting a report. Terms prohibit harassment, exploiting children, discrimination, deceptive credentials, unsafe challenges, private solicitation, medical claims, sales and commercial spam. A member accepts these standards before participating. A youth lesson has a local “Stop and get a trusted adult” action and a caregiver-facing correction reference with a short content ID. No minor is asked to submit personal details. [P4] · [P5]

**SAFE-02 · Case handling.** Offer reasons including unsafe venue, misleading information, abusive behavior, child safety, medication claims, commercial solicitation and wrong time. Warn against including medical histories, addresses or information about children. A person may submit just a category. A receipt means delivered, never resolved. Hide the item for the reporter immediately. Offline, offer to save the report encrypted for retry with an unmistakable “Not sent” label and a delete option. Show independently maintained support details. Do not collect abuse imagery.

| Priority and example | Immediate product action | Proposed operating commitment |
|---|---|---|
| Critical · exploitation risk, imminent danger at an event, serious health-data exposure | Surface appropriate emergency guidance. Quarantine the implicated listing or disable the affected service. Page the safety lead. | Assigned human acknowledgment within 30 minutes during coverage, escalate immediately to backup if unacknowledged. |
| High · misleading health advice, inaccessible or unsafe venue, impersonation | Suppress recommendations, verify evidence and seek a correction without identifying the reporter. | Initial action within four staffed hours. |
| Routine · typo, missing accessibility information, stale time | Record the issue, route to the content owner and show receipt status. | Review within two working days. |

**SAFE-03 · Coverage and appeal.** Publish actual support hours and explicitly state that the app is not an emergency service. Restrict live activities to staffed windows including the preparation and cancellation period. Outside coverage, critical reports trigger automatic provisional hiding and escalation. A trained human decides reinstatement. Keep a separate appeal route to a different reviewer. Resolve ordinary appeals within seven working days as a pilot target. If there is no backup or a critical case remains unassigned, freeze new publications and affected live sessions. Do not promise continuous monitoring.

**SAFE-04 · Responsible operations.** Name a primary and backup before any live event. Document a child-safety point of contact, public standards, protected evidence handling and lawful escalation process. Apply these protections to the community even if the store category does not independently trigger its specific social-app policy. A solo developer can build D. A solo developer cannot assume the duties of an independent approver, licensed reviewer and always-available incident responder.

### Privacy and security controls

| Risk | Preventive control | Evidence to collect before release |
|---|---|---|
| A family member sees adult history | Separate session roots, immediate lock when switching, protected app preview, generic notifications, profile-specific storage | Device video of switching, lock screen and restoration using synthetic records |
| A person is located through an event | No individual pins, attendance lists, home addresses or GPS. Coarse catalog requests. Suppress small poll results. | Permission manifest, catalog payload review and threshold tests |
| Third-party collection from children | No SDK autostart, analytics, remote assets or cloud identity on protected paths | Clean-install network capture through every youth route |
| A server or staff member sees unrelated data | Server-derived ownership, scoped roles, explicit grants, MFA, reviewable administrative access and separate restricted schemas | Negative tests for two members, two hosts, one reviewer and an unauthenticated session |
| Data leaks through recovery or troubleshooting | Exclude vault and credentials from backups and migrations. Redact logs, traces and crash payloads. No session replay, ad SDK or default screen recording. | Restore and diagnostics review, including a forced crash with synthetic canary values |
| Outdated health or event content | Version, expire, retract and revalidate, preserving local help and neutral warnings | Withdrawal drill across offline, upgraded and freshly installed clients |
| A bad build disables a key workflow | Per-capability shutdown switches, tested database migrations, last compatible content and staged rollout | Recovery rehearsal, including preserving local medication history |

**SAFE-05 · Incident procedure.** Contain the affected flow, restrict credentials and preserve minimal evidence. Assign an incident owner. Establish territories, people and data affected with the privacy lead. Determine notification duties and deadlines under applicable law, issue plain-language notices through approved channels, test recovery in isolation, obtain a second review and document what changed. Follow a mobile security verification checklist such as OWASP MASVS [T19]. Do not characterize this plan as a certification.

**SAFE-06 · Service interruption.** With no server, lessons and already unlocked adult tools remain usable. Cached listings lose live status, new registrations and voting stop, and reporting shows a delivery warning. A stale policy may only reduce remote access. Restore the last reviewed content and reconcile cancellations, blocks and deletion requests before re-enabling publication. Target recovery within eight hours, at most 24 hours of ordinary catalog change loss and no deliberate restoration of deleted personal data. Validate against actual backup capability [T20].

## 14. Quality and acceptance

### Proposed performance budgets

Measure release or profile builds on at least two physical midrange Android devices from different vendors, including a 6 GB RAM phone, plus a 4 GB fallback device. Record model, OS, build ID, language, battery state, network and sample size. Include an older supported Android version, Android 13 permission behavior and the latest supported version. Hardware-dependent features need real-device evidence.

| Experience | Target | If the target fails |
|---|---|---|
| Cold start to interactive bundled first screen | p95 ≤ 3 seconds across 30 launches per reference phone | Defer all nonessential initialization and remove remote dependencies |
| Local save and search | p95 ≤ 250 ms on 10,000 synthetic records | Index and move expensive work off the UI thread |
| City list or map | Cached list ≤ 1 second, first usable online list p95 ≤ 4 seconds on a controlled 4G profile | Render list before drawing assets, paginate or reduce city payload |
| Count feedback | At least 12 processed frames per second and p95 visible count change ≤ 500 ms after a recognized cycle | Reduce camera resolution or frame cost, then offer manual mode |
| Thermal and battery | Ten-minute controlled session without a crash, sustained severe thermal state or growth after release | Stop camera with draft preserved, disable the affected profile if necessary |
| Adult sync | Healthy foreground connection converges within 60 seconds of a successful reconnect for 50 edits | Keep pending state visible and offer retry |
| Accessibility | Critical tasks complete with TalkBack, large text, no color cues, no camera and no map interaction | Block the affected release path |

### Acceptance suite

All tests below are specifications. A future run must supply evidence. A green widget test alone cannot verify hardware behavior, moderation staffing or legal readiness.

| ID | Given and action | Expected result |
|---|---|---|
| AT01 | Fresh install in airplane mode, choose Indonesian | First lesson and local help work. No sign-in gate, network dependency or hidden SDK call. |
| AT02 | Test every audience boundary, unknown age, invalid date, adult-only link and app restart | Correct shell. No adult feature or protected request before valid eligibility. No raw birth date in storage. |
| AT03 | Open an adult journal, switch to family, tap a prior notification and use Back | No private data appears. Adult unlock is required. |
| AT04 | Sign-in cancelled or proof expired, then retry | No lost first card, duplicate account or unsolicited consent. A failed check cannot unlock connected tools. |
| AT05 | Filter to free, step-free beginner activities using list and map | Same eligible IDs, correct ordering, unknown access excluded and no device coordinates requested. |
| AT06 | Zero events, unsupported district, missing tile asset and stale cached city | Each state has accurate wording and a usable alternative. No fake public pin. |
| AT07 | Save an event twice, inspect host view and reconnect after cancellation | One private save, no attendance disclosure, cancelled label and stale reminder removed. |
| AT08 | Change venue, suspend organizer, then open the former deep link | Reconfirmation for a change. Suspended item loses details and cannot trigger directions. |
| AT09 | Submit votes with 9 voters, a tie, a qualifying lead, changed vote, withdrawn vote and late submission | Exact threshold behavior from MAP-05. A ballot is never published. No implicit event. |
| AT10 | Host tries to approve its own event or cancel another host's event | Denied by the server. Independent approval succeeds and is audited. |
| AT11 | Submit an unsafe venue report offline, reconnect twice, then block the host | No false success while offline. One receipt online. Host hidden independently of case outcome. |
| AT12 | Draft, expired, withdrawn, wrong-age or untranslated lesson is requested | No unsafe fallback. Local help and another approved topic remain available. |
| AT13 | Enter the synthetic calorie example, add unknown energy, change date, edit and undo | 360 kcal known subtotal, explicit unknown count, correct local date and reversible edit. |
| AT14 | Deny the camera mid-session, pause and resume, then save manually | Camera released, confirmed reps preserved, one editable set and no frame on disk. |
| AT15 | Run partial reps, second-person entry, occlusion and stationary video | No count on partial motion or subject changes. Tracking interruption requests a new stable baseline. |
| AT16 | Deny notifications, mute channel, test snooze, reboot and edit the schedule | A visible alert state, one logical occurrence, no duplicate scheduling and no automatically recorded dose. |
| AT17 | Test a missing and repeated local time, travel and a phone clock change | Neutral timing review, original timezone visible, no duplicate medication log or dose suggestion. |
| AT18 | Enable only preference sync and inspect all outgoing application payloads | No workout totals, food, medication, exact location, lesson selections or health searches. |
| AT19 | Two phones create edits offline, then replay a batch and delete from one phone | Distinct sessions converge. Replay creates no duplicates. A deleted ID cannot reappear. |
| AT20 | Revoke sync on phone A, then reconnect phone B with an old consent epoch | Old upload refused. Revocation persists and local content follows the user's choice. |
| AT21 | Account deletion through app and web, device offline, then backup restoration | Receipt works, old credentials cannot resume, stale queues rejected and deletion ledger applied. |
| AT22 | Inspect a member export, operator console, logs, crash and backup with synthetic sensitive markers | Scope is correct, no credentials or cross-account disclosure, no health data in telemetry. |
| AT23 | Arabic and Urdu layout fixtures, font scaling, screen reader and reduced motion | No clipped action, accessible list, right-to-left reading order and geographically correct map. |
| AT24 | Force a service outage, expired flags and storage exhaustion | No false save, silent data loss or live event claim. Local help survives and pending work is visible. |
| AT25 | A staffed dry run triggers a critical safety report, host suspension and appeal | Quarantine, timed response, independent review and controlled reinstatement can be demonstrated. |
| AT26 | Upgrade a prior build with existing meals, medication alerts and one pending edit | Encrypted migration preserves counts and schedules exactly once. A failed migration is recoverable without wiping the database. |
| AT27 | Switch to family mode during adult sync and a pending token refresh, then wait for a scheduled retry | Adult connections stop before the family shell opens. No late response is displayed, no background retry fires and returning requires authentication. |
| AT28 | Enable an indoor seated preference, dismiss the match, change the language and clear memory | Only reviewed cards appear. “Why this?” is accurate. No prompt after opt-out or during quiet hours. |
| AT29 | Download a malformed update, withdraw an old card and try to restore an older pack | Invalid pack refused. Withdrawn ID remains suppressed. Safety information survives. |
| AT30 | Deny network access and change or lose the device lock credential while opening an encrypted journal | Never create an unencrypted fallback. Explain recovery limits and require confirmation before destructive reset. |

### Movement validation

Evaluate each movement independently on held-out, consented adult sessions with different body shapes, clothing, skin tones, mobility, camera angles, lighting and devices. Use two independent human counters and resolve disagreement before scoring. Target at least 100 sets per movement across 20 or more adults, plus 30 negative clips per movement. Avoid retaining identifiable video unless a separate approved test protocol requires it.

**Provisional pass criteria** are at least 90% of supported sets within one rep of consensus, mean absolute error ≤ 1 rep, zero counts on stationary controls and at most one spurious count across 30 negative clips per movement. Include failed recognition in the denominator, report refusal rate and investigate any tested subgroup trailing the overall within-one rate by more than ten percentage points. A small sample cannot establish general fairness. Keep any failing mode manual and publish device limitations.

## 15. Impact and launch

### How to tell whether this helps

**Primary outcome.** In a consenting adult pilot, what fraction of beginners can explain a new idea and report trying a related activity within seven days? Invite people who describe themselves as beginners before they see the product. At day seven, an evaluator scores a short explanation using a prewritten rubric and records a yes/no answer about trying something. Count a person once. The denominator includes everyone enrolled and due for follow-up, including nonrespondents. Report withdrawals, incomplete answers and response rate separately in aggregate under the approved protocol. Do not use private health logs as a proxy.

**Example calculation.** If 100 participants are due, 75 respond, 50 explain the idea and 34 of those tried an activity, the primary result is 34/100. Also show the 75% response rate. Self-report is vulnerable to bias. It cannot establish that the app caused a health improvement.

| Proposed pilot measure | Target and measurement | Decision if missed |
|---|---|---|
| Useful first minute | At least 8 of 10 new adults complete a card and explain its idea in 60 seconds in a moderated task | Simplify the entry path and retest before adding features |
| Seven-day primary outcome | At least 30 of the first 100 enrolled adults due at day seven meet both criteria | Interview people who dropped out. Test solo versus group transitions. |
| Confidence with the map | At least 8 of 10 find one suitable activity in 90 seconds without GPS and explain what a save does | Improve list parity, wording and host detail |
| Responsive community | At least 3 of the first 5 qualifying polls lead to a confirmed follow-up within seven days | Investigate host constraints. A suppressed poll is not counted as a loss. |
| Safety comprehension | Every tester in a 10-person release task distinguishes a notification from a recorded dose and a saved plan from a booking | Revise copy and repeat the test |
| Equitable access | Report differences in completion by voluntarily disclosed language and device class. Investigate gaps over 10 percentage points when groups have at least 20 people. | Add qualitative sessions, improve offline performance or translation |
| Operations | All critical drills reach a human within the agreed window. Zero confirmed cross-user disclosures. | Pause the affected capability until independently retested |

**Measurement boundaries.** No behavioral analytics for youth. Assess youth learning separately through approved caregiver and safeguarding protocols. For adults, measurement is optional and separate from membership, sync and support. Start with observed tasks, opt-in follow-up and aggregate counts of approved listings, withdrawals and moderation timing. Keep recruitment contact details separate from outcomes and remove after follow-up under the approved schedule. Do not log diagnosis, medicine names, calories, raw location, specific event attendance, searches or case descriptions for product analytics. No ad ID. Never optimize for compulsive daily use.

### First 1,000 members

Use 1,000 activated adult members in year one to test the acquisition plan. Revise that target after the first cohort. For this acquisition target, activation means an eligible adult who completes membership and privately confirms a first action in the same week. Count through a voluntary milestone confirmation with no action details. Report the measured opt-in subset and avoid extrapolation.

1. **0–30.** Recruit the first hosts in a single Jakarta district through campus activity groups, local recreation volunteers and accessibility advocates. No organization is assumed to have agreed. Run three real schedule updates and cancellations as drills before wider invitations.
2. **30–100.** Invite adults through approved host communications. Run a beginner activity and a solo alternative. Observe the first-minute task, failed searches and support needs in both pilot languages.
3. **100–300.** Run an eight-week trial of the next-time vote. Publish a short, non-identifying monthly update about what organizers changed. Keep at least two time bands available.
4. **300–1,000.** Expand only into adjacent areas meeting the same supply and staffing gates. Ten active groups each inviting 200 different adults at an assumed 50% activation rate would yield 1,000. Measure overlap and conversion before promising a date. No address-book uploads or school-age recruitment.

### Budget and sustainability

**D can run at Rp0 in incremental cloud and inference fees** with an existing development computer and test phone. Real service costs are uncertain. An offline exercise counter avoids an inference bill. Verified accounts, staff, content review, community operations, recovery, map rights and translation still require resources. A coding subscription does not provide these services.

The hosted reference is one Supabase project. At the date of this draft the published Free allowances include 50,000 monthly active users, a 500 MB database, 5 GB egress and 500,000 Edge Function calls. Free projects may pause after inactivity. Pro starts at US$25 per month and includes higher quotas. These are pricing inputs, never a compliance or uptime guarantee. [C1] · [C2]

**Planning model.** Assume 10 active days per monthly active account, 3 function invocations and 150 KB of outgoing responses per active day. Model 90 KB of stored data including indexes per retained adult account at the snapshot plus 50 MB fixed. For illustration only, retained accounts equal MAU in this table. Decimal units. Replace each assumption with measured values from C.

| Monthly active adults | Function calls per month | Egress per month | Database snapshot | What the estimate suggests |
|---:|---:|---:|---:|---|
| 100 | 3,000 | 0.15 GB | 59 MB | Within these free resource ceilings. A real pilot still needs backups and a staffed response. |
| 1,000 | 30,000 | 1.5 GB | 140 MB | Within these ceilings on paper. Verify burst capacity, billing and operational controls. |
| 10,000 | 300,000 | 15 GB | 950 MB | Exceeds free egress and database allowances. Budget a paid deployment or reduce usage. |
| 100,000 | 3,000,000 | 150 GB | 9,050 MB | Exceeds multiple free limits and some base paid allowances. Load and cost tests are mandatory. |

Formula for outgoing GB is `MAU × active_days × KB_per_day / 1,000,000`. Database MB is `50 + retained_accounts × 0.09`. Dormant accounts, duplicate retries, operator use, monitoring, build infrastructure, domain, support and disaster recovery can raise the total. No video upload is assumed. Track capacity at 50%, 75% and 90% of each allowance. At 75%, profile caching and query sizes. At 90%, stop expansion and optional refreshes, preserving safety actions, deletions and local records.

| Expense | Planning treatment |
|---|---|
| Play Console | US$25 one-time developer registration at the published rate [C3]. Allow separately for identity and organization readiness. |
| Monthly infrastructure | Local D can use zero paid services. Before C, compare required recovery, storage, auth, availability and compliance against a current written quote. No automatic purchase. |
| Content and safeguarding | Budget `versions × review hours × reviewer rate` plus translation and renewal. For example, 96 versions at 30 minutes each would take 48 review hours before revision or translation work. |
| Community operations | Budget coverage hours, backup staff, host verification, moderation, access checks and incident review, including any volunteer contribution. |
| Legal and privacy | Obtain jurisdiction-specific estimates for publisher setup, age assurance, transfer review, data handling, accessibility and insurance where relevant. |

**Funding order.** Keep the pilot free and ad-free. Test small grants, university or civic partnerships and sponsorship of public activities with a published independence policy. No sponsor access to member data, medical recommendations or ranking. Later evaluate paid organization workflow tools only after discussing their actual needs. Recheck Play's payments rules before selling digital features [P12]. Never paywall safety help, data deletion or access to a person's existing history.

**Long-term ambition.** If the product reliably turns a lesson into action, work with independent public-health researchers to evaluate outcomes, including harms and exclusion. Start with an approved protocol and separate research consent. Publish methods and negative results. Expand only when the approach works beyond the founding district. Awards are outside product control.

## 16. Release gates

The following checks guide product and operations teams. Local reviewers still need to determine legal obligations and sign off on the actual build. The owner records the policy version, reviewer, date, decision and supporting evidence for each gate. Recheck current official requirements before every country launch or material feature change.

### Publisher and Google Play

- [ ] **REL-01 · Publisher.** Plan for a verified organization account. Play Console lists health apps among services requiring organization registration. Medication management makes relying on a fitness-only interpretation particularly risky. Confirm the legal publisher, qualifying documentation, D-U-N-S details where required, support contact and responsibility for incidents before scheduling distribution. [P1] · [P2]
- [ ] **REL-02 · Health scope.** Complete the Health apps declaration accurately for applicable tracks, including closed testing. Map actual features to activity and fitness, nutrition, medication management and any applicable mental health, substance support and education categories. Distinguish store categories from medical-device status. Obtain a qualified intended-use review for each country. [P7] · [P10]
- [ ] **REL-03 · Claims.** If classified as a non-device wellness product, use the required description language and professional-care reminder. Draft wording for review is “Kawan Atlas is not a medical device and does not diagnose, treat, cure, or prevent any medical condition. Consult a healthcare professional for medical advice, diagnosis or treatment.” Disclose camera compatibility and timing limitations. Regulated functionality must be withheld pending the necessary evidence and authorization. [P7]
- [ ] **REL-04 · Children and community.** Declare actual target age groups and complete the rating questionnaire. Review store art, descriptions, embedded SDKs, all data flows, neutral age setup, adult controls, incident contacts, terms, UGC reports and blocks. Verify the finished build against Families and applicable child safety rules. No adult-only declaration to avoid mixed-audience requirements. [P3] · [P4] · [P5]
- [ ] **REL-05 · Privacy.** Publish an accessible public privacy page and an in-app copy, identity of the operator, support route, retention and deletion explanations. Complete Data safety from the compiled app including SDK activity and optional features. Exercise the in-app and web deletion paths end to end. [P6] · [P11] · [P13]
- [ ] **REL-06 · Reviewer access.** Give reviewers reusable access and English instructions for every restricted path through Play Console. Use isolated review accounts with real functionality, safe sample data and ordinary role limits. No developer API key, backdoor or code path concealing behavior. Verify availability throughout review. [P14]
- [ ] **REL-07 · Android release.** Verify current target API, ABI and native-library compatibility, signing and recovery, dependency licenses, content licenses, release manifest, notification declarations and accessibility. Test the actual bundle in a closed track. Complete the testing and production-access requirements for the registered publisher. [T21]

### Territory review

| Market | Review required before enabling it |
|---|---|
| Indonesia, proposed pilot | Review UU 27/2022 on personal data, including specific data, children, rights, lawful processing, incident duties and cross-border handling. Apply PP 17/2025 and Permen Komdigi 9/2026 to age, product risk, parental participation and product controls. Determine private electronic systems registration duties with the responsible entity. Approve local health claims, help directory and in-person safeguards. [L1] · [L2] · [L3] · [L4] |
| United States, later | Assess COPPA and applicable consent rules, state child and consumer health laws, health-data breach obligations, product claims and whether particular software functions are regulated. Do not assume HIPAA coverage or exemption from all health privacy rules. [L5] · [L6] · [L7] |
| European Union and EEA, later | Review GDPR lawful basis and special-category condition separately, local age rules when relying on consent, privacy impact assessment, processors, transfer safeguards and applicable product rules. One global consent threshold cannot establish compliance. [L8] |
| Other markets | Assign a local owner. Check app-store availability, identity providers, languages, help resources, medical and privacy rules, incident response and local host capacity. Translation alone never enables a territory. |

### Go or hold

| Stage transition | Evidence required | Hold if |
|---|---|---|
| D → C | Reproducible build, age and account isolation tests, approved pilot content, actual host checks, permissions and privacy review, independent moderation backup, restore and cancellation drill | Real data would be exposed, publisher obligations unmet or an incident has no owner |
| C → R | Mixed-age review, age-appropriate catalog, staffing and costs covered, all applicable AT01–AT30 passed, unresolved high-severity defects zero, store materials accurate, case and deletion support live | Any essential workflow is unsafe or unsupported. Failed camera modes stay off with manual logging available. |
| R → G | Two consecutive monthly operating reviews meet safety and supply criteria. Each additional territory passes REL-01–07 as applicable. | Insufficient hosts, translation review, legal basis, support coverage, local resource validation or operating budget |

Roll out in small cohorts. Monitor failures, cancellations, privacy reports and support load after each increase. Stop rollout for any confirmed cross-user disclosure, minor reaching an adult live feature, dangerous reminder behavior or unresolved serious event risk. Disable the affected feature server-side where possible, halt affected events, provide safe local fallback and ship a corrective build for offline paths. Reopening requires a documented owner and independent retest.

## 17. Codex build plan

### Working agreement

One developer using Codex CLI can implement the project in ordered increments. Every increment ends in a runnable app with evidence. Keep one repository. Record concrete results and missing external dependencies in `docs/STATUS.md`. Keep all fixture contacts fictional and all credentials out of source control. No production project, payment, real patient data or app-store publication is needed to begin.

| Proposed repository path | Responsibility |
|---|---|
| `PRD.md` and `docs/` | Requirements, decision records, source register, release evidence, data flow inventory and status |
| `apps/mobile/` | Flutter UI, localization, accessibility, navigation and per-capability feature flags |
| `apps/mobile/android/` | Native camera processing, local alerts and secure storage bindings |
| `packages/domain/` | Eligibility, lesson selection, event state, poll thresholds, nutrition math, schedule recurrence and sync policies |
| `packages/data/` | Local repositories, encrypted store, fixtures, migrations, sync queue and server adapters |
| `apps/ops/` | Host and reviewer console with separate access policies |
| `supabase/` | Local configuration, migrations, functions, policy tests and synthetic seeds |
| `content/` | Reviewed source and locale files, validation, attribution and rights manifests |
| `test_fixtures/` | Demo city, fixed clock, account cases, simulated model output and negative examples |

### Implementation order and completion evidence

| Work item | Build and demonstrate | Exit evidence |
|---|---|---|
| B01 · Foundation | Inspect the repo and toolchain. Bootstrap the app, demo configuration, continuous checks, pure domain package, clock, English and Indonesian, both themes and isolated shells. | Build from a clean checkout. Shell-level AT01–AT03, simulated AT27 and startup network checks. Repeat with real adapters after B07. |
| B02 · First useful action | Implement the starter lesson, optional question, solo activity, local completion, reviewed-source display and safe family session. | One recorded task in each language. AT12, AT23, AT28 and AT29. |
| B03 · Community demo | Build synthetic map and list, event details, private save, change, cancellation, poll result and report states. | Rehearse the D script below entirely offline. AT05–AT09 and AT11 with test doubles. |
| B04 · Private records | Verify encrypted persistence on Android. Implement local food, workouts, reminders, device lock, export and wipe. | At-rest inspection, arithmetic and timezone tests, physical notification run, AT13, AT16, AT17, AT22, AT26 and AT30. |
| B05 · Real accounts and policies | Launch local backend. Add Google membership adapters, eligibility verification interface, controlled roles, consent, MFA for operators and restricted access tests. | Two independent users and hosts cannot cross access boundaries. AT04, AT10, AT22. No test verifier in release. |
| B06 · Operate the map | Deliver organizer and reviewer console, real authorization, poll processing, event changes, blocking, reports, appeals and withdrawals. | Synthetic end-to-end demo including host suspension and cancellation from a second phone. AT05–AT11 and AT25. |
| B07 · Selective sync | Implement per-purpose consent, upload allowlist, conflict handling, account and web deletion, revocation, backup recovery and two-device reconciliation. | AT18–AT22, AT24, AT27 with real adapters and a restore drill. |
| B08 · Motion model | Add camera bridge, diagnostics visible only to the user, three separate counters, refusal handling and manual correction. | AT14–AT15, performance and movement validation report per device class. Default to manual for unproven modes. |
| B09 · Field readiness | Finish the two-language catalog and local food coverage, consented pilot preparation, support drills, asset rights, privacy and store package. | D → C gate, current checklist with explicit external blockers and accountable people. |
| B10 · Release and maintain | Conduct C, fix observed problems, verify the family flow, stage R and measure outcomes. | Signed gate record, rollback rehearsal and monthly review. G requires its own evidence. |

### Deterministic demonstration for B03

Freeze the initial demo clock at 06:00 on Saturday, 19 December 2026 in Asia/Jakarta. Use a fictional city and a reset button available only in demo. Ship two organizers, three venues and six event occurrences as fixtures. Include one inaccessible venue, one unknown-access venue, one cancellation, a stale catalog, a poll with a 6–3 vote before the tenth voter and a qualifying poll. Simulate the operator's changes without a network request.

1. Start offline in Bahasa Indonesia. Finish the movement question, select “Coba sendiri” and record a private demo completion.
2. Use the synthetic adult profile. Pick the sample district. Toggle map/list, select step-free and confirm that unknown access disappears.
3. Save the first activity twice, inspect the single plan, advance the fixture clock and apply a host cancellation. Confirm that the original reminder is gone.
4. Cast the tenth vote in a poll with a clear lead. The result remains hidden until closing. Publish a replacement occurrence only after simulated host confirmation and a second review.
5. Switch to family mode. Open the previous notification and verify that no map details, personal records or credentials appear. Confirm the protected flow emitted zero application network requests.

### First Codex CLI prompt

Copy the following block into Codex at the repository root after placing this document there.

```text
Read PRD.md and the repository instructions. Inspect what already exists.
Implement B01 through B03 as the first runnable Flutter Android demo.
First record the proposed paths and local tool versions in docs/STATUS.md.
Reuse existing work. Do not overwrite unrelated user files.
Use an injected clock and synthetic fixture repositories. No cloud setup,
credentials, ads, analytics, real users, medical decisions or network services.
Build the protected age paths, English and Indonesian starter card,
private solo action, demo map and accessible list, saved plans, poll,
host cancellation, offline report state and shared-device lock.
Keep non-demo capabilities absent until implemented. Do not fake a production
eligibility check, a successful report delivery or a verified organization.
Add domain, widget and integration tests for the five B03 walkthrough steps.
Run formatting, analysis, tests and an Android demo build where available.
Report exact commands, results, file changes, device checks still needed,
and the next unfinished work item. Continue independent local work if a
cloud credential or device is unavailable. Stop before any real deployment.
```

### Verification contract

The repository and commands below describe the intended build. They have not been run against an app. Create an Android product flavor named `demo` and a Flutter entry point at `apps/mobile/lib/main_demo.dart`. Maintain equivalent commands in continuous integration. [T21] · [T22] · [T23]

```bash
# From the repository root after the packages and demo flavor exist
(cd packages/domain && dart pub get && dart analyze && dart test)
(cd packages/data && dart pub get && dart analyze && dart test)
cd apps/mobile
flutter doctor -v
flutter pub get
flutter gen-l10n
dart format --output=none --set-exit-if-changed lib test integration_test
flutter analyze
flutter test
flutter build apk --debug --flavor demo --target lib/main_demo.dart
# With a connected Android test device or emulator
flutter test integration_test/first_step_test.dart --flavor demo
```

From B05 onward add a local-only database test job from the repository root. Use a disposable isolated instance, never a linked production database. Record schema migration results, policy tests and restoration evidence in the status file.

```bash
supabase start
supabase test db
```

**Definition of done for every increment.** A real interaction works from start to finish, including empty, denied, offline, interrupted and retry states where applicable. Test both pilot languages and themes, large text and a screen reader. Confirm no personal data enters fixtures, source control or logs. Attach the relevant AT results, current unresolved risks, native device evidence where required and a reversible migration or rollback note. Distinguish implemented, tested, simulated and still unavailable. Never invent a test result.

## 18. Decision log

| Decision | Why this draft chose it | When to reconsider |
|---|---|---|
| Kawan Atlas as working name | Links companionship to a map. The Indonesian and English lines express the same promise. | Before brand investment, check similarity, trademarks, store titles, package IDs and meaning in all intended markets. No clearance is implied. |
| A Jakarta neighborhood first | A few reliable groups in one area can test demand and recurrence. The founder can work in Indonesian and English. | Choose another first area if it has committed, vetted hosts and stronger safeguarding coverage. |
| Accounts after first value, youth offline | A lesson should be useful before a login. Self-declaration cannot establish adult eligibility for community features. | Revisit only with a measured need, caregiver pathway and country-specific approval. |
| No people map or open feed | The community value comes from organizing a real activity without publishing a person's location or private circumstances. | Test additional structured interactions before considering any open communication. |
| Local AI and manual fallback | A camera can remove counting effort without supplying health data to a model provider. | Remove a mode if it cannot pass validation. Consider language tools only with evidence of unmet need. |
| Selective sync | Reconcile the two-device request with data minimization and prevention of duplicate medication alerts. | Consider other record types only after a specific use case, consent design, safe recovery, funding and privacy review. |
| No deadline or revenue target | A solo implementation still needs real-world health, language and community reviewers. | Re-estimate after B03, then after the first measurable adult pilot. |
| Consumer web and Windows later | Protect Android delivery and reuse domain code. The operator console and deletion website are earlier requirements. | After Android retention and support capacity justify another platform. Start with reviewed learning and list access. |

### Decisions that need evidence before real-world deployment

| Owner to appoint | Open decision | Safe default while unresolved |
|---|---|---|
| Founder and publisher | Legal publishing entity, pilot area, real host commitments and operating budget | Keep the local demo synthetic |
| Privacy and child-safety leads | Region-specific age assurance, guardian requirements, verification provider, data region and processor contracts | No live adult provisioning or unapproved youth distribution |
| Health editor and pharmacist | Approved lesson set, food provenance, medicine copy, help resources and withdrawal process | Mark previews for internal evaluation. Do not distribute as reviewed guidance. |
| Community lead and backup | Verified hosts, staffing hours, cancellations, escalation and incident handling | No live pins |
| Engineering and security leads | Device results, permission inventory, recoverability and authorization tests | Disable unproven options and use local fixtures |

The next decision is observable. Can a new user learn something, save a real-world plan privately and still have a useful next step after it is cancelled? B01–B03 should make that test possible before the project takes on live operating costs.

## 19. Evidence register

Consulted 29 December 2026. Linked policies, quotas and APIs can change. Recheck them against the actual build and territory. The product choices, sample sizes, thresholds and rollout gates are proposals unless a specific external requirement is identified. Health sources guide the editorial process and do not constitute approval of the draft lessons.

### Context and comparable products

- E1 · [WHO · 2022 global physical inactivity estimate, released in 2024][E1]
- E2 · [Strava · Club discovery][E2]
- E3 · [MyFitnessPal · Food diary workflow][E3]
- E4 · [Medisafe · Medication management features][E4]
- E5 · [Finch · Structured encouragement][E5]
- E6 · [MakeYourChart · 2026 total-speaker table with stated Ethnologue methodology][E6]
- E7 · [Quartz · Comparison of estimated total speakers in 2026][E7]

### Health editorial starting points

- H1 · [WHO · Physical activity, including everyday movement][H1]
- H2 · [USDA · FoodData Central and data reuse terms][H2]
- H3 · [US FDA · Asking a pharmacist about safe medication use][H3]
- H4 · [WHO · Mental health and wellbeing][H4]
- H5 · [American Academy of Dermatology · Skin care basics on a budget][H5]
- H6 · [US CDC · Person-first language in substance use care (PDF)][H6]

### Platform rules

- P1 · [Google Play · Console requirements and organization registration][P1]
- P2 · [Google Play · Choosing an account type and organization documentation][P2]
- P3 · [Google Play · Families policy, SDKs and mixed audiences][P3]
- P4 · [Google Play · User-generated content and moderation][P4]
- P5 · [Google Play · Child Safety Standards and applicable categories][P5]
- P6 · [Google Play · App and web account deletion requirements][P6]
- P7 · [Google Play · Health content, services, device claims and disclosure][P7]
- P8 · [Google · Gemini API additional terms, age and data restrictions][P8]
- P9 · [Google Play · AI-generated content safeguards][P9]
- P10 · [Google Play · Health apps declaration categories][P10]
- P11 · [Google Play · User data and privacy practices][P11]
- P12 · [Google Play · Payments policy and exceptions][P12]
- P13 · [Google Play · Data safety form][P13]
- P14 · [Google Play · Access for app review][P14]

### Jurisdiction review

- L1 · [Indonesia · UU 27/2022 on personal data protection][L1]
- L2 · [Indonesia · PP 17/2025 on protection of children in electronic systems][L2]
- L3 · [Indonesia · Permen Komdigi 9/2026 implementing PP 17/2025][L3]
- L4 · [Komdigi · Registration of private electronic system operators][L4]
- L5 · [US FTC · COPPA guidance for operators][L5]
- L6 · [US FTC · Health Breach Notification Rule][L6]
- L7 · [US FDA · Examples of software functions subject to enforcement discretion][L7]
- L8 · [EU Publications Office · GDPR, particularly Articles 6, 8, 9, 25, 35 and 44 (PDF)][L8]

### Implementation and verification

- T1 · [Android · Inexact alarms, restrictions and scheduling][T1]
- T2 · [Android · Runtime notification permission][T2]
- T3 · [Android · CameraX image analysis][T3]
- T4 · [Google AI Edge · MediaPipe Pose Landmarker][T4]
- T5 · [W3C · Web Content Accessibility Guidelines 2.2][T5]
- T6 · [Flutter · Internationalization][T6]
- T7 · [Flutter · Application architecture guide][T7]
- T8 · [Flutter · Offline-first data access][T8]
- T9 · [Zetetic · SQLCipher database encryption][T9]
- T10 · [Android · Keystore][T10]
- T11 · [flutter_map · Bundled offline maps][T11]
- T12 · [Supabase · Google sign-in, including Flutter][T12]
- T13 · [Supabase · Row-level security and grants][T13]
- T14 · [Supabase · Multi-factor authentication][T14]
- T15 · [OpenStreetMap · Copyright and license][T15]
- T16 · [OpenStreetMap Foundation · Public tile usage policy][T16]
- T17 · [OpenStreetMap Foundation · Nominatim usage policy][T17]
- T18 · [Android · Backup and device transfer behavior][T18]
- T19 · [OWASP · Mobile Application Security Verification Standard][T19]
- T20 · [Supabase · Database backups and recovery][T20]
- T21 · [Flutter · Android builds and distribution][T21]
- T22 · [Flutter · Integration testing][T22]
- T23 · [Supabase · Local CLI development][T23]

### Cost assumptions

- C1 · [Supabase · Plans, base prices and project limits][C1]
- C2 · [Supabase · Billing allowances by plan][C2]
- C3 · [Google Play · Developer account registration fee][C3]

[E1]: https://www.who.int/news/item/26-06-2024-nearly-1.8-billion-adults-at-risk-of-disease-from-not-doing-enough-physical-activity
[E2]: https://support.strava.com/en-us/articles/15402172-clubs-on-strava
[E3]: https://support.myfitnesspal.com/hc/en-us/articles/360032274592-How-to-log-food-to-your-diary
[E4]: https://medisafe.com/download-the-app
[E5]: https://help.finchcare.com/hc/en-us/articles/37780369483533-Sending-Good-Vibes
[E6]: https://makeyourchart.com/templates/most-spoken-languages-in-the-world
[E7]: https://qz.com/most-spoken-languages-in-the-world-2026
[H1]: https://www.who.int/news-room/fact-sheets/detail/physical-activity
[H2]: https://fdc.nal.usda.gov/api-guide/
[H3]: https://www.fda.gov/drugs/information-consumers-and-patients-drugs/stop-learn-go-tips-talking-your-pharmacist-learn-how-use-medicines-safely
[H4]: https://www.who.int/news-room/fact-sheets/detail/mental-health-strengthening-our-response
[H5]: https://www.aad.org/public/everyday-care/skin-care-basics/care/skin-care-budget
[H6]: https://www.cdc.gov/overdose-prevention/media/pdfs/2024/04/Conversation-Starter-Remove-Stigma.pdf
[P1]: https://support.google.com/googleplay/android-developer/answer/10788890?hl=en
[P2]: https://support.google.com/googleplay/android-developer/answer/13634885?hl=en
[P3]: https://support.google.com/googleplay/android-developer/answer/9893335?hl=en
[P4]: https://support.google.com/googleplay/android-developer/answer/9876937?hl=en
[P5]: https://support.google.com/googleplay/android-developer/answer/14747720?hl=en
[P6]: https://support.google.com/googleplay/android-developer/answer/13327111?hl=en
[P7]: https://support.google.com/googleplay/android-developer/answer/16679511?hl=en
[P8]: https://ai.google.dev/gemini-api/terms
[P9]: https://support.google.com/googleplay/android-developer/answer/13985936
[P10]: https://support.google.com/googleplay/android-developer/answer/14738291?hl=en
[P11]: https://support.google.com/googleplay/android-developer/answer/10144311
[P12]: https://support.google.com/googleplay/android-developer/answer/9858738?hl=en
[P13]: https://support.google.com/googleplay/android-developer/answer/10787469?hl=en
[P14]: https://support.google.com/googleplay/android-developer/answer/15748846?hl=en
[L1]: https://peraturan.go.id/id/uu-no-27-tahun-2022
[L2]: https://peraturan.go.id/id/pp-no-17-tahun-2025
[L3]: https://peraturan.go.id/id/permenkomdigi-no-9-tahun-2026
[L4]: https://pse.komdigi.go.id/tentang-kami
[L5]: https://www.ftc.gov/business-guidance/resources/complying-coppa-frequently-asked-questions
[L6]: https://www.ftc.gov/business-guidance/resources/complying-ftcs-health-breach-notification-rule-0
[L7]: https://www.fda.gov/medical-devices/device-software-functions-including-mobile-medical-applications/examples-software-functions-which-fda-will-exercise-enforcement-discretion
[L8]: https://op.europa.eu/o/opportal-service/download-handler?format=pdfa1a&identifier=3e485e15-11bd-11e6-ba9a-01aa75ed71a1&language=en&productionSystem=cellar
[T1]: https://developer.android.com/develop/background-work/services/alarms/schedule
[T2]: https://developer.android.com/develop/ui/views/notifications/notification-permission
[T3]: https://developer.android.com/media/camera/camerax/analyze
[T4]: https://ai.google.dev/edge/mediapipe/solutions/vision/pose_landmarker
[T5]: https://www.w3.org/TR/WCAG22/
[T6]: https://docs.flutter.dev/ui/internationalization
[T7]: https://docs.flutter.dev/app-architecture/guide
[T8]: https://docs.flutter.dev/app-architecture/design-patterns/offline-first
[T9]: https://www.zetetic.net/sqlcipher/
[T10]: https://developer.android.com/privacy-and-security/keystore
[T11]: https://docs.fleaflet.dev/tile-servers/offline-mapping
[T12]: https://supabase.com/docs/guides/auth/social-sign-in/auth-google
[T13]: https://supabase.com/docs/guides/database/postgres/row-level-security
[T14]: https://supabase.com/docs/guides/auth/auth-mfa
[T15]: https://www.openstreetmap.org/copyright
[T16]: https://operations.osmfoundation.org/policies/tiles/
[T17]: https://operations.osmfoundation.org/policies/nominatim/
[T18]: https://developer.android.com/identity/data/autobackup
[T19]: https://mas.owasp.org/MASVS/
[T20]: https://supabase.com/docs/guides/platform/backups
[T21]: https://docs.flutter.dev/deployment/android
[T22]: https://docs.flutter.dev/testing/integration-tests
[T23]: https://supabase.com/docs/guides/local-development/cli/getting-started
[C1]: https://supabase.com/pricing
[C2]: https://supabase.com/docs/guides/platform/billing-on-supabase
[C3]: https://support.google.com/googleplay/android-developer/answer/6112435?hl=en
