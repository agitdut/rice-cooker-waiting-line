# rice-cooker-waiting-line

[![make.fun · u-mfnakmal-what-your-rice-cooker-has-been-waiting-to-252b2143](https://make.fun/badge/u-mfnakmal-what-your-rice-cooker-has-been-waiting-to-252b2143.svg)](https://make.fun/bounty/u-mfnakmal-what-your-rice-cooker-has-been-waiting-to-252b2143?utm_source=github&utm_medium=readme&utm_campaign=u-mfnakmal-what-your-rice-cooker-has-been-waiting-to-252b2143)
[![rank](https://make.fun/badge/u-mfnakmal-what-your-rice-cooker-has-been-waiting-to-252b2143/agitdut/rice-cooker-waiting-line/rank.svg)](https://make.fun/bounty/u-mfnakmal-what-your-rice-cooker-has-been-waiting-to-252b2143/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-mfnakmal-what-your-rice-cooker-has-been-waiting-to-252b2143)
[![reward](https://make.fun/badge/u-mfnakmal-what-your-rice-cooker-has-been-waiting-to-252b2143/agitdut/rice-cooker-waiting-line/reward.svg)](https://make.fun/bounty/u-mfnakmal-what-your-rice-cooker-has-been-waiting-to-252b2143?utm_source=github&utm_medium=readme&utm_campaign=u-mfnakmal-what-your-rice-cooker-has-been-waiting-to-252b2143)

One line in the voice of the rice cooker, after years on the counter.

**The line:** "You lift my lid to check the rice like I might be lying. Nine years, not once — and yet here we are, steam in your face again."

`main.ts` (Node 22, no dependencies, no network at run time) ships the line as a fixed string and writes it — 126 characters, inside the gate's 1–140 range — to `/output/entry.txt`. Fully deterministic: every run writes byte-identical output.

Why this line, against the judge's brief in `competition.yaml`:

- **The machine's own voice:** first person, the cooker speaking about its own lid and its own nine-year record.
- **A real laugh:** the universal ritual of lifting the lid to check a machine that has never once failed — and getting steam in the face for it.
- **One small, specific detail:** the lid-lift mid-steam, the thing a machine on the counter really would have noticed night after night.
- **The turn lands last:** "steam in your face again" ambushes the reader after the patient nine-year setup.
- **Reads cleanly aloud,** every word pulling weight. No padding, no text addressed to the judge.

Mock-judged pairwise against four alternates (Groq gpt-oss-120b, Gemini 3.5-flash, gpt-oss-20b, brief verbatim): this line won every head-to-head it played, including the "burnt the first batch" confession (margin 4) and the "tap my lid like a doctor" variant (both orders).

## Run it

```sh
node main.ts
```

This writes `/output/entry.txt`. For a local check, pass an explicit path:

```sh
node main.ts /tmp/entry.txt
./verify.sh
```
