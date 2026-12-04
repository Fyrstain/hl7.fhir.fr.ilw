# Modélisation FHIR R4 et articulation EU / FR

La version R4 4.0.1 est conservée. Deux niveaux sont explicitement séparés : les collections historiques illustrent le **workflow** sur la base R4 ; une famille de profils et un document dédié expriment la **conformité des données** à HL7 Europe Laboratory et à FR Core. La première livraison ne faisait pas cet héritage : cette révision l'ajoute réellement, sans requalifier rétroactivement les anciennes collections.

## Héritage européen et validation française supplémentaire

Les versions sont figées dans `sushi-config.yaml` : `hl7.fhir.eu.laboratory#2.1.0`, `hl7.fhir.eu.base#2.0.1`, `hl7.fhir.fr.core#2.2.0`. Les définitions de ces packages, et non uniquement les sources d'une branche de développement, ont été examinées.

| Profil ILW | Parent européen effectif | Profil FR Core imposé en plus |
| --- | --- | --- |
| [Patient](StructureDefinition-fr-ilw-patient.html) | `patient-eu-core` | `fr-core-patient` 2.2.0 |
| [Organisation](StructureDefinition-fr-ilw-organization.html) | `organization-eu-core` | `fr-core-organization` 2.2.0 |
| [Professionnel](StructureDefinition-fr-ilw-practitioner.html) | `practitioner-eu-core` | `fr-core-practitioner` 2.2.0 |
| [Rôle professionnel](StructureDefinition-fr-ilw-practitioner-role.html) | `practitionerRole-eu-core` | `fr-core-practitioner-role` 2.2.0 |
| [Demande](StructureDefinition-fr-ilw-service-request.html) | `ServiceRequest-eu-lab` | Pas de profil générique correspondant dans le package retenu |
| [Échantillon](StructureDefinition-fr-ilw-specimen.html) | `Specimen-eu-lab` | Idem |
| [Résultat](StructureDefinition-fr-ilw-observation.html) | `Observation-resultslab-eu-lab` | Ne pas imposer un profil de signes vitaux à la biologie |
| [Compte rendu](StructureDefinition-fr-ilw-diagnostic-report.html) | `DiagnosticReport-eu-lab` | Pas de profil générique correspondant |
| [Composition](StructureDefinition-fr-ilw-composition.html) | `Composition-eu-lab` | Pas de profil générique correspondant |
| [Document](StructureDefinition-fr-ilw-document.html) | `Bundle-eu-lab` | La validation française porte sur les acteurs référencés |

Chaque profil n'a qu'un `baseDefinition` : son parent européen. L'extension officielle `structuredefinition-imposeProfile`, portée par la StructureDefinition, impose une validation **ET** contre le profil FR Core. Elle ne fusionne pas automatiquement le snapshot français dans celui du profil ILW. Ce n'est ni une simple déclaration dans `meta.profile`, ni une alternative `Reference(EU or FR)`.

```fsh
Profile: FrIlwPatient
Parent: http://hl7.eu/fhir/base/StructureDefinition/patient-eu-core
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-imposeProfile"
* ^extension[=].valueCanonical = "https://hl7.fr/ig/fhir/core/StructureDefinition/fr-core-patient|2.2.0"
```

Les références vers Patient, Organization, Practitioner et PractitionerRole sont resserrées vers les profils ILW appropriés. La validation d'une instance doit donc respecter l'ensemble des contraintes applicables ; les contradictions éventuelles doivent être résolues, pas masquées. Les profils restent expérimentaux et ciblés sur le cas humain de cet IG.

`Task` reste une ressource de workflow de base R4 : un profil européen de **rapport de laboratoire** ne remplace pas un contrat d'exécution inter-SIL. Aucun parent européen ou FR Core inexistant n'est fabriqué pour cette ressource.

## Conséquences concrètes de l'héritage

Le profil européen de DiagnosticReport exige un lien vers une Composition via l'extension R5 réutilisée en R4. Le document exige notamment une Composition en première entrée, un DiagnosticReport, des références cohérentes et une concordance de leurs identifiants et types. Le [document ILW EU/FR](Bundle-ilw-eu-document.html) illustre ces exigences avec dix ressources liées.

