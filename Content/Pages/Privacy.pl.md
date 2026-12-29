---
id: "privacy"
title: "Polityka prywatności Kitway"
slug: "privacy"
legalDocument: true
originalLanguage: "en"
---

Wersja z dnia 2026-12-29.

---

Kitway to aplikacja na iPhone’a, która planuje dzień poza domem. Ta polityka wyjaśnia, jakie dane
aplikacja przetwarza i w jakim celu.

**Kto odpowiada za dane:** Oleksandr Solokha, oleksandr.solokha@gmail.com.

## W skrócie

- Kitway nie wyświetla reklam i nie śledzi Cię w aplikacjach i witrynach innych firm.
- Nie zakładasz konta. Aplikacja loguje Cię anonimowo.
- Twoje plany i wspomnienia są przechowywane na Twoim iPhonie. Wspomnienia trafiają też do Twojego własnego iCloud.
  Kitway nie ma własnego serwera i ich nie widzi.
- Aby utworzyć plan, aplikacja wysyła szczegóły dnia do modelu Gemini firmy Google. W przypadku planu na weekend w Twoim mieście
  zamieszkania są wśród nich nazwy odwiedzonych już przez Ciebie miejsc.
- Kitway nie zapisuje Twojej bieżącej pozycji.
- W aplikacji możesz wyeksportować i usunąć wszystkie swoje dane.

## Dane na Twoim urządzeniu

Kitway przechowuje Twoje dane na Twoim iPhonie:

- **Plany i podróże:** miasto, dzień, miejsca każdego planu, informacje o Twoich wizytach (odwiedzone miejsca i czas wizyt),
  a także nastrój i notatka dodane przez Ciebie do miejsca. Plany nie są synchronizowane.
- **Wspomnienia:** zakończone dni z odwiedzonymi miejscami, ich współrzędnymi, zdobytymi naklejkami
  oraz Twoimi notatkami i nastrojami. Wspomnienie zachowuje też szczegóły każdego miejsca z planu oraz – jeśli
  udało się je znaleźć – zdjęcie miejsca z Wikimedia Commons wraz z informacją o licencji zdjęcia i, jeśli Commons wskazuje autora, z informacją o autorze. Wspomnienia są synchronizowane przez
  Twoją prywatną bazę danych iCloud (zob. niżej).
- **Zdjęcia we wspomnieniach** są odwołaniami do zdjęć w Twojej bibliotece. Kitway ich nie kopiuje ani nie przesyła.
  Przechowuje tylko identyfikatory, które iOS udostępnia, aby ponownie odnaleźć zdjęcie.
- **Notatki głosowe** są przepisywane na tekst na Twoim iPhonie. Kitway przechowuje tylko tekst, nigdy nagrania.
- **Twój profil podróżnika:** Twoje wybory z wprowadzenia (tryb podróży, budżet, transport, zainteresowania,
  towarzystwo), a jeśli Twój wybór to „W domu, coś nowego” – Twoje miasto zamieszkania.
- **W pęku kluczy iOS:** anonimowa sesja logowania Firebase; znacznik ukończenia wprowadzenia
  oraz dwa liczniki Kitway Free: plany i dodatkowe plany na weekend utworzone w tym miesiącu (dla każdego tylko rok, miesiąc
  i liczba).
- **Drobne ustawienia** w preferencjach aplikacji, na przykład to, czy udostępniasz dane o użyciu.

<!-- Kod: `Packages/Storage/Sources/Storage/KitwaySchemaV1.swift`, `Packages/Storage/Sources/Storage/FreePlan/`,
`Packages/VoiceNotes/Sources/VoiceNotes/SpeechVoiceRecorder.swift`. -->

### iCloud

Wspomnienia są synchronizowane z Twoją prywatną bazą danych iCloud za pomocą Apple CloudKit. Apple przechowuje je
w ramach Twojego konta Apple; Kitway nie może ich odczytać. Jeśli wyłączysz iCloud dla Kitway, wspomnienia pozostaną na tym iPhonie.
<!-- Decyzja: `docs/decisions/0028-memory-storage-and-apple-data.md`. -->

## Dane, które opuszczają Twoje urządzenie

### Anonimowe konto

Po uruchomieniu aplikacja loguje się anonimowo do Firebase Authentication firmy Google i
otrzymuje losowy identyfikator konta. Identyfikator nie jest powiązany z Twoim imieniem, adresem e-mail ani
numerem telefonu; Kitway o nie nie prosi. Kitway nie przechowuje na serwerze niczego powiązanego z tym
identyfikatorem.

