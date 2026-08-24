# Platform Specs

Checked against the platforms' own developer and help docs. Limits move — re-verify anything
load-bearing before relying on it.

## Formats

| | Instagram feed | IG Reels / Stories | TikTok | LinkedIn | X |
|---|---|---|---|---|---|
| Aspect | 1:1 (4:5 also strong) | 9:16 | 9:16 | 16:9 | 16:9 |
| Canvas | 1080×1080 | 1080×1920 | 1080×1920 | 1280×720 | 1280×720 |
| Video length | 3s–60m | up to 3m (Reels) | up to 10m | up to 15m | up to 2m20 (standard) |
| Container | MP4 (H.264 + AAC) | MP4 | MP4 | MP4 | MP4 |
| GIF | no — converted | no | no | poor | yes |
| Carousel | up to 20, video allowed | — | photo mode only | up to 20 (document post) | up to 4 media |

Silent MP4s are accepted everywhere. IG and TikTok both let you add audio in the composer
after upload, which is the licensed path.

## Safe areas and legibility

**Both live in `multi-format.md`** — the TikTok safe-area geometry, the source-px → phone-pt
table, and the 22px floor. They are authoring rules, and keeping one copy stops the numbers
drifting apart.

One thing that belongs here rather than there: **Instagram feed has no overlay**, but the first
~2 lines of caption sit directly under the post, so the final frame of the video and the first
line of the caption are read together. Write them as a pair.

## Publishing APIs — why there is no auto-post

**Instagram Content Publishing API**
- Business or Creator account, linked to a Facebook Page
- Meta developer app; publishing permissions need App Review for production
- Media is **fetched from a public URL** — no local file upload, so auto-posting requires
  hosting every asset publicly first
- Rate limit around 50 published posts per rolling 24h
- Carousels: create a container per child, then a `CAROUSEL` container, then publish

**TikTok Content Posting API**
- `video.publish` scope requires passing an audit; unaudited apps can only push to drafts
- `PULL_FROM_URL` needs domain verification; `FILE_UPLOAD` supports chunked binary
- Even approved, the user confirms the post in-app for many account types

Both paths end with the user tapping publish anyway, so the API buys nothing here — it just adds
tokens to rotate, a review cycle, and a hosting bill. Step 7 drives the composer in the browser
instead, which needs none of that and stops at the same place.

Revisit only if posting volume ever justifies the Meta app review.

## Captions

- **Instagram** — line one is the hook and the only line most people read. Links are dead in
  captions. 3–5 hashtags, at the end.
- **TikTok** — shorter than IG, read while the video plays, so don't restate on-screen text.
  3–4 hashtags including one broad.
- **LinkedIn** — hook, blank line, substance. Put the conclusion up top; don't make people
  watch to the end for it. 3 hashtags max.
- **X** — one sentence plus the asset.
