---
id: "privacy"
title: "Informativa sulla privacy di Kitway"
slug: "privacy"
legalDocument: true
originalLanguage: "en"
---

Versione del 29 dicembre 2026.

---

Kitway è un’app per iPhone che pianifica una giornata fuori casa. Questa informativa spiega quali dati
l’app tratta e perché.

**Titolare del trattamento:** Oleksandr Solokha, oleksandr.solokha@gmail.com.

## In breve

- Kitway non contiene pubblicità e non La traccia nelle app e nei siti web di altre aziende.
- Non deve creare un account. L’app effettua l’accesso per Lei in forma anonima.
- I Suoi piani e i Suoi ricordi sono salvati sul Suo iPhone. I ricordi vengono salvati anche nel Suo spazio iCloud personale.
  Kitway non ha un server proprio e non li vede.
- Per creare un piano, l’app invia i dettagli della giornata al modello Gemini di Google. Per un piano del weekend nella Sua città
  di residenza, questi comprendono i nomi di posti che Lei vi ha già visitato.
- Kitway non salva la Sua posizione attuale.
- Nell’app Lei può esportare tutti i Suoi dati ed eliminare tutti i Suoi dati.

## Dati sul Suo dispositivo

Kitway conserva i Suoi dati sul Suo iPhone:

- **Piani e viaggi:** la città, il giorno, i posti di ogni piano, quali posti Lei ha visitato e quando,
  e l’umore e la nota che ha aggiunto a un posto. I piani non vengono sincronizzati.
- **Ricordi:** le giornate concluse, con i posti visitati, le loro coordinate, gli adesivi ottenuti,
  e le Sue note e i Suoi umori. Un ricordo conserva anche i dettagli di ogni posto del piano e, se è stata
  trovata, una foto del posto da Wikimedia Commons con la relativa licenza e, se Commons lo indica, il suo autore. I ricordi vengono sincronizzati tramite
  il Suo database iCloud privato (si veda sotto).
- **Le foto nei ricordi** sono riferimenti alle foto della Sua libreria. Kitway non le copia né le carica.
  Conserva solo gli identificatori che iOS fornisce per ritrovare la foto.
- **Le note vocali** vengono trascritte sul Suo iPhone. Kitway conserva solo il testo, mai l’audio.
- **Il Suo profilo di viaggio:** ciò che ha scelto durante la configurazione iniziale (modalità di viaggio, budget, trasporto, interessi,
  compagnia) e, se ha scelto «A casa, qualcosa di nuovo», la Sua città di residenza.
- **Nel portachiavi di iOS:** la sessione di accesso anonimo di Firebase; un indicatore che segnala che Lei ha completato la configurazione iniziale;
  e due conteggi per Kitway Free: i piani e i piani bonus del weekend creati questo mese (per ciascuno solo l’anno, il mese
  e un numero).
- **Impostazioni minori** nelle preferenze dell’app, ad esempio se Lei condivide i dati di utilizzo.

<!-- Codice: `Packages/Storage/Sources/Storage/KitwaySchemaV1.swift`, `Packages/Storage/Sources/Storage/FreePlan/`,
`Packages/VoiceNotes/Sources/VoiceNotes/SpeechVoiceRecorder.swift`. -->

### iCloud

I ricordi vengono sincronizzati con il Suo database iCloud privato tramite CloudKit di Apple. Apple li conserva nel
Suo Apple Account; Kitway non può leggerli. Se Lei disattiva iCloud per Kitway, i ricordi restano su questo iPhone.
<!-- Decisione: `docs/decisions/0028-memory-storage-and-apple-data.md`. -->

## Dati che lasciano il Suo dispositivo

### Account anonimo

All’avvio, l’app accede in modo anonimo a Firebase Authentication di Google e
riceve un identificatore di account casuale. L’identificatore non è collegato al Suo nome, alla Sua email né al Suo
numero di telefono; Kitway non li chiede. Kitway non conserva su un server alcun dato associato a questo
identificatore.

