# TilBridge ACE

Review, translate or post-edit bilingual Word and native XLIFF files in Claude or ChatGPT, then take a verified copy back to your CAT tool with only your approved changes. ACE keeps the original intact.

- **Free, with no account:** review a bilingual file, apply your approved edits and verify the delivered copy. Your files stay on your computer unless you ask ACE to send a verified delivery.
- **With a connection from your agency:** ACE also keeps each client's instructions, terminology and approved translations, and brings them into every new job for that client.

ACE is one plugin, **ace-translation** (shown as **TilBridge ACE**), for macOS and Windows in both apps. In Claude, the plugin comes with the **TilBridge ACE** desktop extension, which runs ACE and shows ACE settings in the chat.

**Contents:** [File formats](#file-formats) · [Before you start](#before-you-start) · [Install](#install) · [Keep ACE up to date](#keep-ace-up-to-date) · [Review a translation](#review-a-translation) · [Connect for hosted work](#connect-for-hosted-work) · [What ACE can do](#what-ace-can-do) · [Your data](#your-data) · [If ACE doesn't respond](#if-ace-doesnt-respond) · [Terminal and manual setup](#terminal-and-manual-setup) · [Licence](#licence-and-notices)

## File formats

ACE supports bilingual Word exports from memoQ, Trados, TilBridge and Phrase for local and hosted work. For native files, use the following guide.

| Native format | Editing options | Availability |
|---|---|---|
| Trados SDLXLIFF | Direct or tracked | Local and hosted |
| memoQ MQXLIFF | Direct or tracked | Local and hosted |
| Phrase MXLIFF | Direct only | Local preview |
| Smartcat XLIFF | Direct edits on untagged rows | Local preview |
| TilBridge XLIFF | Direct edits on Draft and Confirmed segments | Local preview |

**Local preview.** Reimport is unverified in Phrase, Smartcat and TilBridge for these three native formats. Keep the original and test a copy in the originating project before delivery. ACE recognises specific Smartcat and TilBridge exports with the extension `.xlf` or `.xliff`. Other XLIFF variants may be refused.

### Direct edits and tracked changes

Tell the chat which you want. You can accept or reject tracked edits in Studio or memoQ. If ACE cannot track an edit, it stops without applying it directly. Locked rows stay locked.

- **Trados SDLXLIFF.** Rows with pending target changes are read-only. You can edit other eligible rows. Before comparing a reviewer's return, resolve all pending changes in Studio. Tracked edits are available for unconfirmed, **Translated** and **Translation Rejected** segments, and inline tags stay in place. ACE reports rows where source and target tags differ. It can restore the source tags in empty or filled targets, with direct or tracked edits. A direct edit that removes a tag the source lacks requires your explicit approval; a tracked one you can reject in Studio. Filling an empty target with source tags as a tracked edit has not been tested in Studio, so check those segments there. Rows with comments, annotations or protected text in the segment are read-only, and ACE tells the chat why. **Translation Approved** and **Sign-off Rejected** segments accept direct edits only. You must explicitly approve edits to **Translated** and **Translation Approved** segments. Open a tracked delivery in Studio and check the changes before you send it.
- **memoQ MQXLIFF.** Rows with pending target changes are read-only. You can edit other eligible rows. Before comparing a reviewer's return, resolve all pending changes in memoQ. Source revisions and nested revisions require memoQ.
- **memoQ row eligibility.** Direct and tracked edits are available for **Not started**, **Pre-translated**, **Machine-translated**, **Edited** and **Rejected** segments. You must explicitly approve edits to **Translator confirmed** and **Reviewer 1 confirmed** segments. **Reviewer 2 confirmed** segments and rows with range annotations are read-only. The target field must exist, even if empty. Ordinary edits keep target tags in order. ACE can restore missing source tags in empty or populated targets, including confirmed ones once you approve. A direct edit that removes target codes the source lacks requires your explicit approval for the affected rows. With tracked changes, ACE lists those rows, and you can reject the change in memoQ. Check reimport in memoQ before delivery when ACE has moved or restored tags.
- **TilBridge XLIFF.** You can edit **Draft** and **Confirmed** segments. Editing a confirmed segment requires your explicit approval. **Untranslated** segments are read-only.

You can review external QA reports with any of these files. ACE places a warning on a row only when the document, segment number and source text all match, and lists the rest for you to check. Phrase MXLIFF has no segment numbers, so its warnings are always listed without a row.

## Before you start

- **A computer:** a Mac (Apple Silicon or Intel), or a Windows 11 PC (64-bit Intel or AMD).
- **A chat app:** the latest Claude desktop app or the latest ChatGPT desktop app. Update the app before installing or updating ACE.
- **For hosted work:** an installation token from your agency. Free review needs no token.

## Install

Install ACE from the TilBridge marketplace, `tilbridge/ace-connector`. The app then updates ACE together with the marketplace. Add the marketplace in the app's plugin settings or with a command, whichever your app offers.

### Claude

In Claude, ACE has two parts: the **ace-translation** plugin tells Claude how to use ACE, and the **TilBridge ACE** desktop extension runs ACE. Install both.

1. In the Claude desktop app, open **Customize → Plugins**.
2. Select **Add → Add marketplace** and enter `tilbridge/ace-connector`.
3. Select **ace-translation** from the TilBridge marketplace and add it.
4. Open the TilBridge marketplace and turn on **Sync automatically**, so the plugin stays up to date. Otherwise it stays at the version you installed.
5. Download **ace-connector.mcpb** from the [latest release](https://github.com/tilbridge/ace-connector/releases/latest) and open it. Claude shows the **TilBridge ACE** extension: select **Install**.
6. Quit Claude completely and open it again.

Claude installs plugins on your account, so the plugin also appears on your other computers where you are signed in to Claude. The extension is installed on each computer: on another Mac or Windows PC, repeat step 5 there.

**Claude Code, from a terminal.** Plugins installed from the Claude Code command line aren't added to your Claude account ([Anthropic's plugin guide](https://claude.com/docs/plugins/overview)), so use the steps above to install ACE on your account. Claude Code doesn't load desktop extensions: to use ACE there, also register the connector yourself (see [Terminal and manual setup](#terminal-and-manual-setup)).

```sh
claude plugin marketplace add tilbridge/ace-connector
claude plugin install ace-translation@tilbridge
```

### ChatGPT

1. In the ChatGPT desktop app, open **Plugins** and add the marketplace `tilbridge/ace-connector`, or run this in a terminal:

   ```sh
   codex plugin marketplace add tilbridge/ace-connector
   ```

2. Install **ace-translation** from the TilBridge marketplace in **Plugins**, or run:

   ```sh
   codex plugin add ace-translation@tilbridge
   ```

3. Quit ChatGPT completely and open it again.

**If your company uses ChatGPT Business or Enterprise,** your workspace administrator can import the `tilbridge/ace-connector` marketplace for everyone. ChatGPT then installs and updates ACE from it.

### Without the marketplace

If you can't add a marketplace, download the ZIP for your app from the [latest release](https://github.com/tilbridge/ace-connector/releases): **ace-claude.zip** or **ace-openai.zip**. In Claude, upload it under **Customize → Plugins → Add → Upload plugin**, and install the extension as in step 5 above; in ChatGPT, upload it under **Plugins → Add**. Then install **ace-translation** and restart the app.

An uploaded plugin shows your name as its developer, and ChatGPT shows it with a generic icon; it is still ACE. The upload is kept on your account, so it also appears on your other computers. It never updates itself (see [Keep ACE up to date](#keep-ace-up-to-date)).

### The first time you use ACE

The app asks for your permission the first time ACE does something new: to run ACE's tools, to read the job folder you share, or to open ACE settings in the browser. Allow these; ACE needs them to work. A fresh install on another computer asks again.

On the plugin's page, check that the **Ace Translation Review** skill is turned on. It tells the chat to use ACE for bilingual files. A new install turns it on, but if you turned it off earlier, the app remembers that choice even after you reinstall ACE.

## Keep ACE up to date

The [releases page](https://github.com/tilbridge/ace-connector/releases) lists what each version changed. After any update, **quit and reopen the chat app**: apps load plugins and extensions only when they start. The plugin's page shows the installed version.

**In Claude, the extension never updates itself.** When a release includes a new **ace-connector.mcpb**, download it on each computer and open it: Claude replaces the installed extension. Update the plugin first, then the extension.

### Installed from the marketplace

Nothing to uninstall or download: update the marketplace and ACE updates with it.

- **Claude:** in **Customize → Plugins**, open the TilBridge marketplace and select **Check for updates**, then select **Update** on ACE. With **Sync automatically** on, the marketplace refreshes by itself. Updates reach every computer on your Claude account. In Claude Code, run `claude plugin update ace-translation@tilbridge`.
- **ChatGPT:** updating the TilBridge marketplace updates ACE. From a terminal, that is `codex plugin marketplace upgrade tilbridge`. A marketplace your administrator imported syncs daily, and your administrator can also select **Sync now**.

### Uploaded as a ZIP

An uploaded plugin never updates itself. When a new version is released, download the new ZIP (**ace-claude.zip** or **ace-openai.zip**). Uninstall ACE in the app's plugin settings, then upload and install the new ZIP. Your connection, work-folder tags and local settings are preserved. Your agency’s client records remain on the ACE service, and your saved files stay where they are.

### Moving to the Claude extension (from ACE 0.2)

Up to 0.2, ACE ran inside Claude's plugin. From 0.3.0, it runs in the desktop extension, and the plugin holds only the instructions. Update the plugin as above, then install **ace-connector.mcpb** as in [Install](#claude), step 5, and restart Claude. Until the extension is installed, the chat says ACE's tools are missing and links to it. Your connection, work-folder tags and local settings are preserved. Your agency’s client records remain on the ACE service, and your saved files stay where they are.

## Review a translation

1. **Make a job folder.** Put the bilingual file and any references in one folder. Subfolders help, for example `Originals/` for incoming files and `References/` for a glossary or brief. ACE saves its work in an `ACE` folder it creates inside.
2. **Share the folder with the chat.**
   - In Claude, choose **+ → Add folder** and select the job folder.
   - In ChatGPT, switch to **Codex** and select the job folder.

   Attaching a single file uploads a copy, and ACE then can't work on your file. Share the folder instead.
3. **Ask:** “Review this translation.” If the folder holds one bilingual file, you don't need to name it. You can also be specific:

   > Use ACE to review the Kazakh translation in Originals/Specs.docx. Consult References/Glossary.xlsx for terminology. Show me the proposed edits before changing anything.

   > Review Manual.sdlxliff. Track my approved changes so I can accept or reject them in Studio.

   > Edit Labels.mqxliff directly. List any rows I need to resolve in memoQ.

4. **Approve and deliver.** Choose the edits you want, then ask: “Apply my selections and verify it.” ACE writes the delivery and checks it against the original. Your original stays where it is.
   - **Where it goes:** a numbered folder for each round of work, named after a tag, such as `ACE/001_Review`, then `ACE/002_Final`. The chat picks the tag that fits the work, or asks you.
   - **Your tags:** set them in ACE settings, under **Work folders** (“Open ACE settings”). They apply to this computer.
   - **The file name:** the delivered file keeps the original filename. A changed version within the same round goes into a numbered subfolder, such as `ACE/001_Review/2/`.
   - **Importing:** import it into your CAT tool from the path ACE gives you.

Long files are worked through in batches, and ACE saves progress after each one. If you stop or the chat is interrupted, open the file again later, in the same app or the other one, and ACE offers to continue where you left off.

## Connect for hosted work

Hosted work needs an installation token from your agency. Connect each computer once.

1. In the chat, ask “Open ACE settings.” ACE settings appear in the chat. If the chat gives you a link instead, open it in the app's browser pane beside the chat; a link works once, within two minutes.
2. Select **Connect this computer in your browser**. Your regular browser opens the sign-in page.
3. Paste the token there, not in the chat, and select **Connect**. ACE checks the token with the service and saves it only if the service accepts it.
4. **Quit and reopen Claude and ChatGPT**, both if both are open, then **start a new chat**. The hosted tools appear there; a chat you started before connecting may not show them.

Claude and ChatGPT on the same computer and user account share one connection: connecting in one app connects the other.

Once connected, you can close the settings pages. They also stop when you quit the app, or after 30 minutes without use. To open them again, ask “Open ACE settings.”

### Clients and permissions

When you ask to keep the verified work for a client, the chat checks the client's name. If the client is new, confirm creating it only if this computer may send that client's job data to ACE and show their guidance in chat. Confirming creates the client and records both permissions on this computer.

A new token starts with no client permissions on this computer, and jobs and delivery records stay with the previous connection. For an existing client, ask the chat to list your ACE clients. When the chat asks about a named client, confirm only if this computer may both send their material to ACE and show their details and guidance in chat. The connector keeps the latest chat grant’s exact words and time in the local permission record. The permission persists across chats using that connection. Approving an import remains a separate step.

Use the [`permissions` command](#terminal-and-manual-setup) to grant either permission separately or withdraw it. Withdrawing permission does not erase the last chat grant. Second-evaluator permissions are separate.

## What ACE can do

You don't call tools yourself: ask in plain words and the chat chooses the tool. The examples show typical requests.

### Free tools, no account needed

| Tool | What it does | Ask, for example |
|---|---|---|
| `download_file` | Downloads one supported bilingual file from an HTTPS link into an existing folder. Keeps any different file already there. | “Download the bilingual file to this folder” |
| `upload_delivery` | Sends the verified delivery to an HTTPS upload link. | “Send this verified copy back for review” |
| `read_local` | Reads languages, segments, tags and statuses from a supported bilingual file, page by page. For SDLXLIFF, it also shows comments and where each translation came from. | “Review this translation” |
| `save_working_brief` | Saves the chat's working notes for this file: what to translate or leave, terms and their basis, style and open points. | (used automatically) |
| `read_working_brief` | Reads those notes back after a break, in a long conversation or in the other app. | “Continue the review” |
| `save_edits` | Saves each batch of edits on your computer and tracks which rows are done. | (used automatically) |
| `apply_local` | Writes your approved edits into a separate delivery copy in the folder for this round. For SDLXLIFF and MQXLIFF you can request tracked changes. | “Apply my selections” |
| `verify_local` | Checks the delivery against the original and the approved edits. | “Verify it” |
| `open_dashboard` | Opens ACE settings in the chat, where your chat app shows them, or beside it: connect this computer or change its token, set your work-folder tags, and see the agency's own fields and whether this computer may manage them. With a scorecard's ID, it opens that finished MQM scorecard again, from any chat, without changing it. | “Open ACE settings”, “Open scorecard” with its ID |
| `save_diagnostics` | Saves a text file of ACE's recent errors to your Downloads folder for support. | “Save ACE diagnostics” |
| `read_qa_report` | Matches memoQ, Xbench, QA Distiller or Verifika warnings to rows in the bilingual file and lists warnings it cannot place. For a finished file, the chat can check only the rows with warnings. | “The QA report and the pre-final file are ready for final review and delivery” |
| `compare_local` | Compares a copy that was edited outside ACE, such as by a script, with its original. Lists the changed rows, and marks those that need your approval or that ACE can't write. Changes neither file. Once you approve, `apply_local` writes those changes into a delivery made from the original. | “Check what your script changed, then deliver it” |
| `inspect_tmx` | Checks a local TMX for the requested language pair before you choose a client. Shows usable units including repeats, skipped units, document coverage and examples. Nothing is uploaded to ACE. | “Inspect 1.tmx for US English to Kazakh” |

### Hosted tools, with a connection

Each client has one translation memory per language direction, ready from the start: there is nothing to create. It fills when you ask to save something to it, a pair, a bilingual file, a delivery or a reviewer's return (`approve_final`), and when you import a TMX file (`preview_tm_import`, then `import_tm`). Glossaries are different: you create each one, with `preview_glossary_change` and `change_glossary`.

| Tool | What it does | Ask, for example |
|---|---|---|
| `open_job` | Finds the client for this file and opens a job, so the client's guidance applies. | “Review this translation for Acme” |
| `create_client` | Creates a client after you confirm its name and the permissions for this computer. | “Keep this for a new client, Acme” |
| `list_clients` | Browse clients available to this installation or search by full or partial name. With send and show permission, see projects, job counts, translation memories, glossary selections and instructions. Select a client for jobs and TMX history, optionally by project. A job opened elsewhere may have no filename here. If you see `needs_consent`, the client exists and you can grant permission in chat. | “List our ACE clients and projects. Which jobs and TMs does Acme have?” |
| `grant_client_consent` | After you confirm both permissions for an existing client, allows this computer to send their material to ACE and show their details in chat. | “Let this computer work with Acme.” |
| `find_client` | Finds which client an e-mail or other correspondence comes from, by the sender's and Reply-To addresses and any company name. It suggests a client only when one client's contact has that exact address and nothing else matches; otherwise the chat asks you. The addresses are sent to ACE before any client is identified; ACE does not save the lookup details. | “Which client is this e-mail from?” |
| `read_client` | Shows what ACE holds on a client: its contacts, e-mail domains and projects. | “What do we have on Acme?” |
| `preview_client_change` | Shows what adding, replacing or retiring a client's contacts or e-mail domains would do. The chat may propose a change an e-mail shows, such as a new sender; nothing is recorded yet. | “Add the new sender to Acme's contacts” |
| `change_client` | Records the change you approved after the preview, with your words. | “Yes, add her” |
| `read_fields` | Shows the agency's own fields for clients, projects or jobs, such as a PO number or a requested deadline, and one client's, project's or job's values in them. Your workspace operator defines the fields in ACE settings, in the browser; on a computer your workspace administrator has allowed, they can also be added, renamed and retired in ACE settings in the chat. | “What PO number do we have for this job?” |
| `preview_field_change` | Shows what filling or clearing those fields would do. The chat takes values from your words or an e-mail you show it, never guesses, and asks you about anything unclear, such as whether 1.250 means 1,250 or 1.25; nothing is recorded yet. | “Fill in the job's fields from this order e-mail” |
| `change_fields` | Records the values you approved after the preview, with your words. | “Yes, record them” |
| `gather_brief` | Brings the client's instructions, terms and translation memory matches into the job. A match from an imported TMX file is marked imported, never shown as approved. | (used automatically) |
| `keep_for_client` | Keeps the verified delivery as the client's record of the job. | “Keep the delivery for the client” |
| `approve_final` | Saves translations to the client's translation memory: pairs you give in the chat, a bilingual file or some of its rows, locked ones included, a kept delivery, or a compared reviewer return. If the memory has a different translation for the same source, it asks whether to replace it or keep both. | “Save this file to Acme's TM” or “Here's the updated file, update the TM” |
| `compare_revision` | Compares a reviewer's return with your delivery in the same format. For SDLXLIFF and MQXLIFF, resolve pending changes in the original editor first. For Phrase DOCX, accept or reject tracked changes in Word first. | “Compare the reviewer's return” |
| `save_knowledge` | Remembers a client instruction you confirm, for every later job of the client, or only of the job's project if you say so. The agency's own instructions for a whole language are set by its workspace operator with `ace-connector guidance`. | “Remember: Acme always writes ‘e-mail’” |
| `retire_knowledge` | Stops using one of the client's instructions. | “Stop applying the e-mail rule” |
| `search_concordance` | Searches the client's translation memory for a word or phrase, in the source or the target. ACE can look up a client's previous wording when a term needs it, and you can ask for a lookup directly. | “How did we translate ‘warranty’ before?” |
| `search_language_reference` | Looks up short passages from cleared grammar and spelling books for the job's target language, each cited by book and page. It changes nothing. Your project, client and agency instructions take precedence over it. It searches by meaning. You can ask in any language: the chat puts the question in the language the books are written in. If the reference isn't available yet, the chat says it consulted none. | “How is НЕ written with verbs in Russian?” |
| `preview_tm_correction` | Shows which translation memory pairs a correction would change, before you decide. | “Replace ‘Acme Ltd’ with ‘Acme LLP’ in the TM” |
| `correct_tm` | Applies the correction you approved after the preview. | “Yes, apply it except the second one” |
| `preview_tm_import` | Uploads a TMX file of finished translations for one client and language direction and holds its pairs aside, unused, until you approve the import. It shows what the file holds: pairs, repeats, units it can't use and why, a few samples, and how many pairs the client's translation memory already has. ACE reads the file on this computer. A large file takes several calls, and the chat continues on its own. | “Add Acme-TM.tmx to Acme's German–Russian memory” |
| `import_tm` | Adds the uploaded file to the client's translation memory after you approve the preview. Its matches are marked imported. | “Yes, import it” |
| `withdraw_tm_import` | Stops using every pair of a TMX import, corrected ones included. It also undoes a file or pairs you saved with `approve_final`, and brings back what they replaced. | “Stop using the Acme TMX import” |
| `create_project` | Creates a project for a client, so jobs and glossaries can be filed under it. | “Create the App project for Acme” |
| `preview_glossary_change` | Shows what creating a glossary or changing one would do: terms added, changed, retired or rejected, and where it applies. Terms can be typed in the chat or read from a file. ACE reads a CSV or TSV file on this computer cell by cell; the chat converts other formats itself and tells you so, and its preview shows a sample. For a large or important glossary, save it as CSV first. | “Create a German–Russian glossary for Acme with these terms” or “Import this glossary for Acme's App project” |
| `change_glossary` | Creates or changes the glossary as you approved after the preview. | “Yes, import it” |
| `read_glossary` | Lists your glossaries, or shows one glossary's terms and where it applies. | “Which glossaries do we have for Acme?” |
| `start_mqm_evaluation` | Starts an MQM quality evaluation of a bilingual file for a client. ACE registers the file, runs its own checks and gives the chat the scoring profile, the client's instructions to apply and the first batch of rows. If the client's instructions change during an evaluation, starting again opens a new evaluation under them. It never edits the file, approves anything or changes the translation memory. | “Evaluate this translation with MQM for Acme” |
| `save_mqm_findings` | Saves the chat's findings for one batch of rows, clean rows included. ACE refuses a finding it can't verify against the file and says why. | (used automatically) |
| `read_mqm_check_findings` | Reads the rest of a batch's check findings when there are too many for one reply. | (used automatically) |
| `finish_mqm_evaluation` | Computes the score once every row is saved and opens the scorecard in the chat, where your chat app shows it, or beside it. Scores and verdicts are provisional while findings await review. For memoQ, the scorecard counts findings on locked rows separately from those on unlocked confirmed rows. You can set a pass threshold, run a second evaluation with another model, which you confirm in your browser, and save the scorecard as an Excel file. It goes into the job folder's ACE folder, under the tag you link to MQM evaluation, or beside the file. | “Finish the evaluation” |

### Combining tools in one request

One request can take several tools. The chat works through them in order, and stops to ask before anything that needs your approval: a new client, a preview of a glossary, translation memory, client record or field change, and applying edits to your file.

| Ask, for example | What the chat does |
|---|---|
| “New client: Acme. Create it, add a project called App, import their TMX and their glossary, then translate this file.” | `create_client`, `create_project`, `preview_tm_import` and `import_tm`, `preview_glossary_change` and `change_glossary`, then `open_job`, `gather_brief`, `read_local`, `save_edits`, `apply_local`, `verify_local` |
| “Translate this file for Acme, check it, and give me the delivery.” | `open_job`, `gather_brief`, `read_local`, `save_working_brief`, `save_edits`, then `apply_local` and `verify_local` once you agree |
| “Review the Kazakh. Where the client's rules don't settle a spelling or grammar question, check the reference books, then fix what's wrong.” | `open_job`, `gather_brief`, `read_local`, `search_language_reference` for the unresolved questions, `save_edits`, `apply_local`, `verify_local` |
| “How did we translate ‘seal ring’ for Acme before? If the old translations disagree, fix them to ‘уплотнительное кольцо’.” | `search_concordance`, `preview_tm_correction`, then `correct_tm` once you approve |
| “Look up how the manufacturer's website names this part, then add it to the App glossary.” | the chat app's own web search (ACE doesn't search the web), then `preview_glossary_change` and `change_glossary` |
| “The reviewer sent their version back. Compare it with mine, save their corrections to Acme's memory, and remember the date format they asked for.” | `compare_revision`, `approve_final`, `save_knowledge` |
| “I've checked the delivery. Keep it for the client and add it to their memory.” | `keep_for_client`, `approve_final` |
| “Continue the Acme file from where we stopped yesterday.” | `read_working_brief`, `gather_brief`, `read_local` from the first unfinished row |
| “Score the German–Russian translation in Originals for Acme.” | `start_mqm_evaluation`, `read_local` and `save_mqm_findings` batch by batch, then `finish_mqm_evaluation` |
| “Check my inbox for new requests and tell me which clients they come from and what we hold on them.” | the chat app's own mail integration (ACE doesn't read mail), then `find_client` and `read_client` for each, and `preview_client_change` for a new sender, recorded with `change_client` only once you approve |
| “Here's the order e-mail for this job. Record its PO number, deadline and word count.” | `read_fields` for the job, then `preview_field_change` with the values the e-mail gives, and `change_fields` once you approve |
| “ACE isn't responding. Save the diagnostics so I can send them to support.” | `save_diagnostics` |

## Your data

- **Your bilingual files stay on your computer unless you ask ACE to send one.** ACE reads and edits them locally. It can send only a delivery it has verified. Your chat app sees the transfer link. Treat it like a password.
- **Names in your files.** Where a file records who made a change, such as a tracked change or the last editor, ACE writes your agency's name once this computer is connected. Your workspace operator sets that name. If it isn't available, ACE writes your account name on this computer. When it writes a name, it tells the chat which one. It never writes its own name or an AI's.
- **Getting your agency's name.** When you connect or open ACE settings, the service sends your agency's name and ACE keeps it on this computer. If a connected computer has no saved name, ACE asks the service before it saves a delivery. That request contains nothing about your files, and a failed one doesn't stop the delivery. A computer that isn't connected never asks.
- **Your chat app controls transfers.** ACE has no list of sites to set up. Your chat app's permissions for `download_file` and `upload_delivery` decide whether each transfer runs. If you allow uploads without asking each time, your chat app chooses the destination.
- **Only verified deliveries can be uploaded.** Use an edited bilingual Word, SDLXLIFF or MQXLIFF file verified on this computer. Unchanged copies, MXLIFF and Smartcat or TilBridge XLIFF deliveries are ineligible. The transfer limit is 25 MiB. If the connection breaks during upload, check with the receiving service before trying again. Acceptance means the service received the copy. It may still need your approval to apply the edits.
- **Browser control bypasses connection limits.** The permissions you give a TMS connection limit only that connection. A chat app that can control a browser where you're signed in can do anything you can do there, and the TMS may record it as your work. If your chat app allows it, block browser control for your TMS.
- **Your chat provider** (Anthropic or OpenAI) receives what appears in the chat, as with any conversation.
- **Finding the client:** ACE sends the document's fingerprint, fingerprints of its source rows and the client or project name, if you gave one. If only similar client names match, the chat asks you which is right. The review continues if nothing matches.
- **Finding a client from an email.** Your chat app reads the email. To identify the client, it sends ACE the sender’s address, the Reply-To address if different, and any supplied company name. This happens before a client is identified. ACE does not save the lookup details.
- **Keeping contacts.** ACE saves contacts and email domains only after you approve the proposed changes. It keeps your confirmation and any supporting evidence supplied with the change.
- **Custom fields.** ACE sends proposed values and any supporting evidence to the service for preview. A preview alone saves nothing. Once you approve a change, ACE keeps the values, your confirmation and any supporting evidence. Replaced and cleared values remain in the history. On request, your workspace operator erases a value and its earlier versions.
- **Keeping a delivery:** with the client's send permission, ACE sends the source and target of every row, including unchanged rows, and records a receipt for the file you saved.
- **Findings when keeping:** ACE reports all outstanding findings together. If an omission is intentional and the finding allows it, explain your decision in chat; one reply can cover several findings with the same reason. For a blocking finding, correct the row, apply and verify again, then ask to keep the corrected delivery.
- **Approving into translation memory:** ACE reads the kept copy on your computer and records your exact words, the file fingerprint, and the source and final target of every unprotected row with text on both sides, including unchanged translations. The receipt reports how many pairs it imported. A later job for that client can then receive an approved translation when the source matches and the languages are compatible. After comparing a reviewer's return, you can say “Use this reviewed version for the client's translation memory”; earlier pairs for changed rows stay in the approval history.
- **Glossaries:** ACE reads a glossary file on your computer, with the send permission of the clients it applies to, and sends its terms, the file name and its fingerprint. It keeps the terms, your exact words and where you chose to apply the glossary. A job receives only the terms found in its rows. A preview alone keeps nothing.
- **Client guidance:** when you ask ACE to remember an instruction, it keeps the instruction, your quoted confirmation, any example or required term, the job, and its evidence. A client email or message excerpt you paste as evidence stays with that decision and isn't shown in later chats. When an instruction comes from supplied material, such as a style guide, ACE keeps the material's name, version, location, and the quoted words or what was seen there, and shows that citation with the instruction in later chats for the same client, or project if you chose one.
- **TMX imports:** with the client's send permission, ACE reads the TMX file on your computer and sends the source and target of each translation unit in the chosen languages, the file name and its fingerprint. The service receives no document labels. The chat can see sampled document labels and translation pairs during inspection and preview. Until you approve the import, ACE holds the uploaded pairs aside and uses none of them. If you don't import an upload, it is kept at least seven days, then deleted when your agency next uploads a TMX file. Once you approve, ACE adds the pairs to the client's translation memory and keeps your exact words and the time. Withdrawing an import stops ACE from using its pairs and keeps them in the history.
- **Translation memory corrections:** ACE keeps the text replaced, its replacement, the pairs you left out, your exact words and each corrected translation; the originals stay in the history. A preview alone keeps nothing.
- **A second MQM evaluation:** if you run one, ACE sends the file's rows, ACE's check findings, and the client's terms and instructions to the model provider you set, using your own API key, and only if the client's authorization names that exact address. Your key stays on this computer; ACE never sends it to the service or shows it in the chat.
- **Searches:** ACE does not keep your concordance search terms, or the questions you ask TilBridge's language reference. A reference question is searched on the ACE service, which also compares it by meaning there; it is not sent to any other service.
- **Error reports:** so we can fix problems quickly, the ACE service sends an error report to Sentry when it fails, and records how long each request takes. A report says which step failed and why, using fixed codes. It never contains document text, file or client names, your token or your network address. Sentry stores reports in the EU.
- **Diagnostics** never contain document text, file names, client names or your token, and nothing is sent automatically.

How long the service keeps each kind of record: [retention schedule](https://ace.tilbridge.com/retention.txt).

## If ACE doesn't respond

**First, quit the chat app completely and open it again.** Use **Quit** from the app's menu; closing the window can leave the app running. This fixes most problems, especially after installing, updating or connecting.

**The chat reads the bilingual file itself, or says it can't find ACE.**
1. Check that **ace-translation** is installed and turned on: in Claude under **Customize → Plugins**, in ChatGPT under **Plugins → TilBridge ACE**. In Claude, also check that the **TilBridge ACE** extension is installed and turned on under **Settings → Extensions**; if it's missing, install it as in [Install](#claude), step 5.
2. On the same page, check that the **Ace Translation Review** skill is turned on.
3. Restart the app, then start a new chat with “Use ACE”, for example “Use ACE to review this translation.”

**ACE says it can't read the file.** Check that you shared the job folder, not just the file, and name the file within it, such as `Originals/Specs.docx`.

**ACE settings don't open, or the page says the link expired.** Ask “Open ACE settings” again. Each link works once, within two minutes.

**The hosted tools are missing after connecting.** Quit and reopen Claude and ChatGPT, both if both were open, then start a new chat. A chat you started before connecting may keep its old list of tools.

**A hosted tool says ACE can't be reached.** The service may be briefly unavailable, and the free tools keep working. Try again later. If the chat says this computer's connection was refused, ask “Open ACE settings” and connect again with a current token from your agency.

**It still doesn't work.** Ask the chat “Save ACE diagnostics.” ACE saves a text file in your Downloads folder and tells you its name. It lists ACE's version, your system and recent error codes. Open it to check, then send it to your ACE contact with a sentence about what you were doing.

## Terminal and manual setup

Most people never need this section.

**The command-line connector** is inside **ace-openai.zip** on the [releases page](https://github.com/tilbridge/ace-connector/releases), in its `server` folder: `ace-connector` for macOS and `ace-connector.exe` for Windows. Use the ZIP from the same release as your installed plugin or extension. Unzip it and open a terminal in the `server` folder.

| Task | macOS (Terminal) | Windows (PowerShell) |
|---|---|---|
| Connect, entering the token at a hidden prompt | `./ace-connector connect` | `.\ace-connector.exe connect` |
| Change a client's permissions | `./ace-connector permissions CLIENT_ID --send true --show true` | `.\ace-connector.exe permissions CLIENT_ID --send true --show true` |
| Allow a client's text to go to a second MQM evaluator | `./ace-connector second-evaluator CLIENT_ID --endpoint https://api.openai.com/v1 --allow true` | `.\ace-connector.exe second-evaluator CLIENT_ID --endpoint https://api.openai.com/v1 --allow true` |

`--send` permits sending that client's job data to ACE; `--show` permits showing their guidance in chat. Use `false` to withdraw either. The client ID comes from the chat when the client is created or found.

**Where ACE keeps its files.** The connection, jobs, permissions, delivery records with the edits they were made from, and saved progress are in:
- macOS: `~/Library/Application Support/ACE/`
- Windows: `%USERPROFILE%\.ace\`

The connection itself is `installation.json` in that folder, readable by programs running as your user. Updating or reinstalling the plugin or the extension keeps everything there. To disconnect this computer, delete only `installation.json` and restart the apps. Your agency can also revoke a computer's connection centrally.

**Manual registration** (without the plugin):
- Claude Code: put the executable on your PATH and run `claude mcp add --transport stdio ace -- ace-connector serve`.
- Codex: add a local STDIO server in the desktop app's MCP settings, or add this to `~/.codex/config.toml` with your own path:

  ```toml
  [mcp_servers.ace]
  command = "/absolute/path/to/ace-connector"
  args = ["serve"]
  env_vars = ["ACE_SERVICE_URL", "ACE_CONNECTOR_DIR", "ACE_INSTALLATION_TOKEN"]
  ```

  On macOS, run `chmod +x /absolute/path/to/ace-connector` first. Keep the token out of this file; the saved connection works without these variables.

**Settings for custom setups.** `ACE_SERVICE_URL` changes the service (default `https://ace.tilbridge.com`) and `ACE_CONNECTOR_DIR` the folder above. A non-empty `ACE_INSTALLATION_TOKEN` takes precedence over the saved connection. A saved connection is sent only to the service it was made with. A desktop app started from the Dock, Finder or Start menu may not see variables set in your shell.

## Licence and notices

The [licence](LICENSE) covers the plugin. Each download and the installed plugin folder include the third-party notices (`THIRD-PARTY-NOTICES.txt` and `RUST-NOTICES.html`).