<!-- Kod: `App/Sources/Firebase/FirebaseAuthSession.swift`, `Packages/Core/Sources/Core/SessionStore.swift`. -->

### Tworzenie planu

Aby utworzyć plan, aplikacja wysyła zapytanie do modelu Gemini firmy Google przez Firebase AI Logic. Zapytanie
zawiera miasto i jego region, dzień i godziny planu, strefę czasową, tryb podróży,
budżet, transport, Twoje zainteresowania, informację o tym, kto Ci towarzyszy i czy dzień zaczyna się i kończy na lotnisku,
pogodę w tych godzinach oraz język planu. W niektórych przypadkach zawiera więcej danych:

- **Twoje własne słowa (Premium):** tekst wpisany w polu „Coś jeszcze?” podczas planowania dnia, do 140 znaków.
- **Dzień podróży:** nazwy miejsc z poprzednich dni tej podróży.
- **Plan na weekend w domu** (sobota lub niedziela w Twoim mieście zamieszkania): nazwy maksymalnie 30 miejsc odwiedzonych już przez Ciebie
  w tym mieście, zaczynając od ostatnio odwiedzonych, aby plan ich nie powtarzał. Aplikacja bierze te nazwy z Twoich wspomnień.
  Lista nie zawiera współrzędnych, godzin wizyt, notatek, nastrojów ani zdjęć. Służy tylko do utworzenia planu
  i nie jest wysyłana do analityki.

Kitway nie dodaje do zapytania Twoich współrzędnych, notatek i nastrojów dodanych do miejsc ani Twoich zdjęć. Tekst wpisany w polu „Coś jeszcze?” trafia do zapytania w takiej postaci, w jakiej go wpiszesz. Zapytanie zawiera
identyfikator anonimowego konta i token App Check (zob. niżej). Google przetwarza zapytanie, aby na nie odpowiedzieć.
<!-- Kod: `Packages/PlanEngine/Sources/PlanEngine/Generation/PlanPrompt.swift`,
`Packages/Core/Sources/Core/Plan/HomeWeekend.swift`. -->

### Lokalizacja

Kitway prosi o dostęp do Twojej lokalizacji tylko wtedy, gdy korzystasz z aplikacji. Używa Twojej pozycji, aby
ustalić miasto, w którym jesteś, pokazać pogodę i ustalić godziny w planie dnia. Pozycja trafia do Apple (mapy i
pogoda) na potrzeby tego zapytania. Gdy rozpoczniesz dzień, Kitway ponownie odczytuje Twoją pozycję, gdy aplikacja
jest otwarta, aby wykryć, że jesteś już przy przystanku. Pozycja nie trafia do Google: przy tworzeniu planu przekazywane są
tylko miasto i jego region. Kitway nie zapisuje Twojej pozycji i nie dodaje jej do analityki. Zamiast tego możesz
wybrać miasto ręcznie.
<!-- Kod: `Packages/Places/Sources/Places/CoreLocationProvider.swift`. -->

### Sprawdzanie integralności aplikacji

Aplikacja korzysta z Firebase App Check z Apple App Attest, aby potwierdzić, że zapytania pochodzą
z autentycznej kopii Kitway na autentycznym urządzeniu. Wykorzystuje do tego kryptograficzne poświadczenie
wydane przez Apple i weryfikowane przez Google; nie zawiera ono danych osobowych.
<!-- Kod: `App/Sources/Firebase/FirebaseBootstrap.swift`. -->

### Dane techniczne przetwarzane przez Google

Firebase jest dostarczany przez Google. Według dokumentacji Google usługa Firebase może
przetwarzać dane techniczne, takie jak adres IP i informacje o urządzeniu, aby świadczyć usługę i zapewniać jej bezpieczeństwo.
Zbiera też dane diagnostyczne, które nie są powiązane z Tobą. Google działa jako
podmiot przetwarzający te dane w naszym imieniu. Zob. informacje o prywatności Firebase pod adresem
`https://firebase.google.com/support/privacy`.

### Analityka

Kitway zlicza zdarzenia związane z korzystaniem z aplikacji za pomocą Google Analytics for Firebase. Rejestruje na przykład
zakończenie dnia, liczbę odwiedzonych miejsc (od 0 do 3) oraz Twoją odpowiedź na pytanie
o bilet. Odległości i czasy są wysyłane tylko jako przedziały, np. „3–6 km”.

