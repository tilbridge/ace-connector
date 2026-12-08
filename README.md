# ACE Connector

Open a bilingual DOCX locally, apply submitted edits and verify the delivered file. The free plugin includes the review skill and six tools: `read_local`, `apply_local`, `verify_local`, `save_working_brief`, `read_working_brief` and `save_edits`. These work without an ACE account or subscription. Hosted tools use an installation credential issued by your agency.

The [pilot licence](LICENSE) covers the plugin. The installed plugin folder and downloads include the third-party notices.

## Install in Claude Desktop on macOS

For free translation review, open **Customize → Plugins**, add a marketplace from a repository, and enter `tilbridge/ace-connector`. Select **ace-translation** and install it. The plugin includes the local connector and the review skill. You can also upload the Claude plugin ZIP in **Customize → Plugins**. Both Intel and Apple Silicon Macs use the same plugin.

For your first review, follow the [job folder guide](#review-a-translation-from-a-job-folder).

## Review a translation from a job folder

1. Create one folder for the job. Keep the bilingual DOCX and any references you want Claude to consult inside it. Use subfolders if helpful, for example `Originals/` for incoming files, `References/` for a glossary or brief, and `Deliveries/` for edited copies.
2. In Claude Desktop, choose **+ → Add folder** and select the job folder. Attaching an individual DOCX uploads a copy to the chat. Adding the folder lets Claude give ACE the location of the original on your Mac.
3. With the plugin installed, type “Review this translation.” Leave the filename blank when the folder contains one bilingual DOCX. If several files match, choose the one to review. You can also name files and references explicitly:

   > Use ACE to review the Kazakh translation in Originals/Specs.docx. Consult References/Glossary.xlsx for terminology. Show me the proposed edits before changing anything.

4. Select the edits you want, then ask: “Use ACE to apply my selections, save the copy under Deliveries, and verify it.” Claude should show **ACE Connector: Apply local** and **Verify local**. Use the exact delivery path returned by ACE when importing into your CAT tool. The delivered file keeps the original filename.

If ACE says it cannot read the file, check that the folder is attached and name the file within it, such as `Originals/Specs.docx`. If the chat used its own document tools, say “Use ACE” and retry.

With a hosted connection, the client brief also lists near matches for segments without an exact approved translation: similar approved segments, with what changed in the source. You can also ask to search the client's approved translations for a word or phrase, in the source or the target. ACE does not keep your search terms.

When you approve a correction of the client's approved translations, ACE retains the text replaced, its replacement, the pairs you left out, your exact words and each corrected translation. The approved originals stay in the history. A preview alone keeps nothing.

When you ask ACE to remember client guidance, ACE retains the instruction, your quoted confirmation, any example or required term, and the job and any referenced comparison and row. ACE also retains the exact client email or message excerpt you paste as evidence for a saved instruction. Later briefs serve the guidance for that client and language direction.

## Connect a Mac for hosted work

In Claude or ChatGPT, ask “Open ACE settings.” In ChatGPT’s Codex mode, ACE settings open beside the chat. In Claude Desktop, the chat gives you a link: paste it into the browser pane beside the chat. The link works once, within two minutes. The panel shows whether this Mac is connected. Select **Connect this Mac in your browser** to open the sign-in page in your regular browser. Paste the installation token from your agency there, not in the chat or the panel, and select **Connect**. ACE checks the token and saves it only if the service accepts it. Then **quit and reopen Claude or ChatGPT** (both if both were open): neither app picks up new tools while running. Both plugins under the same macOS user account read the same installation. Once connected, you can close both pages; they also stop when you quit the app, and after 30 minutes without use. To open them again, ask the chat “Open ACE settings.”

To connect from a terminal instead, use the **ace-connector-macos.zip** download from the same build as the installed plugins. Unzip it, open Terminal in the extracted folder, run `./ace-connector connect` and enter the token at the hidden prompt.

A new token starts with no client permissions on this Mac. To use existing clients with it, grant send and show permissions again with the `permissions` command below. Jobs and delivery records stay with the previous connection. If ACE can't be reached, the paid tools stay listed and report the outage; if the service refuses this Mac's token, the chat offers to open ACE settings. The free tools also work when signed out. Sending permits row data to go to ACE. Showing permits client guidance to appear in chat.

Share the job folder and ask to review the translation. To identify the client, ACE sends the document hash, source-row hashes and optional client name. The review continues if there is no match. When you ask to keep the verified work for a client, the chat checks the client name. Confirm creation only if this Mac may send that client’s job data to ACE and show their guidance in chat. This creates the client and records both permissions on this Mac. To change them later, run `./ace-connector permissions CLIENT_ID --send false --show false` with the returned client ID and your chosen settings.

The default service is `https://ace.tilbridge.com`. The origin and token are saved together in `~/Library/Application Support/ACE/installation.json`, accessible to that user. Processes running as that user may read it. Jobs, permissions and delivery journals remain in the existing per-installation subdirectory, outside plugin caches. An upgrade keeps them. To sign out locally, remove only `installation.json`, clear any explicitly configured installation token and restart the hosts. Your agency can revoke the installation centrally.

For manual Claude Code setup, place the executable on your PATH and register it with `claude mcp add --transport stdio ace -- ace-connector serve`. For custom setups, `ACE_CONNECTOR_DIR` and `ACE_SERVICE_URL` override the defaults. A non-empty `ACE_INSTALLATION_TOKEN` takes precedence over the saved file. A saved credential is sent only to its recorded service origin.

## Install in ChatGPT desktop (Codex) and Codex CLI

For a pilot install without a terminal, upload the OpenAI plugin ZIP under **Plugins → Add**, then install **ace-translation**. In **Codex mode**, select the local job folder and ask “Review this translation.” The regular ChatGPT chat tested on macOS offered file attachments but no local folder picker.

For a shared marketplace, your administrator can configure the source for your team. To register it yourself, run `codex plugin marketplace add tilbridge/ace-connector`. Restart Codex, select the marketplace in the Plugins Directory and install **ace-translation**.

### Manual server setup

Unzip **ace-connector-macos.zip** to obtain the **ace-connector** executable, place it in a folder you control and run `chmod +x /absolute/path/to/ace-connector` with its actual path. In the desktop app’s Codex settings, open **MCP servers** and add a local STDIO server with that executable as the command and `serve` as its argument. The CLI, desktop Codex and IDE extension share the user configuration. To configure them once, use this entry in `~/.codex/config.toml` and replace the example path:

```toml
[mcp_servers.ace]
command = "/absolute/path/to/ace-connector"
args = ["serve"]
env_vars = ["ACE_SERVICE_URL", "ACE_CONNECTOR_DIR", "ACE_INSTALLATION_TOKEN"]
```

On macOS the saved installation works without these variables. Without a saved credential or an environment token, only the free tools appear. Keep the credential out of the TOML file. A desktop app launched from Finder may have a different environment from your shell. Restart the host and check the ACE tools in MCP settings or with `/mcp` in the CLI. Codex usage follows your account plan. This local setup requires a host on the Mac. [OpenAI MCP setup](https://learn.chatgpt.com/docs/extend/mcp)

DOCX bytes stay on your machine. When you ask to keep a verified delivery for a client, the connector sends the source and target of every row, including unchanged rows, under that client’s send permission. ACE records a receipt for the file you already saved. ACE reports outstanding findings together. If an omission is intentional and the finding allows confirmation, explain your decision in chat. One reply can confirm several findings. If different findings have different reasons, confirm them separately. The connector records your words in its local delivery journal and retries the same verified delivery. For a blocking finding, correct the affected row, apply and verify the edit, then ask to keep the corrected delivery. Your chat provider can receive the content shown in chat. [Pilot retention schedule](https://ace.tilbridge.com/retention.txt)

After keeping a delivery, say “Save this final translation to this client’s translation memory” if you want its translations reused. ACE reads the kept copy on your Mac and records your exact approval, the file hash, and the source and final target of every unprotected row with text on both sides, including unchanged translations. The approval receipt reports the number of pairs imported. A later job for that client can receive an approved translation when its source matches and the languages are compatible. After comparing a reviewer return, you can say “Use this reviewed version for the client’s translation memory.” Its receipt names the reviewed file and counts newly imported pairs. Earlier pairs for changed rows stay in the approval history. Unchanged pairs and alternatives from other jobs remain available.
