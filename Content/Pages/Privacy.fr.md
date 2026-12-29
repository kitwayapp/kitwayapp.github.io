---
id: "privacy"
title: "Politique de confidentialité de Kitway"
slug: "privacy"
legalDocument: true
originalLanguage: "en"
---

Version du 29 décembre 2026.

---

Kitway est une app pour iPhone qui planifie une sortie. Cette politique explique quelles données
l’app traite et pourquoi.

**Responsable du traitement :** Oleksandr Solokha, oleksandr.solokha@gmail.com.

## En bref

- Kitway ne contient pas de publicité et ne vous suit pas dans les apps et sur les sites web d’autres entreprises.
- Vous ne créez pas de compte. L’app vous connecte de façon anonyme.
- Vos plans et vos souvenirs sont stockés sur votre iPhone. Vos souvenirs sont aussi synchronisés avec votre compte iCloud.
  Kitway n’a pas son propre serveur et n’a pas accès à ces souvenirs.
- Pour créer un plan, l’app envoie les détails de la journée au modèle Gemini de Google. Pour un plan du week-end dans votre
  ville de résidence, ils comprennent les noms de lieux que vous y avez déjà visités.
- Kitway n’enregistre pas votre position actuelle.
- Vous pouvez exporter et supprimer toutes vos données dans l’app.

## Données sur votre appareil

Kitway conserve vos données sur votre iPhone :

- **Plans et voyages :** la ville, le jour, les lieux de chaque plan, les lieux que vous avez visités et le moment de chaque visite,
  ainsi que l’humeur et la note que vous avez ajoutées à un lieu. Les plans ne sont pas synchronisés.
- **Souvenirs :** les journées terminées, avec les lieux visités, leurs coordonnées, les autocollants obtenus,
  ainsi que vos notes et vos humeurs. Un souvenir conserve aussi les informations sur chaque lieu qui figurent dans le plan et, lorsqu’une photo a été
  trouvée, une photo du lieu provenant de Wikimedia Commons avec sa licence et, lorsque Commons l’indique, son auteur. Les souvenirs sont synchronisés via
  votre base de données iCloud privée (voir ci-dessous).
- **Les photos des souvenirs** sont des références aux photos de votre photothèque. Kitway ne les copie pas et ne les envoie pas.
  Il conserve uniquement les identifiants que fournit iOS pour retrouver la photo.
- **Les notes vocales** sont transcrites sur votre iPhone. Kitway conserve uniquement le texte, jamais l’enregistrement audio.
- **Votre profil de voyageur :** ce que vous avez choisi lors de la prise en main (mode de voyage, budget, transport, centres d’intérêt,
  compagnie) et, si vous avez choisi « Chez moi, autrement », votre ville de résidence.
- **Dans le trousseau iOS :** la session de connexion anonyme de Firebase ; un indicateur de fin de prise en main ;
  et deux compteurs pour Kitway Free : les plans et les plans bonus du week-end que vous avez créés ce mois-ci (uniquement l’année, le mois
  et le total pour chacun).
- **Quelques réglages** dans les préférences de l’app, par exemple si vous partagez les données d’utilisation.

<!-- Code : `Packages/Storage/Sources/Storage/KitwaySchemaV1.swift`, `Packages/Storage/Sources/Storage/FreePlan/`,
`Packages/VoiceNotes/Sources/VoiceNotes/SpeechVoiceRecorder.swift`. -->

### iCloud

Les souvenirs sont synchronisés avec votre base de données iCloud privée via CloudKit d’Apple. Apple les stocke dans
votre compte Apple ; Kitway ne peut pas les lire. Si vous désactivez iCloud pour Kitway, les souvenirs restent sur cet iPhone.
<!-- Décision : `docs/decisions/0028-memory-storage-and-apple-data.md`. -->

## Données qui quittent votre appareil

### Compte anonyme

Au démarrage, l’app se connecte de façon anonyme à Firebase Authentication de Google et
reçoit un identifiant de compte aléatoire. Cet identifiant n’est lié ni à votre nom, ni à votre adresse e-mail, ni à votre
numéro de téléphone ; Kitway ne vous les demande pas. Kitway ne stocke aucune donnée associée à cet identifiant
sur un serveur.

