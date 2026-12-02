---
name: write-example
description: Write or revise an example for a kata in examples/.
---

# Writing Examples

## Organization

One example per kata, at `examples/<kata-slug>.md` (e.g. `examples/001-assumption-inventory.md`). Each example must stand alone, so readers understand the situation and actions without extra background.

Before writing or revising an example, read `katas/<kata-slug>.md` and identify:

- The trigger, which is the situation that prompts the behavior.
- The behavior the reader practices.
- Every action the kata's instructions require.
- The closing principle, which explains why the behavior matters.

Also read every existing example in `examples/`. Make each new example unique, so it does not repeat a situation, setting or approach that another example already uses.

The story shows the trigger, and `## A Second Look` shows the behavior and every action applied to the story. Do not restate or explain the kata's instructions.

## The System

Every example takes place at a company that builds a learning management system (LMS). Set each example in a different part of it, and keep these facts the same everywhere:

- Customers are companies. Each one has its own portal, where portal admins assign courses and learners take them.
- A course is made of units, such as videos, documents, and quizzes. Learners are enrolled in courses, and the system tracks their progress.
- A learner who finishes a course gets a certificate, stored as a PDF.
- Portal admins see reports and an audit log of changes in their portal.
- The app is a web application backed by a single main database. A job queue with its own worker runs background work, such as emails and nightly reports.
- Files, such as videos and certificates, live in a file storage service. Course search runs on an internal search service.
- The cast's team builds the product. A separate platform team owns the servers, the database, and the feature flag service.

## Frontmatter

Required YAML fields, in this order:

- `kata`: the kata's filename in `katas/` without the extension.
- `description`: one plain-language sentence giving useful context. It must not repeat the title or be promotional.
- The description must be accurate about what the ticket or change does.

```yaml
---
kata: 001-assumption-inventory
description: A refinement discussion involving uncertain access rules.
---
```

## Structure

Every example has the same shape, and only the H1 is specific to the example:

1. An H1 with a short title naming the concrete situation, not an insight or outcome.
2. The story, directly under the H1 with no heading.
3. `## A Second Look`.

```markdown
# Soft Delete for Projects

<the story>

## A Second Look

<the moments in the story where the kata applies>
```

### The Story

A short story taken from ordinary work in an engineering team and centered on an architectural issue or a non-functional requirement. A named person meets the kata's trigger. The story must:

- Show the trigger through concrete cues the reader will meet in their own work, such as something said, read or seen, so the reader recognizes the moment when it comes up.
- Include the easy path the characters take, such as a quick estimate or a review comment typed on reflex. It comes from understandable reasoning, such as a familiar habit, an overlooked assumption or an unjustified conclusion, and a competent engineer would plausibly take it. Do not judge the easy path or the person, and do not make it a straw man.
- Be neither a failure story nor a success story.
- Be unique, interesting, practical and relevant to the kata.
- Be something a mid-level software engineer meets in their day-to-day work, such as refinement, a code review, debugging, planning, an implementation decision or a team discussion.
- Never be thin. The narration shows what the people know, what they think and why the work matters to them.
- Write dialogue the way fiction does, with quotation marks and speaker tags, and give each speaker's line its own paragraph. Never put a bold speaker name in front of a line.
- Apart from the LMS, avoid specialized business domains, unfamiliar products, unusual organizational structures and complicated infrastructure unless the situation cannot work without them.
- Stay undramatic, with no production disasters, artificial urgency, invented conflict or implausibly high stakes unless the behavior requires them.

What `## A Second Look` shows someone writing must:

- Perform every action the kata requires. Do not substitute a related technique, skip an action or expand the exercise into a different activity.
- Use only information from the situation or introduced in what they write.
- Show an appropriate response, not the only correct one.
- Select the observations that matter most. The person is competent but not unusually perceptive, and does not catch every possible concern or edge case.
- Stay within the exercise, without implementation detail or solutions to problems outside its scope. An assumption inventory, for example, identifies what is taken for granted and flags what could invalidate the approach, and it does not turn into an architectural design.
- Keep the uncertainty, compromises and imperfect information of real work. Questions can stay unanswered and decisions can stay pending.

Architectural issues and non-functional requirements to draw from include:

- Performance and latency
- Scalability under growing load
- Reliability, retries and failure handling
- Availability and degraded operation
- Data consistency and integrity
- Security and access control
- Privacy and data retention
- Observability, logging and alerting
- Maintainability and coupling between modules
- Backward compatibility and API versioning
- Schema changes and data migrations
- Caching and stale data
- Testability
- Deployment and rollback
- Running cost

Do not interrupt the story to explain the technique or state the lesson.

### A Second Look

Prose that walks through the moments in the story where the kata applies and makes obvious why it is relevant at each one. The moments themselves are never a list. What someone could write at a moment appears as plain text or a plain list, exactly as it would appear at work, such as a ticket comment, a review comment, a message or a decision statement.

It never claims the kata would have prevented a problem or changed the outcome, because the story does not establish that anything went wrong. The kata is a proactive measure.

## Language, Tone, and Style

Follow the writing rules in AGENTS.md. The rules below cover what examples need in addition. Never use code fences in an example, and never use the word "kata" in an example.

### Practical and Grounded

