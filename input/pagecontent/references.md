# Sources et alignement

## Source métier et confidentialité

**S01 — Cas GT n°1, version 1.** Document fictif rédigé pour le GT Bio on FHIR et transmis le 13 novembre 2026, `Sous-traitance_biologie_cas-ED-v1.docx`. Il fonde le narratif ILW-01. La pièce jointe et les mails ne sont pas publiés. Leurs coordonnées et identifiants, même d'illustration, ne sont pas réutilisés. Les ambiguïtés sont listées dans le [cas métier](use-case.html).

**S02 — Échanges de cadrage du GT, octobre–novembre 2026.** Ils demandent de partir de situations littéraires de sous-traitance puis d'en dériver des modèles logiques plus généraux. Ils ne prouvent pas un consensus sur Task, le transport ou les cardinalités proposés ici.

Les documents internes Hospital On FHIR et la stratégie Fyrstain ne sont pas des exigences normatives de cet IG communautaire et ne sont pas copiés dans ce dépôt public.

## Packages directement utilisés pour le profilage

| Référence publique | Version de package figée | Usage dans ILW |
| --- | --- | --- |
| [HL7 Europe Laboratory Report](https://hl7.eu/fhir/laboratory/) | `hl7.fhir.eu.laboratory#2.1.0` | Parents de ServiceRequest, Specimen, Observation, DiagnosticReport, Composition et Bundle. |
| [HL7 Europe Base](https://hl7.eu/fhir/base/) | `hl7.fhir.eu.base#2.0.1` | Parents de Patient, Organization, Practitioner et PractitionerRole. |
| [FR Core](https://hl7.fr/ig/fhir/core/2.2.0/) | `hl7.fhir.fr.core#2.2.0` | Validation supplémentaire des quatre profils d'acteurs via imposeProfile. |
| [Extension imposeProfile](https://hl7.org/fhir/extensions/StructureDefinition-structuredefinition-imposeProfile.html) | `hl7.fhir.uv.extensions.r4#5.4.1` | Valeur canonical versionnée vers FR Core, portée par les StructureDefinition. |

La révision du 4 décembre 2026 examine les snapshots et différentiels des packages installés. `qa/dependency-definitions.json`, conservé dans les artefacts de CI, permet de relire ces définitions exactes. Les pages publiques peuvent évoluer indépendamment des versions figées : elles ne remplacent pas les packages pour reproduire le build.

FR Core 2.2.0 contient des profils d'observations de signes vitaux, mais pas de profil générique de résultat de laboratoire à imposer à la sérologie. Aucun équivalent français fictif n'est créé pour ServiceRequest, Specimen, DiagnosticReport, Composition ou Bundle. La [matrice de profils](fhir-design.html) distingue les deux mécanismes : héritage et validation additionnelle.

## Autres références

| Référence | Utilisation | Limite |
| --- | --- | --- |
| [FHIR R4 ServiceRequest](https://hl7.org/fhir/R4/servicerequest.html) | Demande et relation `basedOn` | Ne décide pas du découpage A/B. |
| [FHIR R4 Task](https://hl7.org/fhir/R4/task.html) | Suivi d'exécution | Le workflow distribué reste à spécifier. |
| [FHIR R4 Specimen](https://hl7.org/fhir/R4/specimen.html) | Identifiants, contenant et filiation | Ne couvre pas toute la logistique physique. |
| [FHIR R4 Observation](https://hl7.org/fhir/R4/observation.html) | Résultats élémentaires | Ne valide pas l'exactitude clinique d'un mapping. |
| [FHIR R4 DiagnosticReport](https://hl7.org/fhir/R4/diagnosticreport.html) et [Provenance](https://hl7.org/fhir/R4/provenance.html) | Compte rendu et origine | Ne constituent pas à eux seuls une signature. |
| [FHIR R4 HTTP](https://hl7.org/fhir/R4/http.html) et [Bundle](https://hl7.org/fhir/R4/bundle.html) | Types de Bundle et interactions | Transport de production non fixé. |
| [IHE PaLM](https://profiles.ihe.net/PaLM/) et [ILW](https://wiki.ihe.net/index.php/Inter_Laboratory_Workflow) | Cadre de workflow inter-laboratoires | Analyse transactionnelle détaillée encore à réaliser. |
| [Publications Interop'Santé](https://www.interopsante.org/publications) | Extensions françaises ILW/LTW | Pas de déclaration de conformité champ par champ. |
| [FHIR Shorthand](https://build.fhir.org/ig/HL7/fhir-shorthand/) | Profils, modèle logique et exemples | Artefacts ILW toujours expérimentaux. |

## Matrice d'alignement et limites

L'héritage structurel européen et les validations FR Core sont désormais implémentés. Les collections historiques de workflow restent des exemples de base R4 ; le document dédié est le support de test des nouveaux profils. La revue métier des identités, des catalogues, des codes cliniques, de la consolidation et du transport reste nécessaire.

Le terme « EHDS » exprime ici le contexte européen de réutilisation, pas le nom d'un parent FHIR ni une certification réglementaire. Valider contre les packages HL7 Europe listés ne démontre pas à lui seul une conformité globale à l'EHDS, à IHE ILW ou à un contrat opérationnel entre laboratoires.
