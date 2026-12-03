# Circuit inter-laboratoires de biologie médicale

**Version de conception — proposition pour discussion du GT Bio on FHIR.** Ce guide ne constitue pas encore une spécification approuvée par Interop'Santé, une transposition normative d'IHE ILW, ni une déclaration de conformité réglementaire.

## Finalité

Décrire comment un laboratoire demandeur confie une partie des examens d'un dossier à un laboratoire sous-traitant, lui transmet les informations et les échantillons nécessaires, suit la prise en charge et réintègre les résultats sans perdre leur origine.

Le point de départ est un cas fictif fourni au GT : un dépistage comportant plusieurs examens réalisés sur le plateau associé au laboratoire préleveur, et une sérologie de la syphilis réalisée par un laboratoire tiers. L'objectif n'est pas de construire un profil FHIR monolithique, mais de rendre vérifiables les responsabilités, les liens entre demandes et résultats, et la continuité d'identification des échantillons.

## Parcours de lecture

| Question | Page |
| --- | --- |
| Que couvre cette version et quels mots utilise-t-elle ? | [Périmètre et concepts](scope.html) |
| Qui fait quoi ? | [Acteurs et responsabilités](actors.html) |
| Quel cas concret étudions-nous ? | [Cas métier de référence](use-case.html) |
| Comment le processus évolue-t-il ? | [Processus et états](workflow.html) |
| Quelles informations doivent être représentées ? | [Modèle logique](logical-model.html) |
| Comment les représenter en FHIR R4 ? | [Choix de modélisation](fhir-design.html) |
| Comment pourraient-elles être échangées ? | [Interactions candidates](interactions.html) |
| Que peut-on tester et télécharger ? | [Exemples](examples.html) et [validation](validation.html) |
| Quelles décisions restent ouvertes ? | [Décisions et questions](decisions.html) |
| D'où viennent les informations ? | [Sources et alignement](references.html) |

## Statut des contenus

**Source métier** désigne les informations réellement présentes dans le cas du GT. **Proposition** désigne une décision de conception à discuter. **Question ouverte** signale une information absente, ambiguë ou un choix nécessitant un arbitrage. Ces statuts ne doivent pas être confondus avec les statuts des ressources FHIR.

La configuration reste en FHIR **R4 4.0.1**, comme le dépôt initial. Le canonical `http://hl7.fr/fhir/fr/ilw` et l'identifiant de package sont des propositions éditoriales à faire confirmer avant publication officielle. Aucune dépendance FR Core ou HL7 Europe Laboratory n'est introduite implicitement.

## Ce que contient cette première version

Un cas nominal détaillé, des variantes identifiées, des schémas avec sources PlantUML, un modèle logique FSH, un mapping argumenté et un jeu d'exemples synthétiques. Les exemples techniques se concentrent sur la sérologie sous-traitée et un examen local témoin ; ils ne prétendent pas reproduire l'intégralité du dossier clinique du cas source.

La publication de démonstration ne doit pas contenir de mails, de pièces jointes originales, d'identités ni de coordonnées issues des échanges. Les données publiées sont synthétiques et minimisées.