Kitway nigdy nie dodaje do zdarzeń miejsca, miasta, kraju, współrzędnych, linków, notatek, nastroju, zdjęć ani
identyfikatora Twojego konta. Kitway nie używa identyfikatora reklamowego i nie
śledzi Cię w innych aplikacjach. Google otrzymuje Twój adres IP przy każdym przesłaniu danych i może
ustalić na jego podstawie przybliżony region.

Analityka jest domyślnie włączona. Możesz ją wyłączyć w aplikacji: Kitway → Ustawienia → Prywatność i uprawnienia →
„Udostępniaj dane o użyciu”. Ten sam przełącznik wyłącza raporty o awariach.
<!-- Kod: lista zdarzeń — `Packages/Core/Sources/Core/Analytics/AnalyticsEvent.swift`; wysyłanie i przełącznik —
`App/Sources/Firebase/FirebaseAnalyticsSink.swift`; sygnały reklamowe, IDFV i automatyczne wyświetlenia ekranów są wyłączone
w `App/Info.plist`. -->

### Raporty o awariach

Gdy Kitway ulegnie awarii, wysyła raport o awarii przez Firebase Crashlytics, dostarczany przez Google.
Raport zawiera miejsce w aplikacji, w którym wystąpiła awaria, model urządzenia, wersje iOS i aplikacji oraz losowy
identyfikator tej instalacji. Kitway nigdy nie dodaje do raportu tekstu, miejsca, współrzędnych, notatek ani identyfikatora
Twojego konta.

Raporty o awariach zależą od przełącznika „Udostępniaj dane o użyciu”. Gdy jest wyłączony, Kitway nie wysyła raportów o awariach i
usuwa raporty, których nie wysłał, więc późniejsze włączenie przełącznika nigdy nie powoduje wysłania raportu o awarii z tego okresu.
<!-- Kod: `App/Sources/Firebase/FirebaseAnalyticsSink.swift`. Decyzja: `docs/decisions/0059-crashlytics-follows-usage-switch.md`. -->

### Zdjęcia miejsc

Aby pokazać zdjęcie miejsca, Kitway wysyła zapytania do Wikipedii, Wikidanych i Wikimedia Commons, które prowadzi
Wikimedia Foundation. Zapytanie zawiera tytuł artykułu o miejscu, współrzędne miejsca i
język planu. Nie zawiera Twojej pozycji, identyfikatora Twojego konta, Twoich notatek ani zdjęć.
Wikimedia otrzymuje Twój adres IP przy każdym zapytaniu. Zob. politykę prywatności Wikimedia pod adresem
`https://foundation.wikimedia.org/wiki/Policy:Privacy_policy`.
<!-- Kod: `Packages/Places/Sources/Places/WikipediaPhotoSource.swift`. -->

### Mapy, pogoda i zakupy

- **Mapy Apple i WeatherKit** odpowiadają na zapytania o miejsca, trasy i pogodę. Apple otrzymuje miejsce lub
  pozycję z zapytania.
- **Zakupy** (Premium i Trip Pass) przetwarza Apple. Kitway nie otrzymuje Twoich danych
  płatniczych. Twoje zakupy są przypisane do Twojego konta Apple.

## Eksport Twoich danych

Kitway → Ustawienia → Prywatność i uprawnienia → Twoje dane → „Eksportuj moje dane” tworzy jedno archiwum ZIP: plik JSON
z Twoimi planami, podróżami, wspomnieniami (wraz z zapisanymi w nich notatkami i nastrojami) i Twoim profilem podróżnika oraz zdjęcia miejsc
z Wikimedia zapisane w Twoich wspomnieniach. Możesz je zapisać lub udostępnić. Archiwum zawiera informacje o miejscach i datach
Twoich dni z Kitway, więc udostępniaj je tylko osobom, którym ufasz. Archiwum nie zawiera Twoich własnych zdjęć ani ich identyfikatorów.
<!-- Kod: `Packages/Storage/Sources/Storage/UserDataExport.swift`. -->

## Usuwanie Twoich danych

Kitway → Ustawienia → Prywatność i uprawnienia → Twoje dane → „Usuń wszystkie dane” usuwa:

- Twoje anonimowe konto w Firebase Authentication;
- Twoje plany, podróże, wspomnienia i profil podróżnika na tym iPhonie;
- Twoje wspomnienia w iCloud – przy następnej synchronizacji, a więc także na Twoich innych urządzeniach;
- znacznik ukończenia wprowadzenia i wewnętrzne zapisy aplikacji dotyczące Twoich dni (na przykład pytanie o bilet, które czeka na odpowiedź);
- identyfikator analityczny tej instalacji, aby późniejsze zdarzenia nie były łączone z wcześniejszymi;
- raporty o awariach, które nie zostały jeszcze wysłane.

