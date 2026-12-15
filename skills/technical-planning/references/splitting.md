# Splitting a change

When a change won't fit the limits of its docs, or bundles separate changes, propose splitting it into parts. Each part gets its own docs, short enough to approve in one read, and the user can plan parts at the same time. It's a suggestion: never split without a yes, and never cut what the approver needs just to avoid asking. Splitting after a doc is approved means redoing it, so the later the doc, the surer you need to be.

## Find the parts

- Split by outcome: each part is worth shipping even if no later one is, and its scope fits the limit. "The API" and "the screens" aren't parts; "invite people" and "limit what each person can do" are.
- Keep together what rests on the same hard-to-undo choice, such as how the data is stored.
- If the request needs something the code lacks, such as sign-in before sharing, that's a part, and it goes first.
- Use as few parts as fit, usually two or three.
- Name each part after its own outcome, the first one too, as a slug of 3–5 kebab-case words. The first part keeps the current `<slug>` once a doc, or a decision other than ``Which docs does `<slug>` need?``, uses it.
- If nothing splits this way, say so and recommend keeping it as one.

## Propose

Say why, from what you found: what you counted when it's too big (the things that ship, or a draft's words), or else the separate problems or the missing piece. Don't guess from how big the request sounds. Then show the parts, the one to do first on top:

| Part | What ships | Building needs | Planning can start |
|---|---|---|---|
| `<first-slug>` | <what people can do once it ships> | nothing | now, in this session |
| `<other-slug>` | <…> | nothing \| <what it uses from which part> | now \| now, but its design waits for `<first-slug>`'s design \| once `<first-slug>`'s scope is approved; with the reason |

A part's planning waits only for choices it builds on that another part hasn't made yet, and never for the other part's code:

- Its scope waits for the other part's scope when it builds on what that part ships, such as who counts as a member, or what's on a dashboard.
- Its design waits for the other part's design when it builds on how that part works, such as how a dashboard is stored.

Then ask with AskUserQuestion, both questions in one call, your recommendation first:

1. Split it like this, or keep it as one? For keeping it, give the length the scope would need, such as about 1,600 words.
2. Where to plan the parts that can start now: in parallel sessions (recommend this), or later? Leave this out if every other part has to wait.

## If they split it

1. Log it in `.context/decisions/product.md` first, since the other sessions read it there. The heading is `How is <the request, in a few words> split?` The answer has one line per part: its slug, what ships, what building it needs, when its planning can start, and any approved checks that move to it, word for word. Its `plan:` is the first part's slug.
2. Narrow this session to the first part. If nothing but the focus file and ``Which docs does `<slug>` need?`` uses the current `<slug>` yet, use the first part's slug from now on: rename the focus file to match, log that entry again under the new slug with the user's choices, and mark the old one superseded. Its scope names the other parts under Out of scope, with their slugs. If it already has a scope, update it with the `agent-plugin:write-technical-scope-doc` skill and get it approved before going on.
3. Write each part a prompt that works on its own, the first one too, so it can be resumed:

   ```
   /agent-plugin:technical-planning <what ships, in the user's words>. This is `<other-slug>` in "<the entry's heading>" in .context/decisions/product.md.
   ```

   - **In parallel**: if you have a tool that opens sessions, start one for each other part that can start now, in this same checkout: `.context/` isn't in git, so a new worktree or a cloud session won't have it. Otherwise, give each prompt in its own code block to paste into a new session opened in this folder.
   - **Later**, or a part that waits: give the prompt and say when it can start.
4. Go on with the first part. When an approval here is what another part waits for, say that part can start now and offer it the same way.

## If they keep it as one

If they said so up front, don't ask: tell them the length it needs. Log the choice and the length under the same heading. That length is the limit you work to and give reviewers. Don't propose a split again unless the change grows.
