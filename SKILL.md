---
name: bobshop
description: Search BidOrBuy listings for second-hand DVDs. Use when asked to look up a movie on BidOrBuy, Bid or Buy, BoB shop, Bob Shop, or similar wording, especially to find or compare DVD listings. Run the bundled get_json.sh search script with the raw movie title, then use model judgment to keep only listings likely to be the requested movie.
---

# Bobshop

Search BidOrBuy DVD listings for a requested movie title, discard false positives, and return a cleaned result set.

## Requirements
- `jq`
- `curl`
- `awk`
- `grep`
- `sed`
- network access

Run helper scripts from this skill directory. Relative paths in this skill are relative to the directory containing `SKILL.md`.

## Workflow

1. Take the movie title exactly as requested.
2. Change into the skill directory, then run `./scripts/get_json.sh "<search term>"` once with that raw title.
3. Read the returned JSON array.
4. Filter the candidates with model judgment.
5. Keep results that are for the same movie or franchise the user is looking for.
6. Return only the relevant results.

## Filtering rules

Read `references/matching-and-cleaning.md` before filtering or rewriting titles.

Core rule: keep results that are genuinely for the searched movie or clearly belong to the searched franchise. Reject results that are merely related in theme, actors, or genre.

Reject results when they are any of the following:
- a different, unrelated movie that the site matched loosely or contextually
- a listing that only shares actors, genre, or related themes
- a TV series, soundtrack, game, Blu-ray listing, or other non-DVD item unless the user explicitly asked for it

Usually keep results when they are:
- the same movie with seller noise around the title
- a sequel, prequel, subtitle, or numbered entry in the same clearly named franchise the user searched for
- a franchise bundle or collection, if it is still clearly for the searched franchise and not a mixed unrelated bundle

Allow punctuation changes, article movement, casing differences, and extra descriptive clutter when the underlying movie or franchise is still the right one.

If relevance is doubtful, exclude it.

## Title cleanup rules

For each kept result, rewrite `item_name` to the clean movie title only.

Remove details such as:
- `DVD` and similar media labels
- release years
- actor names
- seller inventory notes such as box, shelf, bin, or stock markers
- version or edition notes
- disc counts
- obvious condition or packaging noise


## Output

The fetch script returns JSON, but the final user-facing output should be a Markdown table when the current interface supports it.

Use these columns:
- `Title`
- `Price`
- `Seller`
- `Item ID`

Format `Price` as South African Rand:
- prefix with `R`
- no decimals or cents
- examples: `R29`, `R30`, `R125`

### Table rules

- Prefer a Markdown table when the current interface renders Markdown tables correctly.
- Keep each cell to a single line.
- Trim repeated whitespace before output.
- If a value is too long, shorten it cleanly rather than letting the table become messy.
- If the current interface is known not to render Markdown tables well, fall back to a simple bullet list instead of a broken table.

Example:

```markdown
| Title   | Price | Seller        | Item ID   |
|---------|-------|---------------|-----------|
| Hackers | R30   | The Book Barn | 676139520 |
```

Only include raw JSON if the user explicitly asks for it.

If nothing survives filtering, say that no matching DVD listings were found but give a count of how many possibly related results were returned.

