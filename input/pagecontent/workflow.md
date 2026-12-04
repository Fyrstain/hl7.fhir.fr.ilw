# Processus et états

![Séquence nominale de sous-traitance](ilw-sequence.svg)

## Étapes et décisions

A prépare la demande et identifie l'échantillon destiné à B. Le transport physique peut être asynchrone par rapport à la transmission informatique. À réception, B rapproche demande et tube, puis contrôle sa capacité à réaliser l'examen et l'adéquation du matériel. La source décrit réception, enregistrement et ré-étiquetage ; les étapes explicites d'acceptation proposées ici servent à formaliser le futur contrat.

Si la demande est acceptée, B suit l'exécution et publie les résultats sous sa responsabilité. A rapproche le retour, conserve son origine et consolide. En cas d'échec, la cause est traitée au niveau approprié : transport, identité, intégrité du message, acceptation métier ou qualité biologique.

## Quatre cycles de vie distincts

| Objet | États FHIR pertinents, proposés | Ce que l'état ne signifie pas |
| --- | --- | --- |
| Demande (`ServiceRequest`) | `draft`, `active`, `on-hold`, `revoked`, `completed`, `entered-in-error` | `completed` ne décrit pas à lui seul la qualité du tube ou la livraison du compte rendu. |
| Exécution (`Task`) | `requested`, `received`, `accepted`, `in-progress`, `completed`, `rejected`, `failed`, `cancelled` | `received` ne doit pas remplacer l'événement de réception physique du tube. |
| Échantillon (`Specimen`) | `available`, `unavailable`, `unsatisfactory`, `entered-in-error` | Une étiquette remplacée n'est pas un statut, ni une dérivation. |
| Résultat/compte rendu | `preliminary`, `final`, `amended`, `corrected`, etc., selon la ressource | Un rapport final n'implique pas qu'il a été consulté ou consolidé par A. |

![États proposés pour la tâche et événements physiques distincts](ilw-states.svg)

Les listes exactes de statuts dépendent des ressources FHIR R4. Les transitions du schéma sont une proposition de processus ILW, pas une machine à états imposée par FHIR.

## Exceptions

**Refus avant acceptation :** B peut refuser la prise en charge ; `Task.status = rejected` et un motif documenté permettent de distinguer ce refus d'une erreur de syntaxe. Il n'y a pas de résultat biologique valide fabriqué pour signifier ce refus.

**Échantillon non conforme après acceptation :** `Specimen.status = unsatisfactory` peut représenter le constat sur le matériel. L'exécution peut ensuite être suspendue ou échouer selon la décision métier. Ne pas utiliser `rejected` pour effacer une acceptation déjà intervenue ; conserver l'événement et sa cause.

**Résultats partiels :** un compte rendu préliminaire contient seulement ce qui est connu. Une valeur absente n'est ni zéro ni négative. La fin de tâche et la complétude du compte rendu doivent être définies explicitement.

**Correction :** une version corrigée doit rester corrélable au résultat initial, à son auteur et à son motif. Le changement de valeur doit être propagé aux restitutions dérivées ; un destinataire ne doit pas conserver silencieusement une version devenue obsolète. Le contrat de versionnement inter-serveurs reste Q05.

**Annulation :** distinguer la demande d'annulation et son acceptation par B. A ne peut pas déclarer qu'une analyse déjà effectuée ne l'a jamais été. Les courses entre annulation, résultat et nouveau prélèvement doivent être testées avant de figer les transactions.

## Chronologie et traçabilité

Les dates de prélèvement, réception physique, enregistrement, validation et transmission ont des sens différents. Les exemples utilisent des dateTime avec décalage explicite ; ils ne réutilisent pas `meta.lastUpdated` comme horodatage clinique. Le protocole devra préciser la résolution des événements reçus en retard et la conservation des corrections.
