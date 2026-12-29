---
id: "privacy"
title: "Política de privacidad de Kitway"
slug: "privacy"
legalDocument: true
originalLanguage: "en"
---

Versión del 29 de diciembre de 2026.

---

Kitway es una app para iPhone que planifica un día de paseo. Esta política explica qué datos trata
la app y para qué.

**Responsable:** Oleksandr Solokha, oleksandr.solokha@gmail.com.

## Resumen

- Kitway no tiene publicidad y no le rastrea en apps y sitios web de otras empresas.
- Usted no crea ninguna cuenta. La app inicia sesión por usted de forma anónima.
- Sus planes y recuerdos se guardan en su iPhone. Los recuerdos también se sincronizan con su cuenta de iCloud.
  Kitway no tiene servidor propio ni accede a esos datos.
- Para crear un plan, la app envía los detalles del día al modelo Gemini de Google. Cuando la app crea un plan de fin de semana en su ciudad
  de residencia, los datos que envía incluyen los nombres de lugares que ya ha visitado allí.
- Kitway no guarda su posición actual.
- Puede exportar todos sus datos y eliminar todos sus datos en la app.

## Datos en su dispositivo

Kitway guarda sus datos en su iPhone:

- **Planes y viajes:** la ciudad, el día, los lugares de cada plan, qué lugares visitó y cuándo,
  y el estado de ánimo y la nota que añadió a un lugar. Los planes no se sincronizan.
- **Recuerdos:** los días terminados, con los lugares visitados, sus coordenadas, las pegatinas que consiguió
  y sus notas y estados de ánimo. Un recuerdo también guarda los detalles de cada lugar del plan y, si se
  encontró, una foto del lugar procedente de Wikimedia Commons con su licencia y, si Commons lo indica, su autor. Los recuerdos se sincronizan a través de
  su base de datos privada de iCloud (véase más abajo).
- **Las fotos de los recuerdos** se guardan como referencias a fotos de su fototeca. Kitway no las copia ni las sube.
  Solo guarda los identificadores que iOS proporciona para volver a encontrar la foto.
- **Las notas de voz** se transcriben en su iPhone. Kitway guarda solo el texto, nunca el audio.
- **Su perfil de viaje:** lo que eligió en la configuración inicial (modo de viaje, presupuesto, transporte, intereses,
  acompañantes) y, si eligió «En casa, algo nuevo», su ciudad de residencia.
- **En el llavero de iOS:** la sesión anónima de Firebase; un indicador de que completó la configuración inicial;
  y dos recuentos de Kitway Free: los planes y los planes extra de fin de semana que hizo este mes (solo el año, el mes
  y un número en cada caso).
- **Ajustes menores** en las preferencias de la app, por ejemplo, si comparte datos de uso.

<!-- Code: `Packages/Storage/Sources/Storage/KitwaySchemaV1.swift`, `Packages/Storage/Sources/Storage/FreePlan/`,
`Packages/VoiceNotes/Sources/VoiceNotes/SpeechVoiceRecorder.swift`. -->

### iCloud

Los recuerdos se sincronizan con su base de datos privada de iCloud mediante CloudKit de Apple. Apple los guarda en
su cuenta de Apple; Kitway no puede leerlos. Si desactiva iCloud para Kitway, los recuerdos se quedan en este iPhone.
<!-- Decision: `docs/decisions/0028-memory-storage-and-apple-data.md`. -->

## Datos que salen de su dispositivo

### Cuenta anónima

Al abrirse, la app inicia sesión de forma anónima en Firebase Authentication de Google y
recibe un identificador de cuenta aleatorio. El identificador no está vinculado a su nombre, correo electrónico ni
número de teléfono; Kitway no se los pide. Kitway no guarda nada en un servidor con este
identificador.

<!-- Code: `App/Sources/Firebase/FirebaseAuthSession.swift`, `Packages/Core/Sources/Core/SessionStore.swift`. -->

### Generación de planes

Para crear un plan, la app envía una solicitud al modelo Gemini de Google a través de Firebase AI Logic. La solicitud
contiene la ciudad y su región, el día y las horas del plan, la zona horaria, el modo de viaje, el
presupuesto, el transporte, sus intereses, quién le acompaña, si el día empieza y termina en un aeropuerto,
las condiciones meteorológicas de esas horas y el idioma del plan. En algunos casos contiene más datos:

- **Sus propias palabras (Premium):** el texto que escribe en «¿Algo más?» al planear un día, hasta 140 caracteres.
- **Un día de un viaje:** los nombres de los lugares de los días anteriores.
- **Un plan de fin de semana en casa** (un sábado o un domingo en su ciudad de residencia): los nombres de hasta 30 lugares que ya ha visitado
  en esa ciudad, empezando por los que ha visitado más recientemente, para que el plan no los repita. La app toma los nombres de sus recuerdos.
  La lista no incluye coordenadas, horas de visita, notas, estados de ánimo ni fotos. Solo se usa para crear el plan
  y no se envía a la analítica.