<!-- Code : `App/Sources/Firebase/FirebaseAuthSession.swift`, `Packages/Core/Sources/Core/SessionStore.swift`. -->

### Création des plans

Pour créer un plan, l’app envoie une requête au modèle Gemini de Google via Firebase AI Logic. La requête
indique la ville et sa région, le jour et les heures du plan, le fuseau horaire, le mode de voyage, le
budget, le transport, vos centres d’intérêt, les personnes qui vous accompagnent, si la journée commence dans un aéroport et si elle se termine dans un aéroport,
la météo sur ce créneau et la langue du plan. Dans certains cas, elle contient davantage :

- **Vos propres mots (Premium) :** le texte que vous saisissez sous « Autre chose ? » quand vous planifiez une journée, 140 caractères au maximum.
- **Une journée de voyage :** les noms des lieux des journées précédentes.
- **Un plan du week-end chez vous** (un samedi ou un dimanche dans votre ville de résidence) : les noms de 30 lieux au maximum que vous avez déjà
  visités dans cette ville, en commençant par les lieux visités le plus récemment, pour que le plan ne les répète pas. L’app prend ces noms dans vos souvenirs.
  Cette liste ne contient ni coordonnées, ni heures de visite, ni notes, ni humeurs, ni photos. Elle sert uniquement à créer le plan
  et n’est pas envoyée aux statistiques d’utilisation.

Kitway n’ajoute à la requête ni vos coordonnées géographiques, ni les notes et les humeurs que vous ajoutez aux lieux, ni vos photos. Le texte que vous saisissez sous « Autre chose ? » est envoyé tel que vous l’avez saisi. La requête transmet l’identifiant de
compte anonyme et le jeton App Check (voir ci-dessous). Google traite la requête pour y répondre.
<!-- Code : `Packages/PlanEngine/Sources/PlanEngine/Generation/PlanPrompt.swift`,
`Packages/Core/Sources/Core/Plan/HomeWeekend.swift`. -->

### Localisation

Kitway demande l’accès à votre position uniquement lorsque vous utilisez l’app. Il utilise votre position pour
trouver la ville où vous êtes, afficher la météo et établir les horaires de la journée. La position est envoyée à
Apple (cartes et météo) pour cette requête. Une fois la journée commencée, il relève de nouveau votre position
pendant que l’app est ouverte pour savoir quand vous arrivez à une étape. La position n’est pas envoyée à Google : pour
créer le plan, Google reçoit uniquement la ville et sa région. Kitway n’enregistre pas votre position et ne
l’inclut pas dans les statistiques d’utilisation. Vous pouvez choisir une ville manuellement à la place.
<!-- Code : `Packages/Places/Sources/Places/CoreLocationProvider.swift`. -->

### Vérification de l’intégrité de l’app

L’app utilise Firebase App Check avec App Attest d’Apple pour confirmer que les requêtes proviennent
d’une copie authentique de Kitway sur un appareil authentique. Cela implique une attestation cryptographique
émise par Apple et vérifiée par Google ; elle ne contient pas d’informations personnelles.
<!-- Code : `App/Sources/Firebase/FirebaseBootstrap.swift`. -->

### Données techniques traitées par Google

Firebase est fourni par Google. Selon la documentation de Google, Firebase peut
traiter des données techniques comme l’adresse IP et des informations sur l’appareil pour fournir et sécuriser
le service, et il collecte des données de diagnostic qui ne vous sont pas associées. Google agit en tant que
sous-traitant de ces données pour notre compte. Consultez les informations de Firebase sur la confidentialité à l’adresse
`https://firebase.google.com/support/privacy`.

### Statistiques d’utilisation

Kitway mesure l’utilisation de l’app via Google Analytics for Firebase. Il enregistre par exemple les événements de fin de journée,
le nombre de lieux visités (de 0 à 3) et la réponse que vous avez donnée à la question
sur le billet. Les distances et les durées sont envoyées uniquement sous forme de fourchettes, comme « 3 à 6 km ».

