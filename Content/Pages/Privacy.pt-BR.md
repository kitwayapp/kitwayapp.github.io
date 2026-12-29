---
id: "privacy"
title: "Política de Privacidade do Kitway"
slug: "privacy"
legalDocument: true
originalLanguage: "en"
---

Versão de 29 de dezembro de 2026.

---

O Kitway é um app para iPhone que planeja um passeio. Esta política explica quais dados o app
trata e por quê.

**Responsável:** Oleksandr Solokha, oleksandr.solokha@gmail.com.

## Em resumo

- O Kitway não tem publicidade e não rastreia você em apps e sites de outras empresas.
- Você não cria uma conta. O app faz o seu login de forma anônima.
- Seus planos e lembranças ficam armazenados no seu iPhone. As lembranças também vão para o seu próprio iCloud.
  O Kitway não tem servidor próprio e não tem acesso às lembranças.
- Para criar um plano, o app envia os detalhes do dia ao modelo Gemini do Google. Em um plano de fim de semana na cidade onde
  você mora, eles incluem os nomes de lugares que você já visitou lá.
- O Kitway não armazena sua posição atual.
- Você pode exportar e apagar todos os seus dados no app.

## Dados no seu dispositivo

O Kitway guarda seus dados no seu iPhone:

- **Planos e viagens:** a cidade, o dia, os lugares de cada plano, quais lugares você visitou e quando,
  e o humor e a nota que você adicionou a um lugar. Os planos não são sincronizados.
- **Lembranças:** os dias concluídos, com os lugares visitados, suas coordenadas, os adesivos que você ganhou
  e suas notas e os registros de como você se sentiu. Uma lembrança também guarda os detalhes de cada lugar do plano e, quando foi
  encontrada, uma foto do lugar obtida no Wikimedia Commons com a respectiva licença e, quando o Commons informa, o autor. As lembranças são sincronizadas pelo
  seu banco de dados privado do iCloud (veja abaixo).
- **As fotos nas lembranças** são referências a fotos da sua fototeca. O Kitway não copia essas fotos nem as envia para servidores.
  Ele guarda apenas os identificadores que o iOS fornece para encontrar a foto de novo.
- **As notas de voz** são transcritas no seu iPhone. O Kitway guarda apenas o texto, nunca o áudio.
- **Seu perfil de viagem:** o que você escolheu na configuração inicial do app (modo de viagem, orçamento, transporte, interesses,
  companhia) e, se você escolheu “Em casa, algo novo”, a cidade onde você mora.
- **Nas Chaves do iOS (Keychain):** a sessão de login anônimo do Firebase; um registro de que você concluiu a configuração inicial;
  e duas contagens do Kitway Free: os planos e os planos extras de fim de semana que você criou neste mês (apenas o ano, o mês
  e o total de cada uma).
- **Ajustes simples** nas preferências do app, como sua escolha de compartilhar ou não dados de uso.

<!-- Código: `Packages/Storage/Sources/Storage/KitwaySchemaV1.swift`, `Packages/Storage/Sources/Storage/FreePlan/`,
`Packages/VoiceNotes/Sources/VoiceNotes/SpeechVoiceRecorder.swift`. -->

### iCloud

As lembranças são sincronizadas com o seu banco de dados privado do iCloud pelo CloudKit da Apple. A Apple as armazena na
sua Conta Apple; o Kitway não consegue lê-las. Se você desativar o iCloud para o Kitway, as lembranças ficam neste iPhone.
<!-- Decisão: `docs/decisions/0028-memory-storage-and-apple-data.md`. -->

## Dados que saem do seu dispositivo

### Conta anônima

Quando o app é aberto, ele faz login de forma anônima no Firebase Authentication do Google e
recebe um identificador de conta aleatório. O identificador não está vinculado ao seu nome, ao seu e-mail nem ao seu
número de telefone; o Kitway não pede esses dados. O Kitway não armazena nada em um servidor com esse
identificador.

<!-- Código: `App/Sources/Firebase/FirebaseAuthSession.swift`, `Packages/Core/Sources/Core/SessionStore.swift`. -->

### Geração de planos

Para criar um plano, o app envia uma solicitação ao modelo Gemini do Google pelo Firebase AI Logic. A solicitação
contém a cidade e sua região, o dia e as horas do plano, o fuso horário, o modo de viagem, o
orçamento, o transporte, seus interesses, quem vai com você, se o dia começa e termina em um aeroporto,
a previsão do tempo para esses horários e o idioma do plano. Em alguns casos, ela contém mais dados:

- **Suas próprias palavras (Premium):** o texto que você digita em “Algo mais?” ao planejar um dia, com até 140 caracteres.
- **Um dia de viagem:** os nomes dos lugares dos dias anteriores.
- **Um plano de fim de semana em casa** (um sábado ou domingo na cidade onde você mora): os nomes de até 30 lugares que você já visitou
  nessa cidade, começando pelos visitados mais recentemente, para que o plano não os repita. O app usa os nomes das suas lembranças.
  A lista não contém coordenadas, horários das visitas, notas, registros de como você se sentiu nem fotos. Ela serve apenas para criar o plano
  e não é enviada para a análise de uso.