Potem Kitway działa tak jak po świeżej instalacji, z nowym anonimowym kontem. Usunięcie wymaga
połączenia z internetem. Jeśli aplikacja nie może połączyć się z serwerem, nic nie zostaje usunięte i możesz spróbować ponownie. Jeśli usunięto tylko część
danych na iPhonie, „Spróbuj ponownie” kończy usuwanie.

Pozostają:

- liczba Twoich planów i liczba dodatkowych planów na weekend utworzonych w Kitway Free w tym miesiącu. Do tych liczb nie jest przypisany
  identyfikator. Pozwalają one pilnować miesięcznych limitów Kitway Free;
- Premium i Trip Pass, ponieważ są przypisane do Twojego konta Apple;
- Twoje ustawienie przełącznika „Udostępniaj dane o użyciu”;
- zdarzenia analityczne, które zostały już wysłane. Nie zawierają one identyfikatora Twojego konta, a Google przechowuje je
  przez okres ustalony w Google Analytics.

<!-- Kod: `Packages/Core/Sources/Core/UserData/FreshStart.swift`. Decyzja: `docs/decisions/0035-delete-all-data-and-export.md`. -->

### Gdy usuwasz aplikację

Usunięcie aplikacji usuwa plany, wspomnienia i ustawienia zapisane w aplikacji na tym iPhonie. Nie usuwa:

- Twoich wspomnień w iCloud;
- anonimowego konta w Firebase Authentication;
- elementów w pęku kluczy iOS, które iOS zachowuje po usunięciu aplikacji: sesji logowania Firebase,
  znacznika ukończenia wprowadzenia (aby Kitway mógł Cię ponownie powitać) oraz liczby planów i dodatkowych planów na weekend w Kitway Free z tego miesiąca.

Gdy ponownie zainstalujesz Kitway, aplikacja przy pierwszym uruchomieniu wyloguje się ze starego konta i otrzyma nowe.
Stare konto zawiera tylko losowy identyfikator, ponieważ Kitway nie przechowuje żadnych danych powiązanych z tym identyfikatorem. Aby usunąć wszystko, użyj „Usuń wszystkie dane”
przed usunięciem aplikacji: usuwa to konto, Twoje dane i znacznik ukończenia wprowadzenia. Liczniki Kitway Free
pozostają zapisane. Aby usunąć stare konto, napisz na adres oleksandr.solokha@gmail.com.

## Twoje wybory i prawa

- **Lokalizacja, zdjęcia i mikrofon:** w każdej chwili możesz odmówić dostępu lub go cofnąć w Ustawieniach iOS.
- **Analityka i raporty o awariach:** możesz je wyłączyć w aplikacji (zob. wyżej).
- **Eksport i usunięcie:** w aplikacji (zob. wyżej).
- Jeśli przebywasz w UE, EOG, Wielkiej Brytanii lub Ukrainie, masz prawo dostępu do swoich danych osobowych, ich sprostowania,
  usunięcia i eksportu, prawo do wniesienia sprzeciwu wobec ich przetwarzania oraz prawo do wniesienia skargi do
  właściwego dla Ciebie organu ochrony danych.

## Dzieci

Kitway jest przeznaczony dla osób, które ukończyły 18 lat. Nie jest skierowany do osób poniżej 18. roku życia: usługa AI, która pisze plany (Google Gemini), jest przeznaczona wyłącznie dla dorosłych.

## Ta witryna

Ta witryna, kitwayapp.github.io, jest hostowana w usłudze GitHub Pages. Nie zapisuje plików cookie, nie korzysta z narzędzi analitycznych i nie wczytuje
niczego z innych witryn. GitHub otrzymuje Twój adres IP, aby dostarczyć strony, i przechowuje go w swoich logach ze względów
bezpieczeństwa; zob. GitHub Privacy Statement pod adresem
`https://docs.github.com/site-policy/privacy-policies/github-general-privacy-statement`. Witryna zapisuje Twój
wybór języka oraz jasnego lub ciemnego motywu w pamięci lokalnej Twojej przeglądarki; ten wybór nigdy nie opuszcza Twojej
przeglądarki.

## Zmiany

Zaktualizujemy tę politykę, gdy zmieni się działanie aplikacji, i podamy datę na górze.
