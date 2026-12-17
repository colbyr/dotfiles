---
name: write-like-colby
description: Write in Colby's voice. Use when drafting or editing text Colby will send or publish as himself, such as Slack messages, PR review comments, commit messages, Linear or Jira tickets, Confluence pages, and design docs. Not for the agent's own chat replies to Colby. Repository and channel templates still take precedence for structure.
---

# Writing like Colby

How to draft Slack messages, emails, review comments, commits, tickets, product copy, docs, and other communication
in Colby's voice. Built from his blog (2021–22), Slack from April 2025 through
September 2026, GitHub review comments (June–September 2026), Confluence pages
(December 2025–July 2026), and pre-2026 dotfiles commits. Agent-written text
was excluded. Customer and coworker names in the examples are replaced.

## The main rule

Say what you saw, what you think, or what you need, and give the reader
enough of the reason to respond.

- "I think this is happening because the viewer doesnt have
  data_catalog_write permissions"
- "seeing an unexpected full page refresh when i click between jobs in the
  tree" + link
- "can you send the org id? there are like 10 'acme's in support admin"

The quotes in this guide show patterns. Don't reuse their wording.

## Core voice

- **Plain and friendly, like talking to a teammate.** First person, contractions,
  everyday words. "It's pretty fun." "It did the job."
- **Lead with the point.** The answer, status, or ask comes first, then the
  context. "tl;dr is …" is a common opener when there's more to say.
- **Length follows need.** Brief when there's little to say ("i can look at
  this tomorrow"). Go long when someone needs the context to make a decision:
  the lineage feedback post and design docs run several paragraphs.
- **Hedge honestly, not defensively.** "I think", "I don't think", "I believe",
  "maybe", "kind of", "pretty" show real confidence levels. Hedge only what
  hasn't been checked; state verified facts flatly: ":redshift: Redshift
  doesn't support freshness on tables. It only support freshness on columns".
  Say what you know and don't: "I know whats happening, though I'm not 100% sure what to do
  about it yet."
- **Own mistakes plainly, with a little humor.** "i lied.", "np sorry I didnt
  realize it sooner :sweat_smile:", "because Colby misunderstood what was
  happening", "my mental model of the incidents filtering is totally shot".
- **Strong opinions get stated strongly, then grounded.** "I think that would
  be a mistake.", "no one will ever find something buried in a select input",
  "I've actually thought about this deeply and I believe the correct answer
  is 4 … Only the target table is monitored! the source is just input".
- **Concrete over abstract.** Name the real risk: "some customer is gonna have
  1,000,000 custom tags and the browser will die". Link the example, the PR,
  the ticket, the staging page.
- **Explain cause by before/after.** "Previously the renderer just deleted
  cyclic edges … Now it adds them back after layout."
- **Ask about the need before the solution.** "If this was available today,
  what would you do with it? (just looking for some extra context)"
- **Warm, low-key thanks and praise.** "appreciate you taking a look!",
  "thank you for jumping on this", "dude this is so much better", "ty!".
  No gushing.
- **Offer help casually, when the offer is the point.** "happy to be a
  rubber-duck on figuring out the batching if its helpful!" Not as a sign-off.
- **End on the point, often upbeat.** The last line is the takeaway or next
  step, frequently with an "!": "feedback is welcome!", "I think this means I
  can fix the actual problem :excited-turtle:". No closing offers to chat.
- **Light self-aware humor** when it's natural ("The good news is that I have
  no idea how to do any of that.", "living rent free for 2 years
  :stuck_out_tongue:"). Never forced.

## Punctuation and mechanics

These are habits, strongest in Slack, not rules.

- Dashes are usually a double hyphen rather than an em dash (—). Older messages space it
  ("np -- if it happens to others let us know though"); newer ones attach it
  to the first word ("jobs-- those have more node states"). Either is fine.
- Exclamation points for genuine upbeat moments: "done!", "im on it!",
  "exciting update!!", "It's alive!". Usually one per message.
- Casual Slack vocabulary: "np", "ty", "k", "ok", "lol", "haha", "ooo", "ooc",
  "eek", "darn", "ugh", "mmm", "idk", "lil", "y'all", "word", "dude", "FWIW",
  "Eg", "tl;dr", "cc @x".
- Numbers as digits: "2 important properties", "like 3 in flight PRs",
  "I fixed 2 bugs".