O Kitway não inclui na solicitação suas coordenadas, as notas que você adiciona aos lugares, os registros de como você se sentiu neles nem suas fotos. O texto que você digita em “Algo mais?” vai na solicitação do jeito que você digitou. A solicitação inclui o
identificador da conta anônima e o token do App Check (veja abaixo). O Google processa a solicitação para respondê-la.
<!-- Código: `Packages/PlanEngine/Sources/PlanEngine/Generation/PlanPrompt.swift`,
`Packages/Core/Sources/Core/Plan/HomeWeekend.swift`. -->

### Localização

O Kitway pede sua localização apenas enquanto você usa o app. Ele usa sua posição para descobrir em que cidade você
está, mostrar a previsão do tempo e calcular os horários do dia. Para essa solicitação, o app envia sua posição à
Apple (mapas e previsão do tempo). Depois que você inicia o dia, o Kitway consulta sua posição novamente enquanto o
app está aberto para detectar quando você chega a uma parada. A posição não vai para o Google: a geração de planos recebe
apenas a cidade e sua região. O Kitway não armazena sua posição e não a inclui nos dados de análise de uso. Em vez
disso, você pode escolher uma cidade manualmente.
<!-- Código: `Packages/Places/Sources/Places/CoreLocationProvider.swift`. -->

### Verificação de integridade do app

O app usa o Firebase App Check com o App Attest da Apple para confirmar que as solicitações vêm de
uma cópia original do Kitway em um dispositivo original. Isso envolve uma atestação criptográfica
emitida pela Apple e verificada pelo Google; ela não contém informações pessoais.
<!-- Código: `App/Sources/Firebase/FirebaseBootstrap.swift`. -->

### Dados técnicos tratados pelo Google

O Firebase é fornecido pelo Google. De acordo com a documentação do Google, ele pode
processar dados técnicos, como o endereço IP e informações do dispositivo, para fornecer e proteger
o serviço e coleta dados de diagnóstico que não estão vinculados a você. O Google atua como
operador desses dados em nosso nome. Veja as informações de privacidade do Firebase em
`https://firebase.google.com/support/privacy`.

### Análise de uso

O Kitway usa o Google Analytics for Firebase para medir como você usa o app. Por exemplo: um dia
foi concluído; quantos lugares foram visitados (de 0 a 3); qual resposta você deu à pergunta
sobre o ingresso. Distâncias e tempos são enviados apenas como faixas, como “3–6 km”.

O Kitway nunca inclui nos eventos um lugar, uma cidade, um país, coordenadas, links, notas, registros de como você se sentiu, fotos ou
seu identificador de conta. O Kitway não usa o identificador de publicidade e não
rastreia você em outros apps. O Google recebe seu endereço IP a cada envio e pode
deduzir dele uma região aproximada.

A análise de uso vem ativada por padrão. Você pode desativá-la no app: Kitway → Ajustes → Privacidade e permissões →
“Compartilhar dados de uso”. A mesma opção desativa o envio de relatórios de falhas.
<!-- Código: a lista de eventos — `Packages/Core/Sources/Core/Analytics/AnalyticsEvent.swift`; o envio e a opção —
`App/Sources/Firebase/FirebaseAnalyticsSink.swift`; os sinais de publicidade, o IDFV e as visualizações de tela automáticas estão desativados
em `App/Info.plist`. -->

### Relatórios de falhas

Quando o Kitway falha, ele envia um relatório de falha pelo Firebase Crashlytics, que é fornecido pelo Google. O
relatório contém o ponto do app em que a falha aconteceu, o modelo do dispositivo, as versões do iOS e do app e um
identificador aleatório desta instalação. O Kitway nunca inclui em um relatório texto, um lugar, coordenadas, notas ou seu
identificador de conta.

O envio de relatórios de falhas depende da opção “Compartilhar dados de uso”. Enquanto a opção está desativada, o Kitway não envia relatórios de falhas e
apaga os relatórios que não enviou. Se você reativar a opção, o Kitway não enviará relatórios de falhas desse período.
<!-- Código: `App/Sources/Firebase/FirebaseAnalyticsSink.swift`. Decisão: `docs/decisions/0059-crashlytics-follows-usage-switch.md`. -->

### Fotos dos lugares

Para mostrar uma foto de um lugar, o Kitway consulta a Wikipédia, o Wikidata e o Wikimedia Commons, mantidos pela
Wikimedia Foundation. Uma solicitação contém o título do artigo do lugar, as coordenadas do lugar e o
idioma do plano. Ela não contém sua posição, seu identificador de conta, suas notas nem suas fotos.
A Wikimedia recebe seu endereço IP a cada solicitação. Veja a política de privacidade da Wikimedia em
`https://foundation.wikimedia.org/wiki/Policy:Privacy_policy`.
<!-- Código: `Packages/Places/Sources/Places/WikipediaPhotoSource.swift`. -->

### Mapas, previsão do tempo e compras

- **Os Mapas da Apple e o WeatherKit** respondem a consultas sobre lugares, rotas e previsão do tempo. A Apple recebe o lugar ou
  a posição informada na solicitação.