Le patient européen exige une date de naissance : lorsque celle-ci n'est pas disponible dans l'exemple, l'absence est explicite avec `data-absent-reason = unknown`, sans date inventée. L'identifiant patient local est typé `PI` et possède son `use`, requis pour cette slice par FR Core.

Le profil européen Specimen impose une référence Device lorsqu'un `container` est présent. La projection documentaire minimale n'inclut pas le contenant ; elle ne prétend donc pas porter la traçabilité logistique complète. Une projection complète devra représenter le Device et préserver les identifiants du contenant, sans supprimer une contrainte héritée pour contourner la validation.

## Mapping métier et alternatives

| Concept | Représentation | Choix ou limite |
| --- | --- | --- |
| Sujet | `Patient.identifier` | Identifiant local qualifié ; aucun INS inventé. |
| Laboratoires A/B | `Organization` | Demandeur, exécutant et consolidateur restent des responsabilités distinctes. |
| Biologiste B | `PractitionerRole` associé à B | Responsable d'interprétation, distinct du système émetteur. |
| Demande A / enregistrement B | `ServiceRequest`, éventuellement lié par `basedOn` | Deux ressources dans le démonstrateur de workflow ; une demande partagée reste une alternative Q02. |
| Exécution | `Task.focus` vers A, `input` vers B, `output` vers le rapport B | Un `Task.completed` ne signifie pas que A a consolidé. |
| Échantillon sous plusieurs numéros | `Specimen.identifier` | Les identifiants A/B ne créent pas à eux seuls un nouvel échantillon. |
| Dérivation biologique | `Specimen.parent` | Seulement si une dérivation réelle existe. |
| Résultat élémentaire | `Observation` | Conserver code, valeur, méthode, unité, interprétation, specimen et producteur. |
| Compte rendu B | `DiagnosticReport` et `Composition` pour la projection européenne | Rapports et données élémentaires ne sont pas interchangeables. |
| Consolidation A | Rapport distinct et `Provenance` | B reste le producteur de ses Observations. |
| Audit / erreur | `AuditEvent` / `OperationOutcome` | Ni preuve d'origine clinique ni refus métier à eux seuls. |

## Consolidation, identité et versions

`DiagnosticReport.result` référence des Observations, pas un autre DiagnosticReport. Le rapport consolidé du workflow réutilise donc les observations utiles ; `Provenance.entity.what` conserve le lien vers le rapport externe. L'exemple documentaire supplémentaire représente le rapport de B uniquement, pas la consolidation intégrale de A.

Les références non versionnées des exemples sont destinées à la lecture statique. **Elles ne définissent pas une stratégie suffisante de preuve des versions cliniques en production.** Q05 doit fixer références versionnées, identifiants de versions ou copies immuables, puis tester la propagation des corrections.

## Terminologies et portée de la validation

Un code de demande, un code de détection, un ratio et une conclusion ne sont pas des codages équivalents d'un même résultat. Les codes cliniques repris du cas restent soumis à une revue terminologique indépendante. Les unités sans dimension et les intervalles en texte ne doivent pas être convertis implicitement en une interprétation clinique différente.

La compilation et la validation structurelle ne prouvent ni l'exactitude clinique d'un mapping ni une conformité réglementaire globale à l'EHDS. Ici, « européen » désigne les packages HL7 Europe nommés et versionnés. Un ConceptMap ne sera ajouté qu'après validation sémantique des correspondances.

## Vérification de l'extension

La CI inspecte les dix `baseDefinition` et les quatre `imposeProfile`. Elle soumet ensuite au validateur HL7 un patient positif, puis un mutant dont seul `identifier:PI.use` est retiré. Le mutant ne déclare aucun profil dans `meta.profile` : le test attend qu'il passe contre EU Core seul mais échoue contre ILW, par l'effet de FR Core imposé. Les OperationOutcome et journaux sont conservés dans `qa/profile-validation/` ; leur absence ou une panne du validateur fait échouer le test.

Les résultats exécutés du commit courant sont dans les checks de la PR ; voir également [les exemples](examples.html), [les sources](references.html) et [la validation](validation.html).
