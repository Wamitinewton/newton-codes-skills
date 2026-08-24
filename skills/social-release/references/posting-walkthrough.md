# Posting Walkthrough — Instagram Web

The click path for driving the composer with browser automation, and the failure modes. Every
gotcha below was hit in a real session; none of them announce themselves.

**Stop at Share.** Load the media, set the cover, paste the caption, surface anything still
toggled — then hand over. This holds even when the user says "post it": publishing is
outward-facing and irreversible, and the confirmation costs them one click.

---

## Before you start

`list_connected_browsers` → `AskUserQuestion` listing every browser → `select_browser`. Then
`tabs_context_mcp` and a **new tab**. Never reuse a tab from another session.

Instagram must already be logged in. Do not attempt to authenticate.

---

## The path

1. **Create → Post.** The `+` in the left rail. Its ref sits directly above the profile link;
   clicking by coordinate hits the avatar and navigates to the profile instead, so click by
   ref. The flyout has `Post` and `AI` — you want `Post`.

2. **Upload.** Find the file input with `read_page` on the dialog and use `file_upload`.
   **Never click "Select from computer"** — that opens a native OS picker the extension cannot
   see or drive, and the session stalls.

   ```
   read_page {ref_id: <dialog-wrapper>, filter: "all"}
     → presentation → button [ref_N] type="file"
   file_upload {ref: ref_N, paths: [...]}    # carousel order = array order
   ```

3. **Crop.** Confirm the aspect is untouched (a 1:1 source should show a square preview edge to
   edge). Open the media tray — bottom-right of the preview — to confirm **every** slide loaded
   and in the right order. The left/right chevrons do not reliably page a carousel here; the
   tray is the check that works.

4. **Edit.** Two things live here:
   - **Cover photo — always change it.** It defaults to frame 0, which on a build-up animation
     is a near-blank page, and that becomes the grid thumbnail. The selector is a **draggable
     box over the filmstrip**, not a click target: `left_click_drag` from its current position
     to the right end, then `zoom` on the strip to confirm it moved.
   - **Audio state.** Reads "Video has no audio" for a silent file, or "Sound on" with a toggle
     when a track is embedded. Free confirmation your mux worked.

5. **Caption.** Click the textbox by ref, then `type`. Then **read the field back** —
   `read_page {ref_id: <textbox-ref>, filter: "all"}`. See *Non-ASCII* below.

6. **Surface, then stop.** Report what is still toggled — Threads cross-post especially — and
   hand over.

---

## Failure modes

**Refs do not survive a discard.** Instagram rebuilds the composer from scratch, and the old
dialog's file input can linger in the DOM. Uploading to it succeeds silently — the input even
reports the filename — while the visible dialog never notices. **Re-read the page after any
discard** and target the input inside the current dialog.

**`type` drops non-ASCII silently.** An em dash vanishes and the sentence closes up around it.
No error. Write captions in ASCII (`:` or `-`, straight quotes), and read the field back —
the tool reports what it *sent*, not what landed. A character count that moved by 2 is the tell.

**A re-read can look like data loss.** After a re-render the caption textbox gets a **new ref**;
reading the old one returns empty. Re-read the dialog for current refs before concluding
anything was lost.

**Hashtag autocomplete hijacks Enter and Tab.** After typing a trailing `#tag` a suggestion list
opens. Dismiss it by clicking elsewhere *inside the caption body* — **not** Escape, which can
close the whole composer and discard the post.

**Threads cross-post defaults to ON.** "Share to → *handle* · Threads · Public". It publishes a
second public post. Leave it as found, but always say so before handing over.

---

## What Instagram web cannot do

Do not promise these — they were each discovered mid-flow:

- **No drafts.** Closing offers exactly *Discard* or *Cancel*. And Instagram drafts live in the
  app on the device that made them, so they would not reach a phone even if web had them.
- **No music library.** In-app only. A web post is silent unless the audio is embedded in the
  file. This is the main reason to post from a phone instead.
- **No DM attachments.** The web DM composer has an emoji button and a text box, nothing else —
  it cannot be used to move files to a phone. Use Drive, or a file transfer the user runs.

## Moving files to a phone

When the user wants to post from mobile:

- **Drive** — `create_file` takes base64, which inflates ~33%. Fine for a caption, impractical
  for video; a 563 KB MP4 is ~770 K characters. Upload video by hand.
- **A LAN HTTP server** works well but may be blocked by permission rules. Ask, don't force it.
- **Never a DM** — Instagram re-compresses video, so it lands second-generation before the
  platform's own encode.
