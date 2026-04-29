# tech-dictionary

An AppleScript that bulk-adds IT, security, and networking acronyms to macOS **Text Replacements**, which then sync to your iPhone (and other Apple devices) via iCloud Keychain — so autocorrect stops mangling `GUI` into "guide", `SIEM` into "seem", and so on.

## Why

iOS/macOS autocorrect has no idea what most IT acronyms are. The trick: adding an entry to Text Replacements where **Replace = With = the same word** registers that word in your personal dictionary, so autocorrect leaves it alone. Doing this 95 times by hand is tedious; this script does it for you in about two minutes.

## What it does

Drives the **System Settings → Keyboard → Text Replacements** sheet via macOS accessibility scripting. For each acronym in `acronymList`, it:

1. Clicks the `+` button
2. Types the acronym in the **Replace** field
3. Tabs to the **With** field
4. Types the same acronym
5. Presses Return

The acronym list ships with ~95 common terms covering security (SIEM, EDR, MDR, XDR, IDS, IPS, WAF), identity (SSO, MFA, IAM, RBAC, SAML, OAuth, OIDC), networking (VLAN, VPN, DNS, DHCP, FQDN, CIDR, OUI, MAC, ARP, BGP, OSPF), Apple/Microsoft management (MDM, RMM, SCCM, Intune, GPO, OU, AD, LDAP), K12-specific (FERPA, COPPA, CIPA, IEP, LMS, SIS), and infrastructure (RAID, NAS, SAN, iSCSI, PoE, UPS). Edit `acronymList` at the top of the script to customize.

## Requirements

- **macOS Tahoe (26.x)** — UI element paths in the script are specific to this System Settings layout. Earlier versions (Sonoma 14, Sequoia 15) likely need a different element path. The included diagnostic scripts can re-discover the path on other versions.
- iCloud Keychain enabled — needed for sync to iPhone
- Accessibility permission for Script Editor — granted via **System Settings → Privacy & Security → Accessibility** the first time you run the script

## Usage

1. Open `add-tech-dictionary.applescript` in **Script Editor**.
2. **Recommended for first run:** set `property testMode : true` — only attempts the first 3 entries so you can verify nothing's broken before committing to the full batch.
3. Click **Run** (Cmd+R). A confirmation dialog appears.
4. When System Settings opens, **manually click** the "Text Replacements..." button in the Keyboard pane. The script waits up to 90 seconds for the sheet to appear, then takes over.
5. Don't touch the mouse or keyboard while it runs.
6. After verifying the test entries appear correctly, flip `testMode` back to `false` and run again for the full list.
7. Within 1–2 minutes, the entries sync to your iPhone via iCloud Keychain.

## Customizing the list

Edit the `acronymList` property at the top of `add-tech-dictionary.applescript`. Each entry becomes a Text Replacement where the trigger and the expansion are identical — that's what tells autocorrect "this is a real word, leave it alone." If you want classic shortcut→phrase replacements (e.g., `omw` → `On my way!`), add those manually in System Settings; this script is purpose-built for the dictionary-injection pattern.

## Files

| File | Purpose |
|------|---------|
| `add-tech-dictionary.applescript` | Main bulk-add script |
| `diagnose-ui.applescript` | Inspects the System Settings UI tree at the top level — useful for confirming the Text Replacements sheet exists |
| `diagnose-deep.applescript` | Drills into nested groups to find the `+` button's element path |
| `ui-diagnosis.txt` / `ui-diagnosis-deep.txt` | Captured UI hierarchy from macOS 26.4.1 — reference for what the structure looked like when this was built |

## When it breaks

If Apple updates System Settings and the script stops working (most likely the `+` click fails silently and zero entries get added), run `diagnose-deep.applescript` with the Text Replacements sheet open. It dumps the full UI tree to `ui-diagnosis-deep.txt`, which will show the new element path. The current script targets:

```
button 1 of group 1 of scroll area 1 of group 1 of sheet 1 of window 1
```

Update that path in `add-tech-dictionary.applescript` to match whatever the diagnostic finds.

## License

Public domain — do whatever you want with it.