- **As compras** (Premium e Trip Pass) são processadas pela Apple. O Kitway não recebe seus dados de
  pagamento. Suas compras pertencem à sua Conta Apple.

## Exportar seus dados

Kitway → Ajustes → Privacidade e permissões → Seus dados → “Exportar meus dados” cria um único arquivo ZIP. Ele contém um arquivo JSON
com seus planos, viagens, lembranças (com suas notas e os registros de como você se sentiu) e seu perfil de viagem, e as fotos de lugares da Wikimedia
que suas lembranças guardam. Você pode salvá-lo ou compartilhá-lo. O arquivo contém os lugares e as datas dos seus
dias, então compartilhe-o apenas com pessoas em quem você confia. Ele não contém suas próprias fotos nem os identificadores delas.
<!-- Código: `Packages/Storage/Sources/Storage/UserDataExport.swift`. -->

## Apagar seus dados

Kitway → Ajustes → Privacidade e permissões → Seus dados → “Apagar todos os dados” apaga:

- sua conta anônima no Firebase Authentication;
- seus planos, viagens, lembranças e perfil de viagem neste iPhone;
- suas lembranças no iCloud, na próxima sincronização, e, portanto, também nos seus outros dispositivos;
- o registro de conclusão da configuração inicial e os registros do próprio app sobre os seus dias (por exemplo, uma pergunta pendente sobre o ingresso);
- o identificador de análise de uso desta instalação, para que eventos posteriores não sejam associados aos anteriores;
- os relatórios de falhas que ainda não foram enviados.

Depois disso, o Kitway começa de novo como em uma nova instalação, com uma nova conta anônima. A exclusão precisa de
conexão com a internet. Se o app não conseguir acessar o servidor, nada é apagado e você pode tentar de novo. Se apenas uma parte
dos dados no iPhone for apagada, “Tentar de novo” conclui a exclusão.

Estes dados permanecem:

- o número de planos do Kitway Free e o número de planos extras de fim de semana que você criou neste mês. São contagens sem identificador,
  e elas preservam os limites mensais do Kitway Free;
- o Premium e o Trip Pass, porque pertencem à sua Conta Apple;
- sua escolha em “Compartilhar dados de uso”;
- os eventos de análise de uso que já foram enviados. Eles não contêm seu identificador de conta, e o Google os guarda
  pelo período de retenção do Google Analytics.

<!-- Código: `Packages/Core/Sources/Core/UserData/FreshStart.swift`. Decisão: `docs/decisions/0035-delete-all-data-and-export.md`. -->

### Quando você remove o app

Remover o app apaga os planos, as lembranças e os ajustes armazenados no app neste iPhone. Isso não apaga:

- suas lembranças no iCloud;
- a conta anônima no Firebase Authentication;
- os itens nas Chaves do iOS (Keychain), que o iOS mantém depois que um app é removido: a sessão de login do Firebase, o
  registro de conclusão da configuração inicial (para que o Kitway possa dar as boas-vindas quando você voltar) e o número de planos do Kitway Free e de planos extras de fim de semana deste mês.

Quando você instala o Kitway de novo, o app sai da conta antiga na primeira abertura e recebe uma nova.
A conta antiga guarda apenas o identificador aleatório dessa conta, porque o Kitway não armazena nenhum dado associado a ela. Para apagar tudo, use “Apagar todos os dados”
antes de remover o app: isso apaga a conta, seus dados e o registro de conclusão da configuração inicial. As contagens do Kitway Free
continuam. Para pedir a exclusão de uma conta antiga, escreva para oleksandr.solokha@gmail.com.

## Suas escolhas e direitos

- **Localização, fotos e microfone:** você pode recusar ou revogar o acesso nos Ajustes do iOS a qualquer momento.
- **Análise de uso e relatórios de falhas:** você pode desativá-los no app (veja acima).
- **Exportação e exclusão:** no app (veja acima).
- Se você está na UE, no EEE, no Reino Unido ou na Ucrânia, tem o direito de acessar, corrigir,
  apagar e exportar seus dados pessoais, de se opor ao tratamento deles e de apresentar reclamação à sua
  autoridade de proteção de dados.

## Crianças

O Kitway é destinado a pessoas com 18 anos ou mais. Ele não é direcionado a menores de 18 anos: o serviço de IA que escreve os planos (Google Gemini) é apenas para adultos.

## Este site

Este site, kitwayapp.github.io, é hospedado pelo GitHub Pages. Ele não grava cookies, não usa ferramentas de análise de uso e não carrega
nada de outros sites. O GitHub recebe seu endereço IP para entregar as páginas e o guarda em seus registros por
segurança; veja a Declaração de Privacidade do GitHub em
`https://docs.github.com/site-policy/privacy-policies/github-general-privacy-statement`. O site guarda sua
escolha de idioma e de tema claro ou escuro no armazenamento local do seu navegador; essa escolha nunca sai do seu
navegador.

## Alterações

Atualizaremos esta política quando o comportamento do app mudar e indicaremos a data no topo.