<!-- Codice: `App/Sources/Firebase/FirebaseAuthSession.swift`, `Packages/Core/Sources/Core/SessionStore.swift`. -->

### Generazione dei piani

Per creare un piano, l’app invia una richiesta al modello Gemini di Google tramite Firebase AI Logic. La richiesta
contiene la città e la sua regione, il giorno e le ore del piano, il fuso orario, la modalità di viaggio, il
budget, il trasporto, i Suoi interessi, chi La accompagna, se la giornata inizia e finisce in un aeroporto,
il meteo di quelle ore e la lingua del piano. In alcuni casi contiene altri dati:

- **Le Sue parole (Premium):** il testo che Lei scrive in «Qualcos'altro?» quando pianifica una giornata, fino a 140 caratteri.
- **Un giorno di un viaggio:** i nomi dei posti dei giorni precedenti.
- **Un piano del weekend a casa** (un sabato o una domenica nella Sua città di residenza): i nomi di un massimo di 30 posti che Lei ha già
  visitato in quella città, a partire da quelli visitati più di recente, perché il piano non li ripeta. L’app prende i nomi dai Suoi ricordi.
  L’elenco non contiene coordinate, orari delle visite, note, umori né foto. Serve solo a creare il piano
  e non viene inviato al servizio di analisi.

Kitway non aggiunge alla richiesta le Sue coordinate, le note e gli umori che Lei associa ai posti né le Sue foto. Il testo che Lei scrive in «Qualcos'altro?» viene inviato così come Lei lo ha scritto. La richiesta include
l’identificatore dell’account anonimo e il token di App Check (si veda sotto). Google tratta la richiesta per rispondere.
<!-- Codice: `Packages/PlanEngine/Sources/PlanEngine/Generation/PlanPrompt.swift`,
`Packages/Core/Sources/Core/Plan/HomeWeekend.swift`. -->

### Posizione

Kitway chiede l’accesso alla Sua posizione solo mentre Lei usa l’app. Usa la Sua posizione per individuare la città
in cui Lei si trova, per mostrare il meteo e per calcolare i tempi della giornata. La posizione va ad Apple (mappe
e meteo) per quella richiesta. Dopo che Lei ha iniziato una giornata, Kitway rileva di nuovo la Sua posizione
mentre l’app è aperta per capire quando Lei arriva a una tappa. La posizione non va a Google: la generazione dei piani riceve
solo la città e la sua regione. Kitway non salva la Sua posizione e non la inserisce nelle analisi. In alternativa,
Lei può scegliere una città manualmente.
<!-- Codice: `Packages/Places/Sources/Places/CoreLocationProvider.swift`. -->

### Verifica dell’integrità dell’app

L’app usa Firebase App Check con App Attest di Apple per confermare che le richieste provengono da
una copia autentica di Kitway su un dispositivo autentico. Ciò comporta un’attestazione crittografica
emessa da Apple e verificata da Google; non contiene informazioni personali.
<!-- Codice: `App/Sources/Firebase/FirebaseBootstrap.swift`. -->

### Dati tecnici trattati da Google

Google fornisce Firebase. Secondo la propria documentazione, Google può
trattare dati tecnici come l’indirizzo IP e le informazioni sul dispositivo per fornire e proteggere
il servizio, e raccoglie dati diagnostici non collegati a Lei. Google agisce come
responsabile del trattamento di questi dati per nostro conto. Consulti le informazioni sulla privacy di Firebase all’indirizzo
`https://firebase.google.com/support/privacy`.

### Analisi

Kitway misura l’uso dell’app tramite Google Analytics for Firebase. Ad esempio, registra la conclusione di una giornata,
il numero di posti visitati (da 0 a 3) e la risposta che Lei ha dato alla domanda
sul biglietto. Distanze e tempi vengono inviati solo come intervalli, ad esempio «3–6 km».

Kitway non aggiunge mai agli eventi un posto, una città, un paese, coordinate, link, note, un umore, foto o
il Suo identificatore di account. Kitway non usa l’identificatore pubblicitario e non
La traccia in altre app. Google riceve il Suo indirizzo IP a ogni invio e può
ricavarne una regione approssimativa.

