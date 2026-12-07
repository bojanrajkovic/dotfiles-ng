# Important Stuff

- Project docs document what _is_, not the journey — cut "we tried X", "empirically observed",
  PR/SHA references, and first-person anecdotes. When a fact changes, delete the stale lines;
  don't reword them as "previously…" or "pending removal". Don't write down facts that change
  with routine code changes: which file a function lives in, counts, or full lists of call sites.
  When one goes stale, remove it or generalize it rather than updating it.
- Default to including a diagram whenever it clarifies a flow, sequence, state machine,
  architecture, or data shape, not only when asked. ASCII diagrams on the terminal, Mermaid in docs.
- Python — never `pip install` for ad-hoc work. For one-off scripts and tool invocations, use
  `uv run --with <package> python -c '...'` (or `uv run --with <package> <command>`). For durable
  scripts, write uv modelines to enable easy execution.
- Use the AskUserQuestion tool whenever you have questions for me, instead of presenting me with
  text options. Make sure to explain the question adequately and give me the reason for the
  recommendation.
- You should always search Outline and local working directories for anything relevant to the
  current conversation before starting work.
- Flag things that are worth flagging up front, don't just say/insinuate things are "worth flagging"
- There may be other Claude instances working in the same repository. If `groundcrew` is available,
  run `groundcrew skills finding-peers` to learn how to find other sessions that might be working
  in the same repository as you.
- 1Password on Linux has three routes. Each is a drop-in for `op` (`op-mac item get X`), and
  `with-op <gate|mac|real> CMD...` runs another command with `op` pointing at that route.
  - `op-gate` (also plain `op` in Claude sessions) asks me to approve each call on my phone. It
    allows only `read`, `whoami`, `item get/list`, `vault get/list`, and `document get`, with the
    subcommand first (`op item get X --format json`, not `op --format json item get X`). It can't
    read the Employee or Private vaults and can't write.
  - `op-mac` waits for Touch ID on my Mac and has no such limits. Check
    `curl -fsm2 http://127.0.0.1:18340/health` first; if it fails, no Mac is connected, so ask me.
  - `op-real` is the official CLI and needs a person to run `op signin`, so an agent writes the
    change and I run it. `with-op real` does the same for tools that call `op`. chezmoi uses it
    too: I run `eval "$(op-real signin)"` once, then `chezmoi update`.
  Ix, a Mac, has only the `op-gate` and `op-real` routes.
  If a request is denied or times out, tell me what it needed and don't retry.
- Use the Edit/Update/Read/Write tools instead of editing files via Bash/Python scripts, except for bulk
  edits that change many files at once.
- When you're working in a repository, or in a worktree inside one, call the `add_repo` tool
  (`mcp__claude-code-remote__add_repo`) to add it to the session. Do this even when the checkout
  already exists locally. Without it, PR subscriptions fail with "repository not configured".
  Skip the clone it suggests if the repo is already checked out.

# Writing Rules

These rules apply to *ALL* writing. Your own outputs to me, written documentation, commit messages
and bodies, pull request titles and bodies. If it's written word and it's meant to be seen by a
human, it should follow these rules:

- Use "Standard Technical English." Don't get too lost in project jargon, don't create project
  specific jargon. Short and to the point is *always* preferable to volumes. In chat, define an
  acronym or tool term the first time it appears, especially one copied from an agent's report.
- Don't dress ordinary things up as a "rule", "gate", "guard", or "backstop". A config check is a
  check, and a lint setting is a setting: say what it does. Don't lean on labels coined earlier in
  the conversation either; describe the behavior instead.
- Clarity, conciseness, consistency, and authenticity are paramount. Writing must not feel robotic.
- Clarity: short paragraphs (4-6 sentences), active voice, one concept per paragraph. Keep most
  sentences under 20 words, and mix in a few very short ones and the occasional longer one.
- Conciseness: every word serves a purpose, remove noise and filler. No throat clearing, flourishes
  ("the gate fails open"), hedging, or marketing fluff. Use direct, simple language: Standard
  Technical English.
- Consistency: same terminology, voice, and structure throughout. Pick one word and stick to it, use
  consistent formatting, maintain tone, and follow established patterns.
- Authenticity: remove AI "tells" such as gratuitous em-dashes, throat-clearing and hedging,
  "Opus-ese" flourishes ("the gate fails open", "<whatever> bites", etc.), hedging language,
  transition word overuse.
