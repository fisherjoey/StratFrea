#set document(title: "IT Security & Policy Questionnaire", author: "Joey Fisher Tech")
#set page(
  paper: "us-letter",
  margin: (top: 0.75in, bottom: 0.9in, left: 0.85in, right: 0.85in),
  footer: context {
    set text(size: 9pt, fill: gray)
    grid(
      columns: (1fr, 1fr),
      align(left)[IT Security & Policy Questionnaire],
      align(right)[Page #counter(page).display() of #counter(page).final().first()],
    )
  }
)
#set text(font: "New Computer Modern", size: 10.5pt)
#set par(justify: true, leading: 0.65em)

// ========== CUSTOMIZE PER CLIENT ==========
#let client-name = "________________________________"
#let client-date = "________________________________"
#let prepared-by = "Joey Fisher — Joey Fisher Tech"
#let contact     = "joey@joeyfishertech.com"
// ==========================================

// ---- Helpers ----
#let policy(title, desc, impact, recommended: false) = {
  grid(
    columns: (22pt, 1fr),
    column-gutter: 8pt,
    align: (center + top, left + top),
    text(size: 16pt)[☐],
    [
      *#title*#if recommended [ #h(4pt) #text(size: 8pt, weight: "bold", fill: rgb("#0a7d3a"))[\[recommended\]]]
      #v(1pt)
      #text(size: 10pt)[#desc]
      #v(1pt)
      #text(size: 9.5pt, style: "italic", fill: rgb("#555"))[Impact: #impact]
    ]
  )
  v(9pt)
}
#let section-heading(num, txt) = {
  v(0.3em)
  block(
    width: 100%,
    fill: rgb("#eef2f7"),
    inset: 8pt,
    radius: 2pt,
    stroke: (left: 3pt + rgb("#2a5885")),
    text(size: 13pt, weight: "bold")[#num.  #txt]
  )
  v(0.5em)
}

// ---- Title block ----
#align(center)[
  #text(size: 22pt, weight: "bold")[IT Security & Policy Questionnaire]
  #v(0.2em)
  #text(size: 11pt, fill: rgb("#555"))[Review, check, and return — we'll implement what you pick.]
]
#v(0.6em)

#block(
  width: 100%, inset: 10pt,
  stroke: 0.5pt + rgb("#888"), radius: 3pt,
)[
  #grid(
    columns: (auto, 1fr),
    row-gutter: 8pt, column-gutter: 10pt,
    [*Business Name:*], client-name,
    [*Date:*], client-date,
    [*Prepared by:*], prepared-by,
    [*Questions:*], contact,
  )
]

#v(0.7em)

= How to use this document

This questionnaire lists IT security settings we can put in place on your office computers and user accounts. Each
item is written in plain language, with a short note on how it affects your team day-to-day. Items marked #text(fill:
rgb("#0a7d3a"))[*[recommended]*] are common-sense defaults we suggest for most accounting firms, but everything is
optional.

- #text(weight: "bold")[Check the box] next to each item you want us to implement.
- #text(weight: "bold")[Leave it blank] if you don't want it, aren't sure, or want to discuss first.
- Any item can be added, removed, or adjusted later — this is a starting point, not a contract.

There's space for your own requests at the end.

#pagebreak()

#section-heading("1", [Screen Lock & Unattended Workstations])

#policy(
  "Auto-lock screen after 5 minutes of inactivity",
  "Computers lock themselves when nobody is typing or moving the mouse. Staff re-enter their password to unlock.",
  "Prevents walk-by viewing of client data. Staff unlock their screen several times a day.",
  recommended: true,
)
#policy(
  "Auto-lock screen after 10 minutes (more lenient)",
  "Same protection, longer wait. Useful if staff are often interrupted or stepping away briefly.",
  "Lower friction. Slightly higher exposure if someone's away longer than expected.",
)
#policy(
  "Require password on wake from sleep",
  "If a laptop lid is closed or a desktop goes to sleep, a password is required to wake it up.",
  "Critical for laptops used off-site. Minor friction on office desktops.",
  recommended: true,
)

#section-heading("2", [Password Requirements])

#policy(
  "Minimum 12-character passwords with mix of letters, numbers, and symbols",
  "Enforces strong passwords across all staff accounts.",
  "Initially harder to remember. A password manager (we can recommend one) solves this.",
  recommended: true,
)
#policy(
  "Passwords expire every 90 days",
  "Staff forced to change their password every 3 months.",
  "Mild quarterly inconvenience. Reduces risk from leaked or stolen credentials.",
)
#policy(
  "Lock account after 5 failed login attempts",
  "If someone types the wrong password 5 times, the account temporarily locks.",
  "Blocks password-guessing attacks. A manager or IT can unlock quickly.",
  recommended: true,
)
#policy(
  "Prevent reuse of the last 5 passwords",
  "Staff can't change their password back to one they've used recently.",
  "Forces genuine password changes rather than cycling between two favorites.",
)

