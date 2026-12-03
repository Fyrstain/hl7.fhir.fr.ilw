# Traçabilité des exigences de conception

Statut global : proposition expérimentale du 3 décembre 2026. **S01** = cas fictif GT v1 ; **S02** = cadrage du GT. Les sources privées restent dans l'espace du GT, pas dans Git. **P** = proposition de conception, non actée. Les tests cités ci-dessous sont implémentés ; seule leur exécution fournit une preuve.

| ID | Exigence / observation | Source et statut | Cas / concept | Artefact | Contrôle |
| --- | --- | --- | --- | --- | --- |
| REQ-01 | Un sous-ensemble des examens est confié à B | S01 | ILW-01 / Examen | use-case.md ; 3 ServiceRequest | T-SCOPE |
| REQ-02 | Codes de demande A/B distincts | S01 ; représentation P | ILW-01 / Demande | ilw-order-a / ilw-order-b | T-ORDERS |
| REQ-03 | Rapprocher les identifiants sans les écraser | S01 ; règle P | ILW-01 / Échantillon | ilw-specimen-external | T-IDENTITY |
| REQ-04 | Distinguer tube interne et tube sous-traité | S01 | ILW-01 / Échantillon | 2 Specimen | T-SCOPE |
| REQ-05 | Ne pas dériver un échantillon lors d'un ré-étiquetage | S01 ; règle P | ILW-01 / Parent | modèle logique ; Specimen | T-LINEAGE + mutation |
| REQ-06 | Conserver prélèvement 10:00 et réception 18:00 distincts | S01 | ILW-01 / Événement | Specimen.collection / receivedTime | T-TIME |
| REQ-07 | Enregistrement B à 18:30 distinct de la réception | S01 ; mapping P | ILW-01 / Demande | ServiceRequest.authoredOn | T-TIME |
| REQ-08 | Distinguer demande et exécution | P, fondée sur FHIR R4 | Tous / Événement | Task.focus / input / output | T-STATES |
| REQ-09 | Conserver résultat, ratio et conclusion séparément | S01 | ILW-01 / Résultat | 3 Observations B | T-RESULTS |
| REQ-10 | Maintenir B comme producteur après consolidation | S01 ; règle P | ILW-01 / Consolidation | DiagnosticReport A et Provenance | T-ORIGIN + mutation |
| REQ-11 | Identifier le rôle de validation chez B | S01 ; mapping P | ILW-01 / Validateur | PractitionerRole ; resultsInterpreter | T-ORIGIN |
| REQ-12 | Refuser sans fabriquer de résultat | P | ILW-02 | collection rejected ; motif Task | T-REJECTED |
| REQ-13 | Ne pas présenter un préliminaire comme complet | P | ILW-04 | collection preliminary | T-PRELIMINARY |
| REQ-14 | Toutes les références du jeu sont résolubles | P, FHIR R4 | Tous | Bundles autonomes | T-REFERENCES + mutation |
| REQ-15 | Ne publier que des identités synthétiques | P / confidentialité | Tous | Patient EXEMPLE ; espaces example.org | T-PRIVACY |
| REQ-16 | Distinguer collection, document et transaction | FHIR R4 | Tous / enveloppe | Bundle.type = collection | T-BUNDLE |
| REQ-17 | Identifier la source exacte d'une correction | P | ILW-05 / Version | Q05 ; fhir-design.md | Revue humaine ; test serveur non livré |
| REQ-18 | Ne pas présenter un conseil médical source comme norme de l'IG | P | ILW-01 | use-case.md / limites | Revue humaine |
| REQ-19 | Couvrir matériel urinaire et pharyngé sans inventer la préparation | S01 | Extension / Échantillon | narratif + Q06 | Modèle discuté ; exemples non livrés |
| REQ-20 | Transformer les situations en modèle plus général | S02 ; généralisation P | Tous | FrIlwReferral et mapping R4 | SUSHI + revue métier |

## Critère de couverture

Une ligne « test » signifie seulement qu'un contrôle ciblé est disponible. Les exigences de transport (accusés, rejeu, concurrence, sécurité) sont documentées comme questions ouvertes : elles ne sont pas couvertes par un test de comportement serveur. Le jeu FHIR n'instancie pas tout le dossier clinique S01.
