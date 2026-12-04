# Circuit inter-laboratoires de biologie médicale

**Version de conception — proposition pour discussion du GT Bio on FHIR.** Ce guide ne constitue pas encore une spécification approuvée par Interop'Santé, une transposition normative d'IHE ILW, ni une déclaration de conformité réglementaire.

## Finalité

Décrire comment un laboratoire demandeur confie une partie des examens d'un dossier à un laboratoire sous-traitant, lui transmet informations et échantillons, suit la prise en charge et réintègre les résultats sans perdre leur origine.

Le point de départ est un cas fictif fourni au GT : plusieurs examens sur le plateau associé au laboratoire préleveur et une sérologie de syphilis réalisée par un tiers. Le modèle logique rend explicites responsabilités, demandes, résultats et continuité d'identification du matériel.

## Parcours de lecture

| Question | Page |
| --- | --- |
| Quel périmètre et quels concepts ? | [Périmètre](scope.html) |
| Qui fait quoi ? | [Acteurs](actors.html) |
| Quel cas concret ? | [Cas de référence](use-case.html) |
| Quel processus ? | [Processus](workflow.html) et [schémas](diagrams.html) |
| Quelles données métier ? | [Modèle logique](logical-model.html) |
| Quel héritage européen et quelle validation française ? | [Modélisation FHIR EU/FR](fhir-design.html) |
| Quelles interactions entre systèmes ? | [Interactions candidates](interactions.html) |
| Quels exemples et contrôles ? | [Exemples](examples.html) et [validation](validation.html) |
| Quels arbitrages ? | [Décisions et questions](decisions.html) |
| Quelles sources ? | [Sources et alignement](references.html) |

## Statut et versions

**Source métier** désigne les informations du cas GT ; **proposition**, une décision à discuter ; **question ouverte**, une information absente ou un choix à arbitrer. Ces termes sont distincts des statuts FHIR.

FHIR **R4 4.0.1** est conservé. Les profils ILW héritent explicitement de **HL7 Europe Laboratory 2.1.0** et **EU Base 2.0.1**. Patient, Organization, Practitioner et PractitionerRole imposent en plus **FR Core 2.2.0** via l'extension officielle `structuredefinition-imposeProfile`. Le canonical et les métadonnées de publication restent à confirmer par les mainteneurs.

## Contenu et limites

Le guide associe narratif, six schémas PlantUML, modèle logique, mapping, dix profils et deux familles d'exemples. Les trois collections historiques illustrent le workflow sur la base R4. Un document séparé de dix ressources sert à tester les profils EU/FR : il ne requalifie pas rétroactivement les collections et ne reproduit pas tout le dossier clinique.

Les variantes JSON sont versionnées pour permettre une construction depuis un clone propre. La CI vérifie aussi leur reproductibilité et l'effet réel de la validation FR Core imposée. Les rapports du commit courant sont conservés dans les checks de la PR.

Aucun mail ni pièce jointe d'origine n'est publié. Les données sont synthétiques et minimisées. Un build réussi ne remplace ni la validation des biologistes ni la qualification d'un échange entre SIL.