Kitway no añade a la solicitud sus coordenadas, las notas y los estados de ánimo que guarda en los lugares ni sus fotos. El texto que escribe en «¿Algo más?» va en la solicitud tal como lo escribió. La solicitud lleva el
identificador de cuenta anónimo y el token de App Check (véase más abajo). Google trata la solicitud para responderla.
<!-- Code: `Packages/PlanEngine/Sources/PlanEngine/Generation/PlanPrompt.swift`,
`Packages/Core/Sources/Core/Plan/HomeWeekend.swift`. -->

### Ubicación

Kitway solicita su ubicación solo mientras usa la app. Usa su posición para saber en qué ciudad está, mostrar el
tiempo y ajustar los horarios del día. La app envía esa ubicación a Apple para esa consulta de mapas y del tiempo.
Si ya ha empezado el día, la app vuelve a consultar su posición mientras está abierta para detectar cuándo llega a
una parada. No se la envía a Google: la generación de planes recibe solo la ciudad y su región. Kitway no guarda su
posición y no la incluye en la analítica. En su lugar, puede elegir una ciudad a mano.
<!-- Code: `Packages/Places/Sources/Places/CoreLocationProvider.swift`. -->

### Comprobación de integridad de la app

La app usa Firebase App Check con App Attest de Apple para confirmar que las solicitudes proceden de
una copia auténtica de Kitway en un dispositivo auténtico. Esto implica una atestación criptográfica
emitida por Apple y verificada por Google. La atestación no contiene datos personales.
<!-- Code: `App/Sources/Firebase/FirebaseBootstrap.swift`. -->

### Datos técnicos que trata Google

Google proporciona Firebase. Según su documentación, Google puede
tratar datos técnicos como la dirección IP y la información del dispositivo para prestar y proteger
el servicio, y recopila datos de diagnóstico que no están vinculados a usted. Google actúa como
encargado del tratamiento de estos datos en nuestro nombre. Consulte la información de privacidad de Firebase en
`https://firebase.google.com/support/privacy`.

### Analítica

Kitway mide el uso de la app mediante Google Analytics para Firebase. Por ejemplo: se terminó un
día; cuántos lugares se visitaron (de 0 a 3); qué respuesta dio a la pregunta sobre la
entrada. Las distancias y los tiempos se envían solo como intervalos, como «3–6 km».

Kitway nunca añade a los eventos un lugar, una ciudad, un país, coordenadas, enlaces, notas, un estado de ánimo, fotos ni
su identificador de cuenta. Kitway no usa el identificador de publicidad y no le
rastrea en otras apps. Google recibe su dirección IP con cada envío y puede
deducir de ella una región aproximada.

La analítica está activada por defecto. Puede desactivarla en la app: Kitway → Ajustes → Privacidad y permisos →
«Compartir datos de uso». El mismo interruptor desactiva los informes de fallos.
<!-- Code: the event list — `Packages/Core/Sources/Core/Analytics/AnalyticsEvent.swift`; sending and the switch —
`App/Sources/Firebase/FirebaseAnalyticsSink.swift`; advertising signals, IDFV and automatic screen views are off
in `App/Info.plist`. -->

### Informes de fallos

Cuando Kitway falla, envía un informe de fallo a través de Firebase Crashlytics, que proporciona Google. El
informe indica en qué parte de la app se produjo el fallo e incluye el modelo del dispositivo, las versiones de iOS y de la app, y un
identificador aleatorio de esta instalación. Kitway nunca añade a un informe texto, un lugar, coordenadas, notas ni su
identificador de cuenta.

El interruptor «Compartir datos de uso» controla el envío de informes de fallos. Mientras está desactivado, Kitway no envía informes de fallos y
elimina los informes pendientes de envío. Si vuelve a activar el interruptor, Kitway no enviará informes de fallos de ese periodo.
<!-- Code: `App/Sources/Firebase/FirebaseAnalyticsSink.swift`. Decision: `docs/decisions/0059-crashlytics-follows-usage-switch.md`. -->

### Fotos de lugares

Para mostrar una foto de un lugar, Kitway consulta Wikipedia, Wikidata y Wikimedia Commons, que gestiona la
Fundación Wikimedia. Una solicitud contiene el título del artículo del lugar, las coordenadas del lugar y el
idioma del plan. No contiene su posición, su identificador de cuenta, sus notas ni sus fotos.
Wikimedia recibe su dirección IP con cada solicitud. Consulte la política de privacidad de Wikimedia en
`https://foundation.wikimedia.org/wiki/Policy:Privacy_policy`.
<!-- Code: `Packages/Places/Sources/Places/WikipediaPhotoSource.swift`. -->

### Mapas, tiempo y compras

- **Apple Maps y WeatherKit** responden a las solicitudes de lugares, rutas y tiempo. Apple recibe el lugar o
  la ubicación indicada en la solicitud.
