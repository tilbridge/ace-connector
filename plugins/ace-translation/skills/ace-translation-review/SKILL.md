---
name: ace-translation-review
description: Use ACE for requests such as “Review this translation”, “Translate this”, or “Post-edit the Kazakh” when a shared job folder contains a bilingual Word export from memoQ, Trados, TilBridge or Phrase.
---

# Review a bilingual translation

1. Look in the shared job folder and its subfolders. Identify the current bilingual DOCX, client instructions and previous translations. If several documents could be the current job, ask which to use. A single clear match needs no filename from the person.
2. Start the document review with ACE’s `read_local`, using the absolute path on this computer. If you have only a chat upload, ask the person to share its folder. If ACE is unavailable, tell them before choosing another approach.
   Use the source and target languages from `read_local`. If the person specifies a conflicting language, script or region, point out the difference and ask which file or language they intended before continuing. A general request such as “Uzbek” is compatible with a more specific file heading such as “Uzbek (Latin)”.
   When `open_job` is available, also call it with that path, the original filename and `for_guidance: true`. Supply a client name only if the person gave one. If it returns a job, tell the person “Using guidance for <client_name>” with the returned name, then follow its next step to get the client’s guidance before proposing edits. Otherwise continue locally, including if lookup fails.
   Review each page as it arrives. When `next_after` has a value, call `read_local` again with the same file, the original `document_sha256` and that value as `after`. Continue until `next_after` is null before reporting the full review.
   After the last page and before proposing edits, save your working brief with `save_working_brief`, passing the job when there is one: what to translate, review or leave untouched under the client’s instructions, terms with their basis, style conventions and open points. If the first page showed `working_brief_revision`, read that brief with `read_working_brief` first and save again only when a decision changes.
3. Read supporting files with the host’s ordinary tools. Follow the client instructions and consult previous translations as references. Use the ACE rows for the bilingual text, tags and statuses.
   For a translation request, propose translations for empty, editable targets. When rows carry drafts from the client’s approved translations, `apply_local` writes each exact draft you do not change; adapt, confirm or leave empty each fuzzy draft as the guidance says. Translate the remaining segments, then follow the approval, apply and verify steps below.
4. Show the proposed changes by segment and ask which to apply. A request for findings alone ends with the findings.
   Ask about choosing or creating a client only if the person asks to keep corrections or guidance for future jobs. A request to save the reviewed DOCX is a local delivery.
5. Use `apply_local` for the approved edits. Keep the returned delivery path, date and `apply_id`. Keep the full list of approved row keys and targets even if a retry applies a subset.
6. Call `verify_local` on that delivery with the same original, document hash, row edits, date and `apply_id`. If verification fails, report the error. On success, give the person the delivery path, the changed-row count returned by `verify_local` (`changed_rows`), and a summary of the edits. If any approved row was not applied, name it in the report. This completes the file check; a separate audit is only needed if the person requests one.
