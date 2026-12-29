---
id: "privacy"
title: "Datenschutzerklärung von Kitway"
slug: "privacy"
legalDocument: true
originalLanguage: "en"
---

Fassung vom 29. Dezember 2026.

---

Kitway ist eine iPhone-App, die einen Ausflug plant. Diese Erklärung beschreibt, welche Daten die App
verarbeitet und warum.

**Verantwortlich:** Oleksandr Solokha, oleksandr.solokha@gmail.com.

## Kurzfassung

- Kitway enthält keine Werbung und verfolgt Sie nicht über Apps und Websites anderer Unternehmen hinweg.
- Sie legen kein Konto an. Die App meldet Sie anonym an.
- Ihre Pläne und Erinnerungen werden auf Ihrem iPhone gespeichert. Ihre Erinnerungen werden zusätzlich mit Ihrer privaten iCloud-Datenbank synchronisiert.
  Kitway hat keinen eigenen Server und kann die Erinnerungen nicht einsehen.
- Um einen Plan zu erstellen, sendet die App die Angaben zum Tag an das Gemini-Modell von Google. Bei einem Wochenendplan in Ihrer
  Heimatstadt gehören dazu die Namen von Orten, die Sie dort bereits besucht haben.
- Kitway speichert Ihre aktuelle Position nicht.
- Sie können in der App alle Ihre Daten exportieren und alle Ihre Daten löschen.

## Daten auf Ihrem Gerät

Kitway speichert Ihre Daten auf Ihrem iPhone:

- **Pläne und Reisen:** die Stadt, der Tag, die Orte jedes Plans sowie Angaben dazu, welche Orte Sie wann besucht haben
  und welche Stimmung und welche Notiz Sie zu einem Ort hinzugefügt haben. Pläne werden nicht synchronisiert.
- **Erinnerungen:** die abgeschlossenen Tage mit den besuchten Orten, ihren Koordinaten, den erhaltenen Stickern
  sowie Ihren Notizen und Stimmungen. Eine Erinnerung enthält außerdem die Angaben zu jedem Ort aus dem Plan und, falls eines
  gefunden wurde, ein Foto des Ortes von Wikimedia Commons mit seiner Lizenz und, falls Commons ihn angibt, seinem Urheber. Erinnerungen werden über
  Ihre private iCloud-Datenbank synchronisiert (siehe unten).
- **Fotos in Erinnerungen** sind Verweise auf Fotos in Ihrer Mediathek. Kitway kopiert sie nicht und lädt sie nicht hoch.
  Die App speichert nur die Kennungen, die iOS vergibt, um das Foto wiederzufinden.
- **Sprachnotizen** werden auf Ihrem iPhone in Text umgewandelt. Kitway speichert nur den Text, nie die Audioaufnahme.
- **Ihr Reiseprofil:** was Sie beim Onboarding gewählt haben (Reisemodus, Budget, Fortbewegung, Interessen,
  Begleitung) und, falls Sie „Neues daheim“ gewählt haben, Ihre Heimatstadt.
- **Im iOS-Schlüsselbund:** die anonyme Anmeldesitzung von Firebase; ein Vermerk, dass Sie das Onboarding abgeschlossen haben;
  und zwei Zähler für Kitway Free: die Pläne und die Bonus-Wochenendpläne, die Sie in diesem Monat erstellt haben (jeweils nur das Jahr,
  der Monat und eine Zahl).
- **Einzelne Einstellungen** in den Voreinstellungen der App, zum Beispiel ob Sie Nutzungsdaten teilen.

<!-- Code: `Packages/Storage/Sources/Storage/KitwaySchemaV1.swift`, `Packages/Storage/Sources/Storage/FreePlan/`,
`Packages/VoiceNotes/Sources/VoiceNotes/SpeechVoiceRecorder.swift`. -->

### iCloud

Erinnerungen werden über Apples CloudKit mit Ihrer privaten iCloud-Datenbank synchronisiert. Apple speichert sie unter
Ihrem Apple Account; Kitway kann sie nicht lesen. Wenn Sie iCloud für Kitway ausschalten, bleiben Erinnerungen auf diesem iPhone.
<!-- Entscheidung: `docs/decisions/0028-memory-storage-and-apple-data.md`. -->

## Daten, die Ihr Gerät verlassen

### Anonymes Konto

Beim Start meldet sich die App anonym bei Firebase Authentication von Google an und
erhält eine zufällige Kontokennung. Die Kennung ist nicht mit Ihrem Namen, Ihrer E-Mail-Adresse oder Ihrer
Telefonnummer verknüpft; Kitway fragt nicht danach. Kitway speichert unter dieser Kennung nichts
auf einem Server.

