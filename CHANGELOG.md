# Changelog

Release notes for Zephyr. The version headings are what
`Scripts/release-notes.sh` reads, and what the Release workflow attaches to a
GitHub release — so a heading is `## <version>`, matching the tag exactly.

## Unreleased

### Added

- Give an account a name of your own: in the Accounts window, Control-click it
  and choose Rename. The new name appears in Zephyr, in the menu bar, and in
  Shortcuts, and in the Finder sidebar once more than one account is linked.

### Fixed

- In a very large Dropbox, changes now reach Finder in seconds rather than
  minutes, and so does keeping a folder downloaded.
- Dropbox now lets one email address sign in to more than one account, such as
  a personal Dropbox and a team’s. Zephyr can link all of them: each gets its
  own place in the Finder sidebar, and accounts that share a name are labeled
  with their team, or as Personal, so you can tell them apart.
- With more than one account linked, the Finder sidebar no longer says
  “Zephyr” twice in each account’s row, so the part that tells the accounts
  apart is no longer cut off.

## 2.0.2

### Added

- Zephyr is now available in German, French and Spanish.

### Fixed

- The `zephyr` command no longer quits without a word when it runs somewhere
  macOS won’t let it reach Zephyr’s shared data, such as inside another
  program’s sandbox. It now says what went wrong and how to fix it.
- The menu bar no longer freezes when the disk is slow to save the summary
  the widget shows.

## 2.0.2 de-DE

### Neu

- Zephyr ist jetzt auf Deutsch, Französisch und Spanisch verfügbar.

### Behoben

- Der Befehl `zephyr` beendet sich nicht mehr kommentarlos, wenn macOS ihm den
  Zugriff auf die gemeinsamen Daten von Zephyr verwehrt, etwa in der Sandbox
  eines anderen Programms. Er sagt jetzt, was schiefgelaufen ist und wie es
  sich beheben lässt.
- Die Menüleiste friert nicht mehr ein, wenn die Festplatte die Übersicht für
  das Widget nur langsam speichert.

## 2.0.2 fr-FR

### Nouveautés

- Zephyr est désormais disponible en allemand, en français et en espagnol.

### Corrections

- La commande `zephyr` ne se ferme plus sans explication lorsque macOS lui
  refuse l’accès aux données partagées de Zephyr, par exemple dans le bac à
  sable d’un autre programme. Elle indique désormais ce qui s’est passé et
  comment y remédier.
- La barre des menus ne se fige plus lorsque le disque tarde à enregistrer le
  résumé affiché par le widget.

## 2.0.2 es-ES

### Novedades

- Zephyr ya está disponible en alemán, francés y español.

### Correcciones

- El comando `zephyr` ya no se cierra sin dar explicaciones cuando macOS le
  impide acceder a los datos compartidos de Zephyr, por ejemplo, dentro del
  entorno aislado de otro programa. Ahora indica qué ha fallado y cómo
  solucionarlo.
- La barra de menús ya no se bloquea cuando el disco tarda en guardar el
  resumen que muestra el widget.

## 2.0.1

### Fixed

- Keeping a very large folder downloaded, ignoring it, or deleting it on
  Dropbox no longer makes Zephyr stop syncing. A folder with more than about
  20,000 items beneath it could crash the part of Zephyr that talks to Finder.
  Such changes now reach Finder in several smaller steps, and a folder with
  that many items directly inside it opens without trouble too.
- When GitHub is too busy to answer Check for Updates, Zephyr now says so and
  suggests trying again later, instead of reporting a network error. Zephyr
  also keeps working while that message, or the “up to date” message, is on
  screen.

## 2.0

### Requirements

- Zephyr now requires macOS 27. On macOS 26 the last version you can run is
  1.1, and it keeps working — but it will not see further updates.

## 1.1

### New

- Keep a folder or a file downloaded on this Mac. A kept item is fetched right
  away, stays current as it changes on Dropbox, and is never evicted to reclaim
  disk space. Right-click an item in Finder and choose Keep Downloaded on This
  Mac; Stop Keeping Downloaded on This Mac hands the space back. Zephyr's
  Settings lists everything you are keeping downloaded.

### Changed

- Zephyr's website has moved to zephyrmac.app.

### Fixed

- Putting an item back on Dropbox and resuming its syncing now works. It
  reported that the file did not exist, and a folder came back empty on both
  sides even though its contents were still held on this Mac. Putting a folder
  back now restores everything beneath it, subfolders included.
- A Dropbox outage no longer reads as a broken account: a token request Dropbox
  answers with a server error or a rate limit is retried, and one that keeps
  failing reports a connection problem instead of asking you to relink.
- Renaming or moving many files at once no longer stalls. Zephyr sends Dropbox
  one change at a time instead of racing them into its rate limit, and a rename
  Dropbox has already made no longer shows up as a sync issue.

## 1.0

- First release.