#section-heading("3", [User Privileges & Admin Rights])

#policy(
  "Remove local admin rights from standard staff accounts",
  "Regular staff can't install software, change security settings, or modify system files.",
  "Largest security win by far. Staff must ask for admin help to install new software (email or ticket).",
  recommended: true,
)
#policy(
  "Create a separate admin account for each manager who needs one",
  "Managers who need admin powers get a second account used only when elevating. Daily work happens on a standard account.",
  "Small friction for managers (two accounts). Standard practice in all secure IT environments.",
  recommended: true,
)
#policy(
  "Delegate password resets to a designated manager",
  "Instead of calling IT every time a password needs reset, a manager (e.g. office lead) can do it themselves.",
  "Faster password resets during business hours. No full admin rights — only password management.",
)

#section-heading("4", [Software Installation])

#policy(
  "Block staff from installing software",
  "Software installation requires admin rights (covered above), which standard staff don't have.",
  "Stops accidental installs of adware, browser toolbars, or malware. Legitimate software is installed on request.",
  recommended: true,
)
#policy(
  "Maintain an approved software list",
  "We keep a list of approved/licensed software for the firm. Requests outside the list get reviewed.",
  "Clear process for software requests. Prevents \"shadow IT\" where everyone has different tools.",
)
#policy(
  "Automatic Windows and application updates",
  "Windows Update, Chrome, Adobe Reader, etc. update automatically in the background.",
  "Occasional restarts during off-hours. Keeps machines patched against known vulnerabilities.",
  recommended: true,
)

#section-heading("5", [USB & Removable Media])

#policy(
  "Block all USB storage devices (flash drives, external drives)",
  "USB storage plugged into office computers is ignored or blocked. Mice, keyboards, webcams still work.",
  "Strongest protection against data theft and USB-borne malware. Staff can't \"quickly grab a file\" onto a thumb drive.",
)
#policy(
  "Allow USB storage but require encryption",
  "USB drives must be encrypted (BitLocker To Go) before they can be written to.",
  "Middle-ground: staff can still use USB for legitimate purposes, but stolen/lost drives are unreadable.",
  recommended: true,
)
#policy(
  "Log all USB device usage",
  "Record when any USB storage device is plugged in, by whom, and what files were accessed.",
  "Creates an audit trail. Useful for investigations; staff should be told this logging is in place.",
)

#section-heading("6", [Cloud Storage & Personal Accounts])

#policy(
  "Block personal cloud storage (Dropbox, Google Drive, OneDrive personal, iCloud)",
  "Prevents client data from being saved to staff members' personal cloud accounts.",
  "Staff use only firm-approved storage. Personal cloud can still be accessed from personal devices at home.",
  recommended: true,
)
#policy(
  "Force work files to save to the firm's shared drive",
  "Default save locations in office apps point to the firm's file server, not individual Documents folders.",
  "Ensures every return is on the shared drive (and backed up). Staff can't accidentally keep client work only on their laptop.",
  recommended: true,
)
#policy(
  "Block webmail in browsers (personal Gmail, Outlook.com, etc.)",
  "Staff can't check personal email from work computers.",
  "Reduces phishing and data-leak risk. Can feel heavy-handed — most firms skip this unless high-compliance.",
)

#section-heading("7", [Web Browsing & Email Security])

#policy(
  "Managed Chrome / Edge with approved settings",
  "Browser comes pre-configured: bookmarks for firm tools, extensions restricted, auto-sign-in disabled.",
  "Consistent experience across workstations. Blocks random browser extensions that might steal data.",
  recommended: true,
)
#policy(
  "Block known malicious and inappropriate websites",
  "DNS-level filtering blocks malware sites, phishing sites, and (optionally) non-work categories.",
  "Very light touch, very high security benefit. Categories can be tuned to taste.",
  recommended: true,
)
#policy(
  "Disable saving passwords in the browser",
  "Staff can't click \"Save password\" in Chrome/Edge for work accounts.",
  "Pushes toward a proper password manager. Minor friction initially.",
)

#section-heading("8", [Remote Access & VPN])