Kitway n’ajoute jamais aux événements un lieu, une ville, un pays, des coordonnées, des liens, des notes, une humeur, des photos ni
votre identifiant de compte. Kitway n’utilise pas l’identifiant publicitaire et ne vous suit pas
dans d’autres apps. Google reçoit votre adresse IP à chaque envoi et peut
en déduire une région approximative.

Les statistiques d’utilisation sont activées par défaut. Vous pouvez les désactiver dans l’app : Kitway → Réglages → Confidentialité et autorisations →
« Partager les données d’utilisation ». Le même interrupteur désactive les rapports de plantage.
<!-- Code : la liste des événements — `Packages/Core/Sources/Core/Analytics/AnalyticsEvent.swift` ; l’envoi et le bouton —
`App/Sources/Firebase/FirebaseAnalyticsSink.swift` ; les signaux publicitaires, l’IDFV et les vues d’écran automatiques sont désactivés
dans `App/Info.plist`. -->

### Rapports de plantage

Lorsque Kitway plante, il envoie un rapport de plantage via Firebase Crashlytics, fourni par Google. Le
rapport indique l’endroit de l’app où le plantage s’est produit, le modèle de l’appareil, les versions d’iOS et de l’app, ainsi qu’un
identifiant aléatoire de cette installation. Kitway n’ajoute jamais de texte, de lieu, de coordonnées, de notes ni votre identifiant
de compte à un rapport.

L’envoi des rapports de plantage dépend du réglage « Partager les données d’utilisation ». Tant que ce réglage est désactivé, Kitway n’envoie aucun rapport de plantage et
supprime les rapports non envoyés ; ainsi, si vous réactivez ce réglage plus tard, Kitway n’envoie aucun rapport de plantage pour cette période.
<!-- Code : `App/Sources/Firebase/FirebaseAnalyticsSink.swift`. Décision : `docs/decisions/0059-crashlytics-follows-usage-switch.md`. -->

### Photos des lieux

Pour afficher la photo d’un lieu, Kitway interroge Wikipédia, Wikidata et Wikimedia Commons, gérés par la
Wikimedia Foundation. Une requête contient le titre de l’article sur le lieu, les coordonnées du lieu et la
langue du plan. Elle ne contient pas votre position, votre identifiant de compte, vos notes ni vos photos.
Wikimedia reçoit votre adresse IP à chaque requête. Consultez la politique de confidentialité de Wikimedia à l’adresse
`https://foundation.wikimedia.org/wiki/Policy:Privacy_policy`.
<!-- Code : `Packages/Places/Sources/Places/WikipediaPhotoSource.swift`. -->

### Cartes, météo et achats

- **Plans d’Apple et WeatherKit** répondent aux demandes de recherche de lieux, de calcul d’itinéraire et d’informations météo. Apple reçoit le lieu ou
  la position de la requête.
- **Les achats** (Premium et le Trip Pass) sont traités par Apple. Kitway ne reçoit pas vos informations
  de paiement. Vos achats sont liés à votre compte Apple.

## Exporter vos données

Kitway → Réglages → Confidentialité et autorisations → Tes données → « Exporter mes données » crée une archive ZIP : un fichier JSON
avec vos plans, vos voyages, vos souvenirs (avec leurs notes et leurs humeurs) et votre profil de voyageur, ainsi que les photos de lieux provenant de Wikimedia
que conservent vos souvenirs. Vous pouvez l’enregistrer ou la partager. L’archive contient les lieux et les dates de vos
journées : ne la partagez qu’avec des personnes de confiance. Elle ne contient ni vos propres photos ni leurs identifiants.
<!-- Code : `Packages/Storage/Sources/Storage/UserDataExport.swift`. -->

## Supprimer vos données

Kitway → Réglages → Confidentialité et autorisations → Tes données → « Supprimer toutes les données » supprime :

- votre compte anonyme dans Firebase Authentication ;
- vos plans, vos voyages, vos souvenirs et votre profil de voyageur sur cet iPhone ;
- vos souvenirs dans iCloud, lors de la prochaine synchronisation, et donc aussi sur vos autres appareils ;
- l’indicateur de fin de prise en main et les données propres à l’app sur vos journées (par exemple une question en attente au sujet du billet) ;
- l’identifiant de cette installation utilisé pour les statistiques d’utilisation, afin que les événements ultérieurs ne soient pas reliés aux précédents ;
- les rapports de plantage qui n’ont pas encore été envoyés.