- **Las compras** (Premium y el Trip Pass) las procesa Apple. Kitway no recibe sus datos de
  pago. Sus compras pertenecen a su cuenta de Apple.

## Exportar sus datos

Kitway → Ajustes → Privacidad y permisos → Tus datos → «Exportar mis datos» crea un archivo ZIP: un archivo JSON
con sus planes, viajes, recuerdos (con sus notas y estados de ánimo) y su perfil de viaje, y las fotos de lugares que sus recuerdos guardan y que proceden de
Wikimedia. Puede guardarlo o compartirlo. El archivo contiene los lugares y las fechas de sus
días, así que compártalo solo con personas de confianza. No contiene sus propias fotos ni sus identificadores.
<!-- Code: `Packages/Storage/Sources/Storage/UserDataExport.swift`. -->

## Eliminar sus datos

Kitway → Ajustes → Privacidad y permisos → Tus datos → «Eliminar todos los datos» elimina:

- su cuenta anónima en Firebase Authentication;
- sus planes, viajes, recuerdos y perfil de viaje en este iPhone;
- sus recuerdos en iCloud, en la siguiente sincronización, y por tanto también en sus otros dispositivos;
- el indicador de que completó la configuración inicial y los registros propios de la app sobre sus días (por ejemplo, una pregunta pendiente sobre una entrada);
- el identificador de analítica de esta instalación, para que los eventos posteriores no se unan a los anteriores;
- los informes de fallos que aún no se han enviado.

Después, Kitway empieza de nuevo como en una instalación nueva, con una cuenta anónima nueva. Para eliminar los datos, hace falta
una conexión a internet. Si la app no puede conectarse al servidor, no se elimina nada y puede volver a intentarlo. Si solo se eliminó una parte
de los datos del iPhone, «Reintentar» termina la eliminación.

Se conservan:

- el número de planes de Kitway Free y el número de planes extra de fin de semana que hizo este mes. Son recuentos sin identificador
  y mantienen los límites mensuales de Kitway Free;
- Premium y el Trip Pass, porque pertenecen a su cuenta de Apple;
- el ajuste que eligió para «Compartir datos de uso»;
- los eventos de analítica que ya se enviaron. No contienen su identificador de cuenta, y Google los conserva
  durante el periodo de retención de Google Analytics.

<!-- Code: `Packages/Core/Sources/Core/UserData/FreshStart.swift`. Decision: `docs/decisions/0035-delete-all-data-and-export.md`. -->

### Cuando elimina la app

Eliminar la app borra los planes, los recuerdos y los ajustes guardados en la app en este iPhone. No elimina:

- sus recuerdos en iCloud;
- la cuenta anónima en Firebase Authentication;
- los elementos del llavero de iOS, que iOS conserva después de eliminar una app: la sesión de Firebase, el
  indicador de que completó la configuración inicial (para que Kitway pueda darle de nuevo la bienvenida) y el número de planes de Kitway Free y de planes extra de fin de semana de este mes.

Cuando vuelve a instalar Kitway, la app cierra la sesión de la cuenta antigua la primera vez que se abre y obtiene una nueva cuenta.
La cuenta antigua solo contiene su identificador aleatorio, porque Kitway no guarda ningún dato asociado a esa cuenta. Para eliminarlo todo, use «Eliminar todos los datos»
antes de eliminar la app: elimina la cuenta, sus datos y el indicador de que completó la configuración inicial. Los recuentos de Kitway Free
se conservan. Para que se elimine una cuenta antigua, escriba a oleksandr.solokha@gmail.com.

## Sus opciones y derechos

- **Ubicación, fotos y micrófono:** puede denegar o revocar el acceso en Ajustes de iOS en cualquier momento.
- **Analítica e informes de fallos:** puede desactivarlos en la app (véase más arriba).
- **Exportación y eliminación:** en la app (véase más arriba).
- Si se encuentra en la UE, el EEE, el Reino Unido o Ucrania, tiene derecho a acceder a sus datos personales, rectificarlos,
  suprimirlos y exportarlos, a oponerse a su tratamiento y a presentar una reclamación ante su
  autoridad de protección de datos.

## Menores

Kitway es para personas de 18 años en adelante. No está dirigida a menores de 18 años: el servicio de IA que escribe los planes (Google Gemini) es solo para adultos.

## Este sitio web

Este sitio web, kitwayapp.github.io, está alojado en GitHub Pages. No usa cookies, no tiene analítica y no carga
nada de otros sitios web. GitHub recibe su dirección IP para servir las páginas y la conserva en sus registros por
motivos de seguridad; consulte la Declaración de privacidad de GitHub en
`https://docs.github.com/site-policy/privacy-policies/github-general-privacy-statement`. El sitio guarda su
elección de idioma y de tema claro u oscuro en el almacenamiento local de su navegador; esta elección nunca sale de su
navegador.

## Cambios

Actualizaremos esta política cuando cambie el funcionamiento de la app e indicaremos la fecha al principio.
