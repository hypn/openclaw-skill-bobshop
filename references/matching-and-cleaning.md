# Matching and cleaning rules

## Match intent

Interpret the search term as the searched movie or franchise. Do not require an exact title match when the returned result is clearly part of the same intended franchise.

An unrelated movie is not a match.

Examples:
- Search `Hackers` → keep listings for `Hackers`; reject `Swordfish`
- Search `Die Hard` → keep `Die Hard`, `Die Hard 2`, `Die Hard 4.0`, and other clear `Die Hard` franchise entries; reject unrelated action films
- Search `Bad Boys` → keep `Bad Boys`, `Bad Boys 2`, `Bad Boys II`, and other clear `Bad Boys` franchise entries; reject unrelated buddy-cop films
- Search `Alien` → keep `Alien`, `Aliens`, and other clear `Alien` franchise entries including `Alien vs. Predator`; reject unrelated sci-fi films

## Keep vs reject

Keep when:
- the listing is clearly the same film with only seller noise around the title
- the title differs only by punctuation, spacing, casing, or harmless word order
- actor names or years appear after the true title, but the title still points to the requested movie or franchise
- a numeral, subtitle, or alternate franchise title still clearly belongs to the same franchise the user searched for
- the listing is a franchise compilation, set, or bundle that still clearly belongs to the searched franchise

Reject when:
- the listing title centers a different movie and only mentions the searched movie incidentally
- the match is based only on actors, genre, theme, or contextual similarity
- the item is not a DVD result the user asked for

When unsure, reject.

## Cleaning the title

Rewrite noisy seller titles to the smallest clean title that still names the correct movie.

Remove these when present:
- `DVD`, `dvd`, `Disc`, `2 Disc`, `1 disc`, `Region 2`, `PAL`, `NTSC`
- years in parentheses or plain text
- actor surnames and cast lists
- seller notes such as `Box A3`, `Shelf 4`, `Bin 7`, `rack`, `stock`, `ref`
- edition/version notes such as `special edition`, `collector's edition`, `extended cut`, `director's cut`, unless the user explicitly asked for that edition
- condition notes such as `used`, `second hand`, `excellent condition`

Keep Roman numerals, numbers, or subtitles when they are part of the correct movie or franchise entry.

## Final check

Before returning results, ask:
- Is every kept item clearly for the searched movie or franchise?
- Has each `item_name` been reduced to a clean movie title?
- Did any borderline result slip through just because it felt related rather than clearly belonging?

If the answer to the last question might be yes, remove that item.
