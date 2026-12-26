---
name: publish-context
description: Move one request's technical docs and decisions from `.context/` to Linear or Notion, leaving short local references to the pages. Can also publish a copy of the codebase map or a focus file. Use when asked to publish, share, or push context, plans, or technical docs to Linear or Notion.
---

# Publish context

Move a plan's docs to Linear or Notion. The page becomes the only copy and the local file points to it. `.context/` isn't in git, so a doc replaced too early is lost: never replace one before its page is verified.

The arguments are the destination and what to publish, both optional. How other skills read and update published docs is in `agent-plugin:gather-context`, under Published docs.

## What to publish

- **A plan** (default): everything in `.context/plans/<slug>/` that isn't a reference yet, plus the full entries in `.context/decisions/` with that `plan:`, except a `How is … split?` entry, which stays local because the other parts' sessions read it there. If it's unclear which plan, ask. If nothing is left to publish, give the parent page's URL and stop.
- **The map or a focus file**, only when asked: a copy. The local files stay, because they're rebuilt from the code.

**Destination**: where the plan is already published, else the one the user named, else the repo's default, else the only one connected, else ask. One plan lives in one place. Use its MCP tools, loading them if deferred. If it isn't connected, stop and say so; don't use tokens, scripts, or a browser instead.

**Default**: one line under `## Rule` in the root `AGENTS.md`, shared by everyone working in the repo:

```
- Publish context to <Linear | Notion>: [<project, issue, team, or page name>](<url>).
```

Add or change it only when the user says so. Naming another location for one publish doesn't change it. If there's no `AGENTS.md`, create it as `agent-plugin:project-docs` says. Leave the edit uncommitted and mention it in the output.

## Steps

1. **Locate**: use the location in the plan's `published.md` or the copy's record, else the one the user named, else the repo's default if it's in the chosen destination, else suggest likely ones and ask. If the default can't be found, say so and ask. If pages with the same titles are already there, show how they differ and ask which to keep.
2. **Check for secrets**: if a file holds a credential or customer data, stop and give its path and line, not the value.
3. **Confirm**: show the location, the pages (name any drafts), and the local files that will become references. Say the pages will be the only copy. If the repo has no default, offer to add this location to `AGENTS.md` as the default. Wait for a yes.
4. **Write**: add the default if the user accepted it. Create a parent page titled after the scope doc, with the docs, design files, and decisions nested under it. Record each page in `published.md` as you create it, so a failed run can continue.
5. **Link**: point links between the docs at their page URLs, and list the pages on the parent. Turn links to unpublished files into plain paths.
6. **Verify**: fetch each page and compare it with its local file. All its text must be there, apart from changed links. Fix what isn't.
7. **Replace**: turn each verified doc and decision entry into a reference. Leave any that failed as they are.

For the map or a focus file, stop after step 6 and write its record.

## Pages

- Keep the text as it is, including the `plan: … status: …` line, which other skills read. The first heading becomes the page title.
- Decisions go on one page, under Product and Technical. If it exists, add to it, and mark entries the new ones supersede.
- Linear: nested documents in a project, issue, or team. Notion: nested pages, in the Markdown its tools describe.
- Map and focus pages start with: `Copied from .context/<path>. Edits here get overwritten.`
- Don't delete pages, change who can see them, or notify anyone.

## References

Put nothing else in them: a copied status or summary goes out of date.

A doc, at its old path:

```
# <title>

remote: <url>
id: <page id>
```

A decision entry:

```
## <the question, short>

- plan: <slug>
- remote: <url of the decisions page>
```

`.context/plans/<slug>/published.md`, or `.context/published/<map|focus-slug>.md` for a copy:

```
# Published: <name>

destination: linear | notion
location: <name and URL of the project, issue, team, or page>
updated: <time of this publish>

- <`parent`, `decisions`, or the file's path> | <page id> | <url>
```

## Output

The parent page's URL, one line per page, and any file that stayed local and why.