<!-- Code: `App/Sources/Firebase/FirebaseAuthSession.swift`, `Packages/Core/Sources/Core/SessionStore.swift`. -->

### Erstellung von Plänen

Um einen Plan zu erstellen, sendet die App über Firebase AI Logic eine Anfrage an das Gemini-Modell von Google. Die Anfrage
enthält die Stadt und ihre Region, den Tag und den geplanten Zeitraum, die Zeitzone, den Reisemodus, das
Budget, die Fortbewegung, Ihre Interessen, wer Sie begleitet, ob der Tag an einem Flughafen beginnt und endet,
das Wetter in diesen Stunden und die Sprache des Plans. In einigen Fällen enthält sie mehr:

- **Ihre eigenen Worte (Premium):** der Text, den Sie beim Planen eines Tages unter „Sonst noch etwas?“ eingeben, bis zu 140 Zeichen.
- **Ein Reisetag:** die Namen der Orte der vorherigen Tage.
- **Ein Wochenendplan zu Hause** (ein Samstag oder Sonntag in Ihrer Heimatstadt): die Namen von bis zu 30 Orten, die Sie in dieser
  Stadt bereits besucht haben, die zuletzt besuchten zuerst, damit der Plan sie nicht wiederholt. Die App entnimmt die Namen Ihren
  Erinnerungen. Die Liste enthält keine Koordinaten, Besuchszeiten, Notizen, Stimmungen oder Fotos. Sie dient nur der Erstellung
  des Plans und wird nicht an die Analyse gesendet.

Kitway fügt der Anfrage weder Ihre Koordinaten noch die Notizen und Stimmungen, die Sie zu Orten hinzufügen, noch Ihre Fotos hinzu. Der Text, den Sie unter „Sonst noch etwas?“ eingeben, geht so in die Anfrage, wie Sie ihn eingegeben haben. Die Anfrage enthält die
anonyme Kontokennung und das App-Check-Token (siehe unten). Google verarbeitet die Anfrage, um sie zu beantworten.
<!-- Code: `Packages/PlanEngine/Sources/PlanEngine/Generation/PlanPrompt.swift`,
`Packages/Core/Sources/Core/Plan/HomeWeekend.swift`. -->

### Standort

Kitway fragt nur dann nach Ihrem Standort, wenn Sie die App verwenden. Die App nutzt Ihre Position, um die Stadt zu
ermitteln, in der Sie sich befinden, das Wetter anzuzeigen und den Tag zeitlich zu planen. Die Position geht für
diese Anfrage an Apple (Karten und Wetter). Wenn Sie einen Tag gestartet haben, fragt Kitway Ihre Position erneut
ab, solange die App geöffnet ist. So erkennt Kitway, wann Sie einen Stopp erreichen. Kitway sendet Ihre Position
nicht an Google. Für die Planerstellung erhält Google als Ortsangabe nur die Stadt und ihre Region. Kitway
speichert Ihre Position nicht und verwendet sie nicht für die Nutzungsanalyse. Sie können stattdessen eine Stadt
von Hand wählen.
<!-- Code: `Packages/Places/Sources/Places/CoreLocationProvider.swift`. -->

### Integritätsprüfung der App

Die App nutzt Firebase App Check mit Apples App Attest, um zu bestätigen, dass Anfragen von
einer echten Kopie von Kitway auf einem echten Gerät kommen. Dabei wird eine kryptografische Bestätigung
verwendet, die Apple ausstellt und Google prüft; sie enthält keine personenbezogenen Informationen.
<!-- Code: `App/Sources/Firebase/FirebaseBootstrap.swift`. -->

### Technische Daten, die Google verarbeitet

Firebase wird von Google bereitgestellt. Laut der Dokumentation von Google kann Google
technische Daten wie die IP-Adresse und Geräteinformationen verarbeiten, um den Dienst bereitzustellen und
abzusichern. Google erhebt Diagnosedaten, die nicht mit Ihnen verknüpft sind. Google handelt bei diesen Daten als
Auftragsverarbeiter für uns. Siehe die Datenschutzinformationen von Firebase unter
`https://firebase.google.com/support/privacy`.

### Analyse

Kitway erfasst mit Google Analytics for Firebase, wie Sie die App nutzen. Kitway erfasst zum Beispiel den Abschluss eines Tages,
die Anzahl der besuchten Orte (0 bis 3) und Ihre Antwort auf die Frage zum
Ticket. Entfernungen und Zeiten werden nur als Wertebereiche übermittelt, etwa „3–6 km“.