Kitway redémarre ensuite comme après une nouvelle installation, avec un nouveau compte anonyme. La suppression nécessite une
connexion Internet. Si Kitway ne parvient pas à joindre le serveur, rien n’est supprimé et vous pouvez réessayer. Si une partie seulement
des données de l’iPhone a été supprimée, « Réessayer » termine la suppression.

Sont conservés :

- le nombre de plans Free et le nombre de plans bonus du week-end que vous avez créés ce mois-ci. Ces nombres ne sont associés à aucun identifiant
  et permettent d’appliquer les limites mensuelles de Free ;
- Premium et le Trip Pass, car ils sont liés à votre compte Apple ;
- votre choix pour « Partager les données d’utilisation » ;
- les événements d’utilisation déjà envoyés à Google Analytics. Ils ne contiennent pas votre identifiant de compte, et Google les conserve
  pendant la durée de conservation prévue par Google Analytics.

<!-- Code : `Packages/Core/Sources/Core/UserData/FreshStart.swift`. Décision : `docs/decisions/0035-delete-all-data-and-export.md`. -->

### Lorsque vous supprimez l’app

La suppression de l’app efface les plans, les souvenirs et les réglages stockés dans l’app sur cet iPhone. Elle ne supprime pas :

- vos souvenirs dans iCloud ;
- le compte anonyme dans Firebase Authentication ;
- les éléments du trousseau iOS, qu’iOS conserve après la suppression d’une app : la session de connexion Firebase,
  l’indicateur de fin de prise en main (pour que Kitway puisse vous accueillir à votre retour) et le nombre de plans Free et de plans bonus du week-end de ce mois-ci.

Lorsque vous réinstallez Kitway, l’app se déconnecte de l’ancien compte au premier lancement et en obtient un nouveau.
L’ancien compte ne contient que son identifiant aléatoire, car Kitway ne stocke aucune donnée associée à ce compte. Pour tout supprimer, utilisez « Supprimer toutes les données »
avant de supprimer l’app : cette action supprime le compte, vos données et l’indicateur de fin de prise en main. Les compteurs de Kitway Free
sont conservés. Pour faire supprimer un ancien compte, écrivez à oleksandr.solokha@gmail.com.

## Vos choix et vos droits

- **Position, photos et micro :** vous pouvez refuser ou révoquer les autorisations correspondantes dans les Réglages d’iOS à tout moment.
- **Statistiques d’utilisation et rapports de plantage :** vous pouvez les désactiver dans l’app (voir ci-dessus).
- **Export et suppression :** dans l’app (voir ci-dessus).
- Si vous vous trouvez dans l’UE, l’EEE, au Royaume-Uni ou en Ukraine, vous avez le droit d’accéder à vos données personnelles, de les rectifier,
  de les supprimer et de les exporter, de vous opposer à leur traitement et d’introduire une réclamation auprès de votre
  autorité de protection des données.

## Enfants

Kitway est destiné aux personnes de 18 ans et plus. Il ne s’adresse pas aux moins de 18 ans : le service d’IA qui rédige les plans (Google Gemini) est réservé aux adultes.

## Ce site web

Ce site web, kitwayapp.github.io, est hébergé par GitHub Pages. Il ne dépose aucun cookie, n’utilise aucun outil de statistiques et ne charge
rien depuis d’autres sites web. GitHub reçoit votre adresse IP pour fournir les pages et la conserve dans ses journaux à des fins de
sécurité ; consultez la déclaration de confidentialité de GitHub à l’adresse
`https://docs.github.com/site-policy/privacy-policies/github-general-privacy-statement`. Le site conserve votre
choix de langue et de thème clair ou sombre dans le stockage local de votre navigateur ; ce choix ne quitte jamais votre
navigateur.

## Modifications

Nous mettrons à jour cette politique lorsque le fonctionnement de l’app changera et indiquerons la date en haut de la page.
