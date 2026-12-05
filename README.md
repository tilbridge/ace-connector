# ACE Connector

Open a bilingual DOCX locally, apply submitted edits and verify the delivered file. The free plugin includes the review skill and three tools: `read_local`, `apply_local` and `verify_local`. These work without an ACE account or subscription. Hosted tools use an installation credential issued by your agency.

The [pilot licence](LICENSE) covers the plugin. The installed plugin folder and downloads include the third-party notices.

## Install in Claude Desktop on macOS

For free translation review, open **Customize → Plugins**, add a marketplace from a repository, and enter `tilbridge/ace-connector`. Select **ace-translation** and install it. The plugin includes the local connector and the review skill. You can also upload the Claude plugin ZIP in **Customize → Plugins**.

For the standalone extension with a hosted credential field, download **ace.mcpb** from the repository’s Releases page. Open it in Claude Desktop, review the extension details and install it. Both Intel and Apple Silicon Macs use this file. Enter your installation credential in the sensitive field to enable hosted tools. Leave it blank for local use. Your agency sets up send and show permissions on this Mac for each pilot client. Desktop users can complete installation without a terminal.

For your first review, follow the [job folder guide](#review-a-translation-from-a-job-folder).

## Review a translation from a job folder

1. Create one folder for the job. Keep the bilingual DOCX and any references you want Claude to consult inside it. Use subfolders if helpful, for example `Originals/` for incoming files, `References/` for a glossary or brief, and `Deliveries/` for edited copies.
2. In Claude Desktop, choose **+ → Add folder** and select the job folder. Attaching an individual DOCX uploads a copy to the chat. Adding the folder lets Claude give ACE the location of the original on your Mac.
3. With the plugin installed, type “Review this translation.” With the standalone extension, choose the connector’s `review-translation` prompt in a host that lists MCP prompts or ask “Review the Kazakh translation in this folder.” Leave the filename blank when the folder contains one bilingual DOCX. If several files match, choose the one to review. You can also name files and references explicitly:

   > Use ACE to review the Kazakh translation in Originals/Specs.docx. Consult References/Glossary.xlsx for terminology. Show me the proposed edits before changing anything.

4. Select the edits you want, then ask: “Use ACE to apply my selections, save the copy under Deliveries, and verify it.” Claude should show **ACE Connector: Apply local** and **Verify local**. Use the exact delivery path returned by ACE when importing into your CAT tool. The delivered file keeps the original filename.

If ACE says it cannot read the file, check that the folder is attached and name the file within it, such as `Originals/Specs.docx`. If the chat used its own document tools, say “Use ACE” and retry.

## Claude Code and client permissions

Unzip **ace-connector-macos.zip** for the universal executable and its notices. Place it on your PATH and make it executable. Register it with `claude mcp add --transport stdio ace -- ace-connector serve`. For hosted work, supply ACE_SERVICE_URL=https://ace.tilbridge.com, ACE_INSTALLATION_TOKEN and ACE_CONNECTOR_DIR through the launching environment. Desktop uses the directory `~/Library/Application Support/ACE`. Use your installation credential only.

For a manual installation, the agency operator runs `ace-connector permissions CLIENT_ID --send true --show true` with the same environment and directory as the host. Your agency provides the client ID. Sending permits row data to go to ACE. Showing permits client guidance to appear in chat.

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

For free tools, leave the three variables unset. For hosted use, your agency supplies them in the environment of the process launching Codex. Keep the credential out of the TOML file. A desktop app launched from Finder may have a different environment from your shell. Restart the host and check the ACE tools in MCP settings or with `/mcp` in the CLI. Codex usage follows your account plan. This local setup requires a host on the Mac. [OpenAI MCP setup](https://learn.chatgpt.com/docs/extend/mcp)

DOCX bytes stay on your machine. Hosted work can send row text, submitted targets, hashes and approved evidence. Your chat provider can receive the content shown in chat. [Pilot retention schedule](https://ace.tilbridge.com/retention.txt)