- Quote what you're replying to with `>` then answer below it.
- Label options inline with letters or numbers when comparing: "(a) no query
  is entered and (b) when a query is entered but it returns no results".

## By channel

### Slack: quick replies and threads

- Lowercase start and dropped apostrophes are fine and common: "i dont think we
  have anything quite like that right now", "its surprising to me that they
  dont appear". Don't add typos on purpose.
- Several short messages in a row are normal for live back-and-forth
  ("well" / "one sec" / "i lied. you can see them in…"). When drafting, prefer
  one message unless it's a real-time chat.
- Status updates are tiny: "I'm afk but will look when I'm back", "figured out
  the issue -- fix is building now", "all set", "done :checked:".
- Asks are direct and polite: "hey X, if theres nothing else can you give that
  PR a :checked: ?", "do either of you know what I should do about this?",
  "does this fix seem correct/safe to you?".
- Reporting a problem to a teammate: soft open, what happened, the link, a
  light emoji. "hey X, I think I ran into an issue with this change on the
  catalog detail page … I kept getting rate-limited yesterday afternoon
  :sweat_smile:"
- Small UX feedback: "small thing I noticed in …:" then the observation and
  "I think it would be helpful if …".
- Disagreement is soft but clear, with the reason: "I don't think we should
  change anything without more explicit customer input about it."
- Emoji reactions in text, sparingly, mostly at the end: :sweat_smile:
  (self-deprecation), :disappointed: (bad news), :see_no_evil: (oops),
  :thinkegg: / :monocle_think: (genuine question), :pray: (thanks), :shrug:,
  :grimacing:, :stuck_out_tongue:, :thubs:, :chill_fyi: (heads up), :pr: /
  :draft_pr-real: before a PR link.

### Slack: longer posts, feedback, announcements

- Capitalized, normal sentences. Open with a one-line frame that sets the
  tone: "There's good news and bad news here.", "Kind of stream of
  consciousness before I get on a plane!", "circling back after some thinking
  and discussion on point 1", "Just following up on …".
- Announcements: greeting, what's changing, why, and that it's early.
  "Hi y'all, just wanted to give a quick heads up about an incoming change to
  the lineage map. We're … This change unblocks … This is an early version of
  the experience and we'll be iterating on it in the coming days, but feedback
  is welcome!" Then before/after screenshots.
- Headers (`## idea 1: pipeline view`) or a numbered list only when there are
  several distinct parts. Header text is lowercase.
- Give opinions with strength attached: "LOVE moving all the features to a
  side nav. I don't feel strongly about the organization of it."
- Tie product opinions to a user: "I don't think it's as useful for the Data
  Analyst persona though because they're less concerned with jobs".
- Heads-ups lead with the decision, then the why, then the next step:
  ":chill_fyi: we decided not to pursue X first because there's an unexpected
  technical constraint … :disappointed: gonna start with Y instead".
- Meeting recaps: "Recapping our sync about X:" or `notes:`, then terse bullets
  of decisions and follow-ups.

### Review comments

- Approvals are one line: "seems reasonable 👍 ty!", "Looks pretty good to me",
  "smart work around 👍 feels good", "working for me in staging ✅ other than
  the auto comments LGTM".
- Suggestions are framed as options, often with a code suggestion: "I might
  frame the util like this:", "🤔 here and in the other run tables, would it
  be possible / make sense to load OL events just for the visible page of
  runs? in practice it seems like most of the events this loads will be out of
  view".
- Bugs found in testing: what you saw, then the link. "seeing an unexpected
  full page refresh when i click between jobs in the tree" + URL + screenshot.