Le analisi sono attive per impostazione predefinita. Lei può disattivarle nell’app: Kitway → Impostazioni → Privacy e autorizzazioni →
«Condividi dati di utilizzo». Lo stesso interruttore disattiva i rapporti sui crash.
<!-- Codice: l’elenco degli eventi — `Packages/Core/Sources/Core/Analytics/AnalyticsEvent.swift`; l’invio e l’interruttore —
`App/Sources/Firebase/FirebaseAnalyticsSink.swift`; segnali pubblicitari, IDFV e visualizzazioni automatiche delle schermate sono disattivati
in `App/Info.plist`. -->

### Rapporti sui crash

Quando Kitway si arresta in modo anomalo, invia un rapporto sul crash tramite Firebase Crashlytics, fornito da Google. Il
rapporto contiene il punto dell’app in cui si è verificato il crash, il modello del dispositivo, le versioni di iOS e dell’app e un
identificatore casuale di questa installazione. Kitway non aggiunge mai a un rapporto testo, un posto, coordinate, note o il Suo identificatore
di account.

I rapporti sui crash seguono l’interruttore «Condividi dati di utilizzo». Finché è disattivato, Kitway non invia rapporti sui crash ed
elimina i rapporti che non ha inviato, quindi, se Lei riattiva l’interruttore in seguito, Kitway non invia alcun rapporto relativo ai crash di quel periodo.
<!-- Codice: `App/Sources/Firebase/FirebaseAnalyticsSink.swift`. Decisione: `docs/decisions/0059-crashlytics-follows-usage-switch.md`. -->

### Foto dei posti

Per mostrare la foto di un posto, Kitway interroga Wikipedia, Wikidata e Wikimedia Commons, gestiti dalla
Wikimedia Foundation. Una richiesta contiene il titolo della voce dedicata al posto, le coordinate del posto e la
lingua del piano. Non contiene la Sua posizione, il Suo identificatore di account, le Sue note né le Sue foto.
Wikimedia riceve il Suo indirizzo IP a ogni richiesta. Consulti l’informativa sulla privacy di Wikimedia all’indirizzo
`https://foundation.wikimedia.org/wiki/Policy:Privacy_policy`.
<!-- Codice: `Packages/Places/Sources/Places/WikipediaPhotoSource.swift`. -->

### Mappe, meteo e acquisti

- **Apple Maps e WeatherKit** rispondono alle richieste di posti, percorsi e meteo. Apple riceve il posto o
  la posizione indicati nella richiesta.
- **Gli acquisti** (Premium e il Trip Pass) sono elaborati da Apple. Kitway non riceve i Suoi dati
  di pagamento. I Suoi acquisti sono associati al Suo Apple Account.

## Esportare i Suoi dati

In Kitway → Impostazioni → Privacy e autorizzazioni → I tuoi dati, selezioni «Esporta i miei dati». Kitway crea un unico archivio ZIP che contiene un file JSON
con i Suoi piani, viaggi, ricordi (con le relative note e i relativi stati d’animo) e il Suo profilo di viaggio, e le foto dei posti di Wikimedia
conservate nei Suoi ricordi. Lei può salvarlo o condividerlo. L’archivio contiene i posti e le date delle Sue
giornate, quindi lo condivida solo con persone di cui si fida. Non contiene le Sue foto personali né i loro identificatori.
<!-- Codice: `Packages/Storage/Sources/Storage/UserDataExport.swift`. -->

## Eliminare i Suoi dati

In Kitway → Impostazioni → Privacy e autorizzazioni → I tuoi dati, selezioni «Elimina tutti i dati». Kitway elimina:

