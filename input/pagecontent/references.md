# Sources et alignement

## Source métier et confidentialité

**S01 — Cas GT n°1, version 1.** Document fictif rédigé pour le GT Bio on FHIR et transmis le 13 novembre 2026, `Sous-traitance_biologie_cas-ED-v1.docx`. Il fonde le narratif ILW-01. La pièce jointe et les mails ne sont pas publiés. Leurs coordonnées et identifiants, même d'illustration, ne sont pas réutilisés. Les ambiguïtés sont listées dans le [cas métier](use-case.html).

**S02 — Échanges de cadrage du GT, octobre–novembre 2026.** Ils demandent de partir de situations littéraires de sous-traitance puis d'en dériver des modèles logiques plus généraux. Ils ne prouvent pas un consensus sur Task, le transport, les profils ni les cardinalités proposés ici.

Les documents internes Hospital On FHIR et la stratégie Fyrstain ne sont pas des exigences normatives de cet IG communautaire et ne sont pas copiés dans ce dépôt public.

## Références publiques

| Référence | Utilisation | Limite de cette contribution |
| --- | --- | --- |
| [FHIR R4 ServiceRequest](https://hl7.org/fhir/R4/servicerequest.html) | Demande et relation `basedOn` | Ne prescrit pas notre découpage A/B. |
| [FHIR R4 Task](https://hl7.org/fhir/R4/task.html) | Suivi d'activité et séparation demande/exécution | Le cycle de vie ILW reste une proposition. |
| [FHIR R4 Specimen](https://hl7.org/fhir/R4/specimen.html) | Identifiants, réception, contenant et parent | Ne modélise pas toute la logistique physique. |
| [FHIR R4 Observation](https://hl7.org/fhir/R4/observation.html) | Résultats élémentaires et absence de valeur | Les mappings terminologiques requièrent une revue dédiée. |
| [FHIR R4 DiagnosticReport](https://hl7.org/fhir/R4/diagnosticreport.html) | Compte rendu et liens aux observations | Ne remplace pas Composition pour un document FHIR. |
| [FHIR R4 Provenance](https://hl7.org/fhir/R4/provenance.html) | Origine de la consolidation | Ne constitue pas à elle seule une signature numérique. |
| [FHIR R4 HTTP](https://hl7.org/fhir/R4/http.html) et [Bundle](https://hl7.org/fhir/R4/bundle.html) | REST, transactions et distinction des types de Bundle | Aucun transport de production n'est encore fixé. |
| [IHE PaLM](https://profiles.ihe.net/PaLM/) et [ILW](https://wiki.ihe.net/index.php/Inter_Laboratory_Workflow) | Cadre de workflow inter-laboratoires et analyse d'alignement | Pas de déclaration d'équivalence transactionnelle ni de conformité. |
| [Publications Interop'Santé](https://www.interopsante.org/publications) | Extensions françaises ILW/LTW | Revue détaillée de conformité champ par champ encore à réaliser. |
| [HL7 Europe Laboratory Report](https://hl7.eu/fhir/laboratory/) | Cible d'alignement des résultats | Le site consulté présente la version 2.0.0, basée sur R4. Pas de dépendance ajoutée sans analyse d'écart. |
| [FHIR Shorthand](https://build.fhir.org/ig/HL7/fhir-shorthand/) | Modèle logique et exemples en FSH | Le statut des artefacts reste expérimental. |

Références consultées pour cette conception le 3 décembre 2026. Pour une publication normative, utiliser des versions stables explicitement identifiées plutôt que des pages de construction continue.

## Matrice d'alignement initiale

| Domaine | Réutilisé dès maintenant | Analyse restant à mener |
| --- | --- | --- |
| Modèle de données | Ressources FHIR R4 de base | Contraintes de profils et obligations par acteur |
| Workflow ILW | Notions de demandeur, exécutant, sous-traitance et retour | Correspondance détaillée aux transactions historiques et options françaises |
| Résultats européens | Séparation Observation / DiagnosticReport | Héritage précis des profils, dépendances, cardinalités et données absentes |
| Identité/structures françaises | Aucune contrainte locale inventée | Choix FR Core, identification nationale et version de package |
| Terminologie | Codes de la source distingués des interprétations | Validation LOINC, unités, codes de demande et ConceptMap gouverné |

Cette matrice est un état initial d'analyse, pas une étude de conformité achevée. Les écarts ne sont pas masqués par une revendication générale d'alignement EHDS.