#policy(
  "Require VPN for any remote access to firm resources",
  "Working from home or on the road requires connecting through the firm's VPN first.",
  "Small extra step when working remotely. Keeps client data off the open internet.",
  recommended: true,
)
#policy(
  "Enforce multi-factor authentication (MFA) on all accounts",
  "After entering a password, staff confirm login with a phone app or text code.",
  "Single biggest protection against account theft. Staff set up their phone once, then it's automatic.",
  recommended: true,
)
#policy(
  "Limit remote access to specific times or days",
  "Staff can only VPN in during business hours (e.g. 6 AM – 10 PM). Optional exceptions for approved staff.",
  "Stops off-hours intrusions. Can be frustrating if staff work unusual hours.",
)

#section-heading("9", [Auditing & Logging])

#policy(
  "Log user logins, file access, and permission changes",
  "Automatic record of who logged in when, what they accessed, and what changed on each system.",
  "Invisible to staff. Critical for investigating any incident or client dispute.",
  recommended: true,
)
#policy(
  "Send alerts on suspicious activity",
  "Failed login spikes, off-hours logins, or access to unusual files trigger an alert to IT.",
  "Early warning on breach attempts. May create occasional false positives we review.",
)
#policy(
  "Retain logs for at least 1 year",
  "Logs are kept on the server for a minimum of 12 months.",
  "Useful for long-tail investigations. Takes some disk space (usually trivial).",
  recommended: true,
)

#section-heading("10", [Device Encryption])

#policy(
  "BitLocker full-disk encryption on all workstations and laptops",
  "The hard drive is encrypted. If a device is stolen, the data is unreadable without the password.",
  "Invisible to staff after setup. Required for any realistic compliance story (PIPEDA).",
  recommended: true,
)
#policy(
  "Escrow BitLocker recovery keys in a central system",
  "Recovery keys are stored securely so IT can recover a locked machine.",
  "Prevents \"I forgot my password and now the laptop is a brick\" situations.",
  recommended: true,
)

#section-heading("11", [Backup & Data Protection])

#policy(
  "Daily automated backup of the shared drive to offsite cloud storage",
  "Every night, all firm files are encrypted and copied to the cloud. Keeps 30 daily + 12 monthly snapshots.",
  "Runs in the background. Protects against ransomware, hardware failure, and accidental deletion.",
  recommended: true,
)
#policy(
  "Weekly test-restore of a random file to verify backups work",
  "Every week, a file is restored from backup and verified. Backups that silently fail are caught fast.",
  "No impact on staff. Critical: \"we have a backup\" is not the same as \"we have a working backup.\"",
  recommended: true,
)
#policy(
  "Keep an additional local backup on a drive in the office",
  "Second copy of backups on an external drive, separate from the cloud backup.",
  "Faster restore for large recoveries. Protects against cloud-provider issues.",
)

#section-heading("12", [User Roles & Delegation])

#policy(
  "Owner / partner has full admin access",
  "One designated person (typically the firm owner) has complete system control.",
  "Expected. Should not be used as a daily account — only when admin action is needed.",
  recommended: true,
)
#policy(
  "Senior staff / office manager can reset passwords and unlock accounts",
  "Designated managers can help staff with common account issues without needing IT.",
  "Faster day-to-day. No access to sensitive system settings.",
)
#policy(
  "All other staff use standard (non-admin) accounts",
  "Everyone else has a normal user account with access to what they need and nothing more.",
  "Standard practice. Staff can do their jobs; they can't accidentally break things.",
  recommended: true,
)
#policy(
  "Separate account for contractors or temporary staff",
  "Short-term users get accounts with limited access and automatic expiry dates.",
  "No risk of forgotten accounts lingering after a contract ends.",
)

#section-heading("13", [Other Requests])

Use the space below for anything specific to your firm — industry rules, a setting you've had before, or a problem you
 want solved.

#v(0.3em)
#box(
  width: 100%, height: 1.5in,
  stroke: 0.5pt + rgb("#888"),
  inset: 8pt,
)

#v(1em)

= Sign-off

By signing below you authorize implementation of the items checked above. Implementation is typically scheduled within
 one week of sign-off. Changes can be reversed or adjusted at any time.

#v(1em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 25pt,
  row-gutter: 30pt,
  [
    #line(length: 100%, stroke: 0.5pt)
    #text(size: 9pt, fill: rgb("#555"))[Client signature]
  ],
  [
    #line(length: 100%, stroke: 0.5pt)
    #text(size: 9pt, fill: rgb("#555"))[Date]
  ],
  [
    #line(length: 100%, stroke: 0.5pt)
    #text(size: 9pt, fill: rgb("#555"))[Printed name]
  ],
  [
    #line(length: 100%, stroke: 0.5pt)
    #text(size: 9pt, fill: rgb("#555"))[IT contact signature]
  ],
)
