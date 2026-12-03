# Cas métier de référence — ILW-01

**Source :** cas fictif n°1 du GT Bio on FHIR, document `Sous-traitance_biologie_cas-ED-v1.docx`, transmis le 13 novembre 2026. Le présent texte est une adaptation minimisée, pas la reproduction de la pièce jointe. Les identités et coordonnées d'illustration ont été remplacées ou supprimées.

## Intention et préconditions

Un adulte se présente le 15 octobre 2026 sur un site du laboratoire A pour un dépistage d'IST sans ordonnance. Un questionnaire est rempli et son scan est conservé dans le SGL. A dispose d'un plateau associé pour plusieurs examens, mais confie la sérologie de la syphilis au laboratoire B.

Préconditions proposées pour l'échange : organisations partenaires identifiées, destinataire de la demande connu, règles de rapprochement convenues, catalogue utilisable, droits d'accès établis. La source ne précise pas le protocole informatique ni les mécanismes d'authentification.

## Chronologie issue de la source

| Étape | Date/heure du cas | Événement et informations |
| --- | --- | --- |
| M01 | 15/10/2026, 09:45 | A enregistre VIH, VHB, syphilis, recherche Chlamydia/Gonocoque urinaire et pharyngée. |
| M02 | 15/10/2026, 10:00 | Prélèvements, étiquetage et préparation des contenants. |
| M03 | Non précisée | Acheminement vers le plateau associé ; séparation des sachets destinés au plateau et à B. |
| M04 | Non précisée | Transfert d'urine vers le tube du kit analytique ; préparation du tube destiné à B. |
| M05 | Non précisée | Envoi à B du tube sec étiqueté pour la sérologie syphilis, à +4 °C dans ce cas. |
| M06 | 15/10/2026, 18:00 | B reçoit le tube. |
| M07 | 15/10/2026, 18:30 | B enregistre le dossier et ré-étiquette le tube. |
| M08 | Non précisée | B réalise la sérologie, identifie le biologiste signataire et fournit les résultats. |
| M09 | Non précisée | A consolide les résultats internes et ceux de B. |

Les heures absentes ne sont pas inventées dans le narratif source. Les heures de validation utilisées dans les exemples sont explicitement synthétiques. La température indiquée décrit le cas et n'est pas une instruction générale de transport.

## Examens et matériel

| Groupe d'examens | Réalisation dans le cas | Matériel décrit |
| --- | --- | --- |
| Sérologie VIH | Plateau associé à A | Tube sec réfrigéré commun aux sérologies internes |
| Sérologie VHB | Plateau associé à A | Même groupe de matériel interne |
| Sérologie syphilis | B, sous-traitant | Second tube sec, dédié à la sous-traitance |
| Chlamydia/Gonocoque urinaire | Plateau associé à A | Pot d'urine premier jet, puis transfert vers un tube du kit analytique |
| Chlamydia/Gonocoque pharyngé | Plateau associé à A | Écouvillon et tube du kit de prélèvement |

Le tube envoyé à B est distinct du tube des sérologies internes. Son ré-étiquetage à réception ne constitue pas, à lui seul, un nouvel échantillon dérivé.

## Résultats décrits par la source

Les résultats VIH sont négatifs avec un index à 0,18. Pour le VHB, la source décrit un Ag HBs négatif, des anti-HBs positifs (279 UI/L) et des anti-HBc négatifs ; les index et interprétations associés sont conservés comme contexte source et ne sont pas recalculés. Les recherches Chlamydia/Gonocoque urinaires et pharyngées sont négatives.

Pour la sous-traitance, la demande porte le code local `BW_sero_dep_EXT` chez A et `Syph_dep` chez B. B produit une détection d'anticorps négative, un ratio à 0,04 et une conclusion de sérologie négative. La source associe respectivement les codes LOINC `24110-9`, `63464-2` et `73752-8` aux résultats de la sérologie. Leur réutilisation technique ne vaut pas validation terminologique indépendante.

## Postconditions attendues, proposées

La demande de A, l'enregistrement de B, le tube reçu, les résultats et le compte rendu sont corrélables. A peut restituer le résultat externe tout en identifiant B comme producteur. Aucun doublon clinique n'est créé par le rejeu d'un événement identique. Un échec ou une ambiguïté laisse un état explicite plutôt qu'une consolidation silencieuse.

## Ambiguïtés de la source à préserver

| Point | Traitement dans cette version |
| --- | --- |
| Venue sans ordonnance mais champ « prescripteur » renseigné | Distinguer initiateur du dépistage, auteur de demande et destinataire des résultats ; arbitrage Q01. |
| Identifiant nommé INS ne présentant pas une identité qualifiée exploitable | Aucun faux INS publié ; identifiant synthétique local uniquement. |
| Codes/libellés anti-HBs et « index » non univoques | Pas de correction implicite ni de mapping normatif ; revue Q07. |
| Référence réglementaire et conduite médicale dans la conclusion source | Non reprises comme recommandation dans l'IG ; validation métier/réglementaire hors périmètre. |
| Préparation du tube sec avant analyse non décrite | Ne pas inventer une centrifugation ou un aliquot. |
| Heure de validation et de consolidation absente | Marquage explicite des valeurs synthétiques ajoutées aux exemples. |

## Variantes à traiter

| ID | Variante | Statut dans cette première version |
| --- | --- | --- |
| ILW-01 | Sous-traitance partielle nominale, réception et consolidation | Narratif et exemples exécutables |
| ILW-02 | Refus avant acceptation métier | Variante technique et scénario décrit |
| ILW-03 | Non-conformité d'un échantillon après acceptation | Règles d'état ; exemple de travail à compléter |
| ILW-04 | Résultats partiels puis finaux | Variante technique illustrative |
| ILW-05 | Correction d'un résultat déjà reçu | Règles et critères de test ; arbitrage de versionnement |
| ILW-06 | Annulation concurrente avec l'exécution | Scénario de discussion, non spécifié comme transaction |
| ILW-07 | Aliquot ou dérivé véritable | Modèle logique et règle de filiation ; hors exemple nominal |
| ILW-08 | Rejeu, doublon ou événement hors ordre | Tests de cohérence et contrat d'échange à préciser |
| ILW-09 | Cascade A → B → C | Extension future, hors conformité initiale |
