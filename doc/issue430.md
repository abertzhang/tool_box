# Guideline 4.3(a) — Response Draft (Tool Box)

> Paste only the text between `--- BEGIN REPLY ---` and `--- END REPLY ---` into the
> Resolution Center reply and App Review Information → Notes.
> The "Internal notes" section at the bottom is for your own preparation and must not be submitted.

--- BEGIN REPLY ---

Dear App Review Team,

Thank you for the feedback under Guideline 4.3(a). Tool Box is entirely my own work; below are the facts and one specific request before I make any changes.

**1. Independent authorship.** I am the sole developer: every screen, interaction and visual asset was designed and implemented by me, with AI tools used only as a productivity aid. No app template, UI kit, purchased shell or white-label framework is involved — only public, general-purpose packages (Flutter, go_router, Riverpod, Supabase, Isar, Hive, AdMob, in-app purchase, platform sensors).

**2. Not repackaged or split.** The idea came from utilities I prototyped for a separate, still-unreleased AI knot-tying project that has never been submitted to App Review or published on the App Store. Tool Box has its own codebase, design system, data model and store listing, and shares no source code, icons or screenshots with it. I have not submitted near-identical apps under other names or accounts.

**3. Original engineering.** Beyond the screens: a custom theme and navigation shell; a self-designed analytics pipeline (event schema, batching, retry queue, value bucketing, no raw measurements uploaded); a free-usage quota with rewarded-ad bonuses; a one-time Pro Unlock with restore; and a full in-app account deletion flow. These run on custom Supabase logic (PostgreSQL, Row Level Security, RPCs, Edge Functions) plus on-device Isar/Hive storage, with five-language localisation, native iOS permission prompts and UMP consent.

**4. Request.** Could you please indicate whether the similarity was found in the binary, metadata or concept — and, if possible, which app or listing was compared? Compasses, levels and sound meters are common categories, but the implementation above is my own. If the concern is the listing, I will rewrite the description, subtitle, keywords and screenshots to describe this app specifically.

Available on request: a source repository with dated commits (read-only access if helpful), original icon and screenshot artwork, an unedited device recording, and the custom SQL / Edge Function code. I would rather act on your guidance than resubmit an unchanged build. Thank you for your time.

Sincerely,
[Your name]
Tool Box · Bundle ID: uk.aknot.toolbox

--- END REPLY ---

## Internal notes — do not paste into App Review

- **Confirm before sending:** the unreleased knot-tying project has genuinely never been submitted to App Review and is not live on the App Store under any account. Section 2 states this as fact.
- **Confirm before sending:** you are willing to offer read-only repository access. If not, delete that phrase from the evidence list. The repository currently exists (`github.com/abertzhang/tool_box.git`) with dated commits, but the history is short, so describe it as "a source repository with dated commits" rather than a long development history.
- **Do not mention** competitor names, the competitive research in `doc/README.txt`, or the Extended Review paragraph. Do not argue with the review outcome.
- **Honour the promise in section 4:** `doc/store-metadata-visuals.txt` still opens with "all-in-one everyday toolkit" and a generic keyword string, and it lists features that no longer exist in the binary. Update the description, subtitle, keywords, and screenshots before resubmitting — otherwise the reply contradicts the live listing.
- Attach this reply in both Resolution Center and App Review Information → Notes, together with the unedited screen recording and whichever design/source evidence you choose to share.
- Do not resubmit an unchanged build while this is unresolved.