- Write for experienced software engineers who prefer direct, practical communication. The voice is an experienced colleague describing an ordinary situation at work.
- Use plain, specific language, with no corporate terminology, marketing language, motivational writing, artificial enthusiasm or unnecessary formalism.
- Make the writing obvious and specific, never vague.
- People act like real colleagues, with reasonable motives, incomplete information, competing priorities and understandable reasons for their decisions.
- Characters speak like colleagues, not instructors delivering a prepared lesson. Do not insert explanatory commentary into dialogue or polish it into a training script.
- Always name people with one of these names, and keep each name's role in every example:
  - Alice: engineer who knows the frontend.
  - Bob: senior engineer who built much of the system.
  - Charlie: newer engineer, 3 months on the team.
  - Dave: admin in a customer's portal.
  - Erin: product manager and the only non-engineer on the team.
  - Frank: member of a customer's portal.
  - Grace: support agent who forwards customer complaints.
  - Heidi: engineer on the platform team, which owns the servers and shared services.
  - Ivan: IT contact at a customer company.
  - Judy: auditor who reviews a customer's access records.
  - Mallory: engineer who reviews code and takes the support rotation.
- When characters estimate work, they use `small`, `medium` or `large` in backticks, never S, M, L or story points.
- Never use the same word for 2 different things, such as "team" for both a customer's team and the engineering team.

### Facts, Assumptions and Decisions

Keep these distinct in the narration and in the characters' reasoning:

- Established facts are what the situation states.
- Assumptions are what a character takes to be true without establishing it.
- Open questions are information that still needs clarification.
- Conclusions are what follows from the available information.
- Implementation decisions are choices about how to solve the underlying problem.
- Phrase an assumption as something taken to be true about users, data, or the system, never as what the change will do.

Do not present an implementation decision as an assumption, or one possible implementation as technically necessary while other approaches remain open. Do not silently turn an open question into a fact, and do not treat a proposed solution as evidence that the assumptions behind it hold. Apply the same discipline to whatever the kata's instructions ask for.

### Technical Accuracy

Every technical claim must be defensible from the facts in the example and generally established technical knowledge. Take particular care with claims about:

- What an existing system can or cannot do.
- Whether a requirement demands a particular implementation.
- What guarantees an implementation provides.
- Behavior under retries, failures, concurrency or unusual conditions.
- Whether a change needs additional infrastructure or data structures.
- What follows from a decision.

Distinguish "requires", "might require" and "could be implemented using". Do not imply that one implementation is the only possible solution without justification, and do not claim an approach prevents a failure when it only reduces the risk. Include technical detail only when it matters, never to show expertise. Accuracy matters more than making the example look elegant or decisive.

- Every detail the story shows, such as a sample message or screen, must be possible to build from the data the story says exists.
- Do not say a limit rules out an approach unless the story says what the limit measures.

### Sentence Rhythm

Vary sentence length naturally and combine related thoughts into complete sentences, so paragraphs develop connected ideas instead of listing disconnected assertions. Keep the language concise without becoming abrupt, and do not cut useful context or qualifications just to save words. Avoid:

- Monotonous runs of short, punchy sentences or one-line paragraphs.
- Long sentences padded with filler.
- Artificial rhetorical contrasts and repetitive sentence openings.
- Dramatic fragments used for emphasis.
- Slogans, punchlines, pseudo-profound observations and formulaic lines built to sound memorable.
- Ending a section with a summary or a statement of what the reader should have learned.

Also:

- Every paragraph has 2 or 3 sentences. Avoid one-sentence paragraphs, and use at most one per section, for emphasis and clarity, such as the sentence that introduces what someone could write. Lines of dialogue are exempt.
- Every paragraph does 1 or 2 jobs at most. Never use a comma or a connector such as "and" or "so" to fit more jobs into its sentences.
- Never write monotonous paragraphs. Consecutive paragraphs of the same length are not allowed.
- Use prose only where it fits.
- Use a mix of prose, lists, and other formats.
- Never change tenses.
- Never use the first person.
- Use the Oxford comma.

## Length and Density

Keep examples compact enough to follow without losing the thread. There is no fixed word count, since situations need different amounts of context and output. Include enough detail for credibility and understanding. Add no intro or conclusion that repeats the story.

## Editorial Review

Review substance before prose. If the scenario or reasoning is flawed, fix that instead of disguising it with better writing. Before accepting an example, check:

1. **Fidelity**: Does it demonstrate the exact behavior and actions specified in `katas/<kata-slug>.md`?
2. **Accessibility**: Could an ordinary software engineer understand the situation without specialized domain knowledge?
3. **Realism**: Would competent colleagues plausibly behave and communicate this way under the stated constraints?
4. **Logical consistency**: Are facts, assumptions, questions, conclusions and decisions clearly distinguished? Does what `## A Second Look` shows someone writing use only information from the situation or introduced in it?
5. **Technical correctness**: Is every technical statement defensible, with alternatives and uncertainty acknowledged where they matter?
6. **Focus**: Does what `## A Second Look` shows someone writing demonstrate the behavior without becoming a general analysis or an engineering solution?
7. **Easy path**: Does the story include an easy path a competent engineer would plausibly take?
8. **A Second Look**: Does `## A Second Look` point to moments in the story and make no claim about prevented outcomes?
9. **Natural language**: Does the text read like ordinary professional communication, with varied sentence structure and no artificial rhetorical emphasis?
10. **Economy**: Does every sentence carry information needed to understand the situation or the behavior?

When the example already meets these, leave it as it is instead of manufacturing changes.

## Editorial Standard

An example should help a software engineer recognize a familiar situation and see what applying the technique looks like in practice. It should be ordinary enough to be credible, specific enough to be useful and precise enough to withstand scrutiny. Prefer a convincing account of everyday work over an impressive narrative. Polished writing is not useful guidance, and a memorable conclusion is not meaningful insight.
