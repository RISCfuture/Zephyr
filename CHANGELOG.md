# Changelog

Release notes for Zephyr. The version headings are what
`Scripts/release-notes.sh` reads, and what the Release workflow attaches to a
GitHub release — so a heading is `## <version>`, matching the tag exactly.

## 2.1.1

### Changed

- The Mac App Store edition asks once for your age range, as California law
  requires. Zephyr doesn’t use or keep your answer.

## 2.1.1 de-DE

### Geändert

- Die Version aus dem Mac App Store fragt einmalig nach deiner Altersgruppe,
  wie es kalifornisches Recht verlangt. Zephyr verwendet und speichert deine
  Antwort nicht.

## 2.1.1 fr-FR

### Modifications

- La version du Mac App Store vous demande une seule fois votre tranche d’âge,
  comme l’exige la loi californienne. Zephyr n’utilise ni ne conserve votre
  réponse.

## 2.1.1 es-ES

### Cambios

- La versión del Mac App Store te pregunta una sola vez tu franja de edad, como
  exige la ley de California. Zephyr no usa ni guarda tu respuesta.

## 2.1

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

## 2.1 de-DE

### Neu

- Gib einem Konto einen eigenen Namen: Klicke im Fenster „Konten“ bei
  gedrückter Taste „ctrl“ auf das Konto und wähle „Umbenennen …“. Der neue Name
  erscheint in Zephyr, in der Menüleiste und in den Kurzbefehlen sowie in der
  Seitenleiste des Finders, sobald mehr als ein Konto verknüpft ist.

### Behoben

- In einer sehr großen Dropbox erreichen Änderungen den Finder jetzt in
  Sekunden statt in Minuten, ebenso das dauerhafte Laden eines Ordners.
- Dropbox erlaubt jetzt, sich mit einer E-Mail-Adresse bei mehreren Konten
  anzumelden, etwa bei einer privaten Dropbox und der eines Teams. Zephyr kann
  sie alle verknüpfen: Jedes bekommt einen eigenen Platz in der Seitenleiste
  des Finders, und Konten mit gleichem Namen werden mit ihrem Team oder als
  „Privat“ gekennzeichnet, damit du sie unterscheiden kannst.
- Sind mehrere Konten verknüpft, steht in der Seitenleiste des Finders nicht
  mehr zweimal „Zephyr“ in jeder Zeile, sodass der Teil, der die Konten
  unterscheidet, nicht mehr abgeschnitten wird.

## 2.1 fr-FR

### Nouveautés

- Donnez à un compte le nom de votre choix : dans la fenêtre Comptes, cliquez
  sur le compte tout en maintenant la touche Contrôle enfoncée, puis
  choisissez Renommer…. Le nouveau nom apparaît dans Zephyr, dans la barre des
  menus et dans Raccourcis, ainsi que dans la barre latérale du Finder dès que
  plusieurs comptes sont associés.

### Corrections

- Dans un très gros Dropbox, les modifications parviennent désormais au Finder
  en quelques secondes au lieu de plusieurs minutes, tout comme le maintien
  d’un dossier téléchargé.
- Dropbox permet désormais à une même adresse e-mail de se connecter à
  plusieurs comptes, par exemple un Dropbox personnel et celui d’une équipe.
  Zephyr peut tous les associer : chacun a sa place dans la barre latérale du
  Finder, et les comptes qui portent le même nom sont signalés par leur équipe,
  ou comme Personnel, pour que vous puissiez les distinguer.
- Lorsque plusieurs comptes sont associés, la barre latérale du Finder
  n’affiche plus « Zephyr » deux fois sur la ligne de chaque compte : la partie
  qui distingue les comptes n’est plus tronquée.

## 2.1 es-ES

### Novedades

- Ponle a una cuenta el nombre que quieras: en la ventana Cuentas, haz clic en
  la cuenta con la tecla Control pulsada y elige Renombrar…. El nuevo nombre
  aparece en Zephyr, en la barra de menús y en Atajos, y en la barra lateral
  del Finder cuando hay más de una cuenta vinculada.

### Correcciones

- En un Dropbox muy grande, los cambios llegan ahora al Finder en segundos en
  lugar de minutos, y lo mismo ocurre al mantener descargada una carpeta.
- Dropbox permite ahora que una misma dirección de correo inicie sesión en
  varias cuentas, como un Dropbox personal y el de un equipo. Zephyr puede
  vincularlas todas: cada una tiene su propio lugar en la barra lateral del
  Finder, y las cuentas que comparten nombre se distinguen por su equipo, o
  como Personal.
- Con más de una cuenta vinculada, la barra lateral del Finder ya no muestra
  «Zephyr» dos veces en la fila de cada cuenta, así que la parte que distingue
  las cuentas ya no queda cortada.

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