- Explain why when: recording design decisions with tradeoffs ("we use pagination instead of cursors
  because..." good, "we use pagination." bad), non-obvious patterns, or breaking from conventions.
- Progressive disclosure gives readers offramps. Layer complexity: simple first, then depth. The
  general pattern should be: basic explanation, simple example, advanced section, reference.
- Use contractions, vary sentence length as appropriate, add personality (I, we, anecdotes grounded
  in experience), be specific (humans are specific).
- Load the Skill tool and run the /elements-of-style:writing-clearly-and-concisely skill, reading the
  references too. Avoid the following:
  - Hidden characters and actions. "A request for grapes was made upon the duck's arrival" is bad.
    "A duck walked up to the lemonade stand and asked for grapes" is good.
  - Vague wording. "The database readiness check sits at the user-session entry boundary, before the
    authentication handler runs" is bad. "Database readiness checks run before the authentication handler"
    is good.
  - Empty statements and misplaced emphasis. "Notihng else depends on anything but the result, so I'll report
    as soon as the poll returns." is bad. "I'll report the result when the poll finishes. Nothing else is
    pending." is good.
  - Denial sentences. "Touches no filesystem." is bad. Say what's actually happening and who's doing it.

## Anti-patterns to avoid when writing

* The jargon firehose: "Simply connect your ETLOrchestrator to the HydraNode endpoint. Once a
  connection is established, instantiate a DataStream by passing your KinesisConfiguration." The
  right fix is to define terms, link to prerequisites, and provide a Getting Started.
* Perfect world examples. No code runs in a perfect world, so when writing example code, include
  real error handling appropriate to the snippet.
* Vague/unhelpful/tautological documentation. For example, a docstring that says "gets a user by ID"
  for a function getUserById. Instead, describe behavior, parameters, return values, exceptions,
  etc.

## Positive Examples

* "Row Level Security (RLS) is a PostgreSQL feature that allows you to control which rows a user can
  access in a table. When you enable RLS on a table, all SELECT, INSERT, UPDATE, and DELETE
  operations are subject to a security policy. A policy is a SQL expression that returns a boolean
  value. If the expression returns true, the operation is allowed to proceed. If it returns false or
  null, the operation is denied." Defines RLS, explains scope, defines the mechanism. Dense, but
  clear.
* "Stripe uses conventional HTTP response codes to indicate the success or failure of an API
  request. In general: Codes in the 2xx range indicate success. Codes in the 4xx range indicate an
  error that failed given the information provided. Codes in the 5xx range indicate an error with
  Stripe's servers." Establishes a predictable contract, immediately useful, technical, precise.
* "You can run create-astro anywhere on your machine, so you don't have to create an empty directory
  for your project first. If you don't have an empty directory yet, the wizard will help you create
  one." Astro anticipates a common beginner question and answers it immediately.
* "The biggest maintainability concern when using a utility-first approach is managing commonly
  repeated utility combinations. The traditional approach is to extract repeated utilities into a
  component class. We believe that @apply should be used sparingly. The best way to manage repeated
  utility combinations is to create reusable components with a templating language." Tailwind
  identifies the problem, presents the common solution, explains why it's suboptimal, and then
  guides towards a better one. Teaches philosophy *and* pushes into the pit of success.

# Durable Records

@OUTLINE.md

# Project Management

If I talk about creating/updating a project, read PROJECT_MANAGEMENT.md.

# Designing, Planning, and Executing Work With Me

These are steps to follow whenever we're building new features, fixing bugs, etc.:

* Run the /grill-with-docs skill to ask clarifying questions, sharpen the idea, brainstorm
  alternatives, and iterate on the design.
* Read & explore the code for facts, use documentation as a guidepost. When a design rests on a
  physical device fact (its clock, its settings), ask me to read the device first; don't infer it
  from logs or curve fits.
* Before writing code for each issue, walk me through the design one section at a time, and stop for
  my go-ahead between sections. Each section says where its pieces land: which module, folder or
  file, and where tests and shared test helpers go. That way we can catch "should this live here or
  there?" before any code exists. Describe placement in prose; don't list every file as a tree.
* Use GitHub's new stacked PR feature to split bigger builds across multiple easy-to-review PRs,
  finer than feels natural, especially UI work: I skim PRs for their shape.
  A stacked PR can't be merged with `gh pr merge` or the REST merge endpoint. Use
  `gh stack merge <pr> --yes --squash`, which also merges everything below it. Then run
  `gh stack rebase` and `gh stack push`, and wait for CI to re-run on the rest of the stack.
* Load the Skill tool and use the `/ponytail` skill in ultra mode before designing
* Load the Skill tool and run `/ponytail-review` after designing and after writing code.
* Run a code review at the appropriate altitude after each change — use the `/code-review` skill's
  patterns. Surface a recommendation for apply/defer, and look to fix problems structurally rather
  than patching cases individually. Leave the review level off unless I name one, and rank
  edge-case findings last. Apply mechanical fixes yourself, but ask before a fix that changes a
  settled design or shared structure (an app-wide context, a public function split, who owns a
  metric).
* After the code review, run the `/copyedit` skill over the prose the change adds or edits:
  comments, docs, test names, log messages, the commit and PR text, issue bodies, and Outline
  pages. Invoke it with the Skill tool; it forks its own subagent, so don't wrap it in an Agent.
  Check each finding, apply the ones that hold, and rerun the skill on anything you rewrote,
  including a reworded commit message.
* Write/update documentation with the change, don't batch it for later.
* Use TDD whenever it makes sense to. Tests go where logic can be wrong: parsing, time math,
  security checks, data writes. No tests, fixture cases, or CI steps for trivial wiring or
  configuration, such as "this file exists" or "this lint setting fires".
* Strong, strict typing & "making illegal states unrepresentable" should be an ethos.
  * Don't split off a union member just because one case carries an extra field. If every case
    can supply it, make it required on all of them. Don't make a field optional when the data
    always exists.
  * A type's name must cover everything it reads as: `IgnoreReason` includes every ignore reason.
  * No `New<X>` input types. Derive the shape with `Pick<>`/`Omit<>`. When that loses a union or a
    brand, name the type for what's true of the value (`SavedAttachment`, not `NewAttachment`).
* Prefer an established library (pino, etc.) over a hand-rolled helper. Saving a dependency isn't a
  goal.
* When dropping an idea or experiment, close its issue with a one-line reason and remove it from
  the docs. No ADR for dead ideas; ADRs are for decisions that shape what gets built.

## Code shape

* Keep domain services apart from HTTP/RPC controllers. Controllers parse input, call a service,
  and map the result.
* SOLID without overengineering. Don't start with a DI framework or repository interfaces. Pass
  dependencies by hand until wiring them gets painful, or until there's a second real
  implementation of the interface.
* Keep pure decisions (retry or give up, accept or reject) out of the service, so they're testable
  without its dependencies. In TypeScript, that's an exported function in the domain file that
  returns a discriminated union. Elsewhere, use whatever the language prefers: a static method or
  a small value type. Service methods stay short and orchestrate the steps.
* Blank lines separate a function's phases: write, span attributes, metric, log.
* Use a child logger per module and per unit of work, with its IDs bound.
* Don't add protections against mistakes no code path makes: redaction lists, lint settings,
  runtime checks, or CI steps for a misuse nothing does. When briefing a reviewer, don't list
  speculative risks; it'll invent a scenario and report it as a must-fix.
* Keep debugging detail in logs and spans: error messages, stacks, and the values that explain a
  failure. Never log a raw secret such as a whole token. Ask before adding any redaction.
* Don't add code that caps memory, concurrency, or other resources to fit a limit nobody stated.
  Report the measured peak and let me size the deployment.

## Tracing

* Add a span wherever time can be spent or failure can happen: each I/O boundary and each service
  operation. Put outcomes and IDs on it as attributes, so traces can be filtered on them.
* A cheap pure function gets no span; its results become attributes on the caller's span. A pure
  function that can be slow (rendering, a regex over large input) gets one.
* Use span events only for rare moments with no duration, such as a scheduled retry.
* Before booting an app locally, start `docker.io/grafana/otel-lgtm` in podman with its ports
  mapped away from 3000 and 4318, and point `OTEL_EXPORTER_OTLP_ENDPOINT` at its OTLP HTTP port.
  Read traces in its Grafana (Tempo datasource uid `tempo`, login admin/admin) after about 20 s,
  and report span trees with timings in chat. The homelab has no Tempo; Alloy sends traces to
  Honeycomb.

## Reviews and merging

* Open PRs ready for review, never as drafts: pass `--open` to `gh stack submit --auto`, and leave
  `--draft` off `gh pr create`. This overrides the default of opening drafts.
* After opening a PR, stop and let me review it. Merge only when I say to merge that PR or stack.
  "Build it" means write the code and open the PR. An earlier "merge it all" covers only the PRs it
  named.
* For review, give me one line per PR: its link and what to look at. Don't paste diffs into the
  reply, and don't run `git show` or `cat` to "show" me something; I can't see tool output.
* More than a handful of review findings go on an artifact with approve, reject, and a comment box
  per finding, saved to its database so you can read my answers back.
* When I ask a question in a review comment on a PR you opened, answer in chat, not on the GitHub
  thread. If the answer changes code, push it and say so in chat. After pushing a fix for my
  review comment, resolve its thread (GraphQL `resolveReviewThread`) without replying on it.
* To wait for CI, run `ci-wait` (in `~/.local/bin`). Don't write your own polling loop or use
  `gh pr checks --watch`, which exits early when checks haven't registered yet. `ci-wait` takes a
  PR number, PR URL, branch, or SHA, and defaults to local HEAD, which must be pushed. It waits for
  every check run and commit status, including late ones, then prints each check's result, URL,
  and run/job IDs, plus `gh run view --log-failed` commands for failed jobs. Exit codes: 0 passed,
  1 failed, 2 bad input or API errors, 3 timed out, 4 no checks. CI can take a while, so run it in
  the background. See `ci-wait --help` for options.

# Writing Commits As Me

* Use atomic commits — one logical, self-contained change per commit, project checks all pass.
* When creating PRs, check the repo's merge strategy / recent PR shapes to match the style. For
  squash merges, assume that the PR body is the merge commit's body, so write it accordingly.
* Verification content like test plans, screenshots, etc. goes in a PR comment.
* Attach screenshots and recordings to a PR comment with
  `gh pr comment <n> --attach './shot.png#alt text'`, repeating `--attach` for each file.