- il Suo account anonimo in Firebase Authentication;
- i Suoi piani, viaggi, ricordi e il Suo profilo di viaggio su questo iPhone;
- i Suoi ricordi in iCloud, alla sincronizzazione successiva, e quindi anche sugli altri Suoi dispositivi;
- l’indicatore della configurazione iniziale e i dati che l’app conserva sulle Sue giornate (ad esempio una domanda sul biglietto in sospeso);
- l’identificatore di analisi di questa installazione, in modo che gli eventi successivi non vengano collegati a quelli precedenti;
- i rapporti sui crash non ancora inviati.

Dopodiché Kitway riparte come dopo una nuova installazione, con un nuovo account anonimo. L’eliminazione richiede una
connessione a internet. Se l’app non riesce a raggiungere il server, non viene eliminato nulla e Lei può riprovare. Se è stata eliminata
solo una parte dei dati sull’iPhone, «Riprova» completa l’eliminazione.

Restano:

- il numero di piani Free e il numero di piani bonus del weekend creati questo mese. Sono conteggi senza identificatore e servono
  a mantenere i limiti mensili di Free;
- Premium e il Trip Pass, perché sono associati al Suo Apple Account;
- la Sua scelta su «Condividi dati di utilizzo»;
- gli eventi di analisi già inviati. Non contengono il Suo identificatore di account, e Google li conserva
  per il periodo di conservazione di Google Analytics.

<!-- Codice: `Packages/Core/Sources/Core/UserData/FreshStart.swift`. Decisione: `docs/decisions/0035-delete-all-data-and-export.md`. -->

### Quando rimuove l’app

La rimozione dell’app elimina i piani, i ricordi e le impostazioni salvati nell’app su questo iPhone. Non elimina:

- i Suoi ricordi in iCloud;
- l’account anonimo in Firebase Authentication;
- gli elementi nel portachiavi di iOS, che iOS conserva dopo la rimozione di un’app: la sessione di accesso di Firebase,
  l’indicatore della configurazione iniziale (così Kitway può darLe di nuovo il benvenuto) e il numero di piani Free e di piani bonus del weekend di questo mese.

Quando Lei installa di nuovo Kitway, al primo avvio l’app esce dal vecchio account e ne ottiene uno nuovo.
Il vecchio account contiene solo il suo identificatore casuale, perché Kitway non vi associa nulla. Per eliminare tutto, usi «Elimina tutti i dati»
prima di rimuovere l’app: elimina l’account, i Suoi dati e l’indicatore della configurazione iniziale. I conteggi di Kitway Free
restano. Per far eliminare un vecchio account, scriva a oleksandr.solokha@gmail.com.

## Le Sue scelte e i Suoi diritti

- **Posizione, foto e microfono:** Lei può negare o revocare l’accesso nelle Impostazioni di iOS in qualsiasi momento.
- **Analisi e rapporti sui crash:** Lei può disattivarli nell’app (si veda sopra).
- **Esportazione ed eliminazione:** nell’app (si veda sopra).
- Se si trova nell’UE, nel SEE, nel Regno Unito o in Ucraina, Lei ha il diritto di accedere ai Suoi dati personali, di rettificarli,
  cancellarli ed esportarli, di opporsi al loro trattamento e di proporre reclamo alla Sua
  autorità per la protezione dei dati.

## Minori

Kitway è destinata a persone dai 18 anni in su. Non è rivolta a persone di età inferiore ai 18 anni: il servizio di IA che scrive i piani (Google Gemini) è riservato agli adulti.

## Questo sito web

Questo sito web, kitwayapp.github.io, è ospitato da GitHub Pages. Non imposta cookie, non usa strumenti di analisi e non carica
nulla da altri siti web. GitHub riceve il Suo indirizzo IP per fornire le pagine e lo conserva nei propri log per
motivi di sicurezza; consulti l’informativa sulla privacy di GitHub all’indirizzo
`https://docs.github.com/site-policy/privacy-policies/github-general-privacy-statement`. Il sito conserva la Sua
scelta della lingua e del tema chiaro o scuro nella memoria locale del Suo browser; questa scelta non lascia mai il Suo
browser.

## Modifiche

Aggiorneremo questa informativa quando cambierà il funzionamento dell’app e indicheremo la data all’inizio del documento.