Kitway fügt Ereignissen nie einen Ort, eine Stadt, ein Land, Koordinaten, Links, Notizen, eine Stimmung, Fotos oder
Ihre Kontokennung hinzu. Kitway verwendet die Werbe-ID nicht und verfolgt Sie nicht
über andere Apps hinweg. Google erhält bei jeder Übertragung Ihre IP-Adresse und kann
daraus eine ungefähre Region ableiten.

Die Analyse ist standardmäßig eingeschaltet. Sie können sie in der App ausschalten: Kitway → Einstellungen → Datenschutz & Berechtigungen →
„Nutzungsdaten teilen“. Mit demselben Schalter deaktivieren Sie auch die Absturzberichte.
<!-- Code: die Liste der Ereignisse — `Packages/Core/Sources/Core/Analytics/AnalyticsEvent.swift`; das Senden und der Schalter —
`App/Sources/Firebase/FirebaseAnalyticsSink.swift`; Werbesignale, IDFV und automatische Bildschirmaufrufe sind
in `App/Info.plist` ausgeschaltet. -->

### Absturzberichte

Wenn Kitway abstürzt, sendet die App über Firebase Crashlytics, das von Google bereitgestellt wird, einen Absturzbericht. Der
Bericht enthält, wo in der App der Absturz passiert ist, das Gerätemodell, die iOS- und App-Version sowie eine zufällige
Kennung dieser Installation. Kitway fügt einem Bericht nie Text, einen Ort, Koordinaten, Notizen oder Ihre
Kontokennung hinzu.

Der Schalter „Nutzungsdaten teilen“ steuert auch den Versand von Absturzberichten. Solange er ausgeschaltet ist, sendet Kitway keine Absturzberichte und
löscht die nicht gesendeten Berichte, sodass Kitway beim späteren Einschalten keine Absturzberichte aus dieser Zeit sendet.
<!-- Code: `App/Sources/Firebase/FirebaseAnalyticsSink.swift`. Entscheidung: `docs/decisions/0059-crashlytics-follows-usage-switch.md`. -->

### Fotos von Orten

Um ein Foto eines Ortes anzuzeigen, fragt Kitway bei Wikipedia, Wikidata und Wikimedia Commons an, die von der
Wikimedia Foundation betrieben werden. Eine Anfrage enthält den Titel des Artikels zum Ort, die Koordinaten des Ortes und die
Sprache des Plans. Sie enthält nicht Ihre Position, Ihre Kontokennung, Ihre Notizen oder Ihre Fotos.
Wikimedia erhält bei jeder Anfrage Ihre IP-Adresse. Siehe die Datenschutzrichtlinie von Wikimedia unter
`https://foundation.wikimedia.org/wiki/Policy:Privacy_policy`.
<!-- Code: `Packages/Places/Sources/Places/WikipediaPhotoSource.swift`. -->

### Karten, Wetter und Käufe

- **Apple Karten und WeatherKit** beantworten Anfragen zu Orten, Routen und Wetter. Apple erhält den Ort oder
  die Position, auf die sich die Anfrage bezieht.
- **Käufe** (Premium und der Trip Pass) werden von Apple abgewickelt. Kitway erhält Ihre Zahlungsdaten
  nicht. Ihre Käufe gehören zu Ihrem Apple Account.

## Ihre Daten exportieren

Kitway → Einstellungen → Datenschutz & Berechtigungen → Deine Daten → „Meine Daten exportieren“ erstellt ein ZIP-Archiv mit einer JSON-Datei
mit Ihren Plänen, Reisen, Erinnerungen (mit ihren Notizen und Stimmungen) und Ihrem Reiseprofil sowie mit den von Wikimedia Commons stammenden Ortsfotos,
die in Ihren Erinnerungen gespeichert sind. Sie können es speichern oder teilen. Das Archiv enthält die Orte und Datumsangaben Ihrer
Tage; teilen Sie es daher nur mit Personen, denen Sie vertrauen. Es enthält nicht Ihre eigenen Fotos und nicht deren Kennungen.
<!-- Code: `Packages/Storage/Sources/Storage/UserDataExport.swift`. -->

## Ihre Daten löschen

Kitway → Einstellungen → Datenschutz & Berechtigungen → Deine Daten → „Alle Daten löschen“ löscht:

- Ihr anonymes Konto in Firebase Authentication;
- Ihre Pläne, Reisen, Erinnerungen und Ihr Reiseprofil auf diesem iPhone;
- Ihre Erinnerungen in iCloud bei der nächsten Synchronisierung und damit auch auf Ihren anderen Geräten;
- den Onboarding-Vermerk und die eigenen Aufzeichnungen der App zu Ihren Tagen (zum Beispiel eine offene Frage zum Ticket);
- die Analysekennung dieser Installation, damit spätere Ereignisse nicht mit früheren verknüpft werden;
- die Absturzberichte, die noch nicht gesendet wurden.

Danach startet Kitway wie nach einer Neuinstallation, mit einem neuen anonymen Konto. Das Löschen erfordert eine
Internetverbindung. Wenn die App den Server nicht erreicht, wird nichts gelöscht, und Sie können es erneut versuchen. Wenn nur ein Teil
der Daten auf dem iPhone gelöscht wurde, schließt „Erneut versuchen“ das Löschen ab.

Erhalten bleiben:

- die Anzahl der Free-Pläne und die Anzahl der Bonus-Wochenendpläne, die Sie in diesem Monat erstellt haben. Kitway speichert die Zählerstände
  ohne Kennung, damit die monatlichen Limits für Kitway Free bestehen bleiben;
- Premium und der Trip Pass, weil sie zu Ihrem Apple Account gehören;
- Ihre Wahl bei „Nutzungsdaten teilen“;
- Analyseereignisse, die bereits gesendet wurden. Sie enthalten Ihre Kontokennung nicht, und Google speichert sie
  für die in Google Analytics geltende Aufbewahrungsfrist.

<!-- Code: `Packages/Core/Sources/Core/UserData/FreshStart.swift`. Entscheidung: `docs/decisions/0035-delete-all-data-and-export.md`. -->

### Wenn Sie die App entfernen

Wenn Sie die App entfernen, werden die Pläne, Erinnerungen und Einstellungen gelöscht, die in der App auf diesem iPhone gespeichert sind. Nicht gelöscht werden:

- Ihre Erinnerungen in iCloud;
- das anonyme Konto in Firebase Authentication;
- die Einträge im iOS-Schlüsselbund, die iOS nach dem Entfernen einer App behält: die Firebase-Anmeldesitzung, der
  Onboarding-Vermerk (damit Kitway Sie wieder begrüßen kann) und die Anzahl der Free-Pläne und der Bonus-Wochenendpläne in diesem Monat.

Wenn Sie Kitway erneut installieren, meldet sich die App beim ersten Start vom alten Konto ab und erhält ein neues.
Das alte Konto enthält nur seine zufällige Kennung, weil Kitway darunter nichts speichert. Um alles zu löschen, verwenden Sie „Alle Daten löschen“,
bevor Sie die App entfernen: Damit werden das Konto, Ihre Daten und der Onboarding-Vermerk gelöscht. Die Zählerstände für Kitway Free
bleiben erhalten. Wenn ein altes Konto gelöscht werden soll, schreiben Sie an oleksandr.solokha@gmail.com.

## Ihre Wahlmöglichkeiten und Rechte

- **Standort, Fotos und Mikrofon:** Sie können den Zugriff in den iOS-Einstellungen jederzeit verweigern oder widerrufen.
- **Analyse und Absturzberichte:** Sie können sie in der App ausschalten (siehe oben).
- **Export und Löschung:** in der App (siehe oben).
- Wenn Sie sich in der EU, im EWR, im Vereinigten Königreich oder in der Ukraine befinden, haben Sie das Recht auf Auskunft über Ihre
  personenbezogenen Daten sowie auf deren Berichtigung, Löschung und Export, das Recht, der Verarbeitung zu widersprechen, und das Recht, sich bei Ihrer
  Datenschutzbehörde zu beschweren.

## Kinder

Kitway richtet sich an Personen ab 18 Jahren. Die App richtet sich nicht an Personen unter 18: Der KI-Dienst, der die Pläne schreibt (Google Gemini), ist nur für Erwachsene.

## Diese Website

Diese Website, kitwayapp.github.io, wird von GitHub Pages gehostet. Sie setzt keine Cookies, verwendet keine Webanalyse und lädt
nichts von anderen Websites. GitHub erhält Ihre IP-Adresse, um die Seiten auszuliefern, und speichert sie aus Sicherheitsgründen
in seinen Protokollen; siehe das GitHub Privacy Statement unter
`https://docs.github.com/site-policy/privacy-policies/github-general-privacy-statement`. Die Website speichert Ihre
Wahl der Sprache und des hellen oder dunklen Designs im lokalen Speicher Ihres Browsers; diese Einstellungen bleiben in Ihrem
Browser.

## Änderungen

Wir aktualisieren diese Erklärung, wenn sich das Verhalten der App ändert, und geben das Datum oben an.