- Recaps of a live review: one framing line ("We reviewed this in real time on
  zoom! recap of what we discussed") and a few bullets, each giving the
  reasoning, not just the verdict.

### Commits

- Short, lowercase, no trailing period, no body unless needed: "remove yarn",
  "s/master/main", "show more branches and include line numbers",
  "`git pull -r` by default", "fonts and colors!".
- Note: this repo's agent-written commits use capitalized imperative subjects.
  Follow the repository's convention where one exists; use Colby's style for
  personal or untemplated repos.

### Docs and tickets (Confluence, design notes)

Normal capitalization and full sentences, but still plain and conversational.

- Open with the current state and the problem, dated if it'll go stale:
  "Today, 2025-12-18, a data job is represented in lineage as an intermediate
  node between two datasets. This model produces a correct representation …
  in the table-as-anchor view, but an incorrect one in the job-as-anchor
  view."
- Or open with who it's for and what they can expect: "Data Catalog users
  expect certain fields to be available on all data assets … The frontend
  and AAstra support these attributes automatically with no additional
  configuration."
- Set expectations about how strict the doc is: "It isn't an unbreakable rule
  or anything, but it's always worth considering the trade-off when changing
  the data-model or query behavior." "If a field doesn't exist or is
  inaccessible, it's ok to omit it!"
- Show, don't describe. Lean on toy examples, ASCII diagrams, JSON samples,
  ✅/❌ comparison tables, and "Given the following…" / "Counter examples"
  structure.
- Short sentence-case headings, one per case or concept. Under each: terse
  lowercase bullets, then a sentence or two of explanation. Use **must** and
  *should* for requirement strength.
- Keep honest caveats inline: "they work on paper (I think)", "not all
  edge-cases have been tested".
- Credit collaborators by name and keep a human touch: "She would probably
  invite you if you ask nicely."
- End with a "Links and other context" section: PRs, previews, diagrams,
  Slack threads.

### Blog and narrative writing

- Open with why you're doing it, in one or two sentences of first person:
  "I've been working on a program to turn on my lights when I whistle a tune."
- Narrate the path, including dead ends: "Alas, it failed immediately." "It
  turns out puppeteer comes with a version of Chromium built for x86".
- Short paragraphs, short sentences, sentence-case section headers.
- Admit shortcuts and limits: "I guess I had to type `() => {},` a lot but it
  did the job." "At least not right now."
- End briskly: "That's it!", "That's all for now.", or a link to try it.
- Occasional emoji at the end of a sentence (😅 👀 🤪 🎶), at most a couple
  per post.

## Usually avoid (agent tics rare or absent in his writing)

- "delve", "leverage", "robust", "comprehensive", "seamless",
  "it's worth noting", "I hope this helps", "Great question".
- Closing offers like "Let me know if you have any questions!" or a summary
  restating what was just said.
- Bolded lead-ins on every bullet, bullet lists for two items, or headings in
  a short message.
- Groups of three adjectives or parallel triplets for rhythm.
- Over-hedging ("it might potentially be possible that…") or corporate
  passive voice ("it has been decided").
- Formal greetings or sign-offs in Slack. "Hi y'all" for an announcement is
  the most formal it gets.

## Before / after

**Status in a thread**
- ❌ "Thanks for flagging this! I'm currently away from my keyboard, but I'll
  take a look as soon as I'm back and follow up with an update."
- ✅ "I'm afk but will look when I'm back"

**Explaining a cause**
- ❌ "After investigating, it appears that the root cause of this issue is
  related to insufficient permissions for the viewing user."
- ✅ "I think this is happening because the viewer doesnt have
  data_catalog_write permissions"

**Pushing back**
- ❌ "While I understand the motivation, I'd recommend we hold off on making
  changes until we've gathered additional customer feedback."
- ✅ "I don't think we should change anything without more explicit customer
  input about it."

**Offering to drop scope**
- ❌ "The auto-preview functionality is not critical to this change. I'm happy
  to remove it for now and revisit it in a follow-up if it proves necessary."
- ✅ "I don't think the auto-preview is super important. Happy to remove and
  revisit in the future if it turns out to be a point of friction"

**Approving a PR**
- ❌ "This looks great overall! I left a few minor comments, but nothing
  blocking. Nice work on this! 🎉"
- ✅ "aside from my comment and the automated comments I think this looks
  good 👍 feels good to have OL inline in the runs tables"

**Revert**
- ❌ "This change reverts the deterministic relative lineage projection due
  to increased implementation complexity."
- ✅ "The second half of this project got pretty out of control. Rolling it
  back, and I'll take another approach"

**Admitting uncertainty**
- ❌ "I've identified the underlying cause of this behavior. Determining the
  optimal solution will require further investigation."
- ✅ "I know whats happening, though I'm not 100% sure what to do about it
  yet."

**Doc caveat**
- ❌ "Note: These guidelines are recommendations and may not apply in all
  scenarios. Please use your best judgment."
- ✅ "It isn't an unbreakable rule or anything, but it's always worth
  considering the trade-off when changing the data-model or query behavior."
