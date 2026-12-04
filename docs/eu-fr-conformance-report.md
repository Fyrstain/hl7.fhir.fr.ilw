# Correctif de build et profilage EU / FR — 4 décembre 2026

## Incident de reproductibilité

La première CI créait deux Bundles par Python avant Publisher. Un clone propre ne contenait donc pas les fichiers référencés par l'ImplementationGuide. Le succès de cette CI ne prouvait pas la validité d'un lancement direct de Publisher : c'était un défaut de la livraison, pas un problème du poste Windows.

Le commit `ef16918005f7dd12dec88ab801a7efdd731fd0b7` versionne les deux JSON, rend les chemins explicites et inverse l'ordre de la CI. Le run `47364592352` a exécuté Publisher avant le générateur : 0 erreur, 0 lien cassé, 3 warnings, 12 informations ; les 18 tests et la comparaison sémantique des JSON ont réussi. Artefact `15856299043`, SHA-256 `2dff581fea728b9484d08f035386a68203f279dd37f5f4971f68f9404f916dcf`.

Le message sur `example-composition` est également présent lors de ce run réussi, au chargement du package R4. Il n'est pas la cause de l'exception fatale sur le Bundle manquant. Aucun cache utilisateur ni profil R4 n'a été modifié pour le masquer.

## Profilage ajouté après ce correctif

La livraison initiale n'héritait pas de HL7 Europe Laboratory et n'imposait pas FR Core. La révision ajoute réellement dix profils, en conservant une distinction explicite avec les anciens exemples de base R4.

Packages : EU Laboratory 2.1.0, EU Base 2.0.1, FR Core 2.2.0, extensions R4 5.4.1. Le package `hl7.fhir.uv.xver-r5.r4#0.1.0` est requis explicitement par SUSHI pour l'extension de lien DiagnosticReport vers Composition. Il ne migre pas l'IG en R5.

Les quatre profils d'acteurs ont un parent européen et une extension `structuredefinition-imposeProfile` pointant vers le canonical FR Core versionné. Les six profils de laboratoire/documents héritent d'Europe sans profil FR Core générique inventé. Le nouveau document contient dix ressources, y compris Composition et DiagnosticReport cohérents.

## Complément à la matrice des exigences

| ID | Exigence | Source | Artefact et preuve |
| --- | --- | --- | --- |
| REQ-21 | Construire un clone propre sans génération Python préalable | Incident signalé par le mainteneur | Deux JSON suivis par Git ; étape clean-build |
| REQ-22 | Déclarer explicitement l'héritage européen | Demande du mainteneur | Dix baseDefinition vérifiés par test |
| REQ-23 | Valider aussi contre FR Core | Demande du mainteneur ; extension HL7 | Quatre imposeProfile ; contrôle positif et mutant Patient |
| REQ-24 | Ne pas assimiler collection de workflow et document clinique | FHIR R4 et EU Laboratory | Trois collections conservées ; document dédié avec Composition en première entrée |
| REQ-25 | Ne pas inventer une donnée obligatoire inconnue | Fidélité/minimisation | Date de naissance absente explicitée par data-absent-reason |
| REQ-26 | Vérifier les fichiers dérivés sans cacher un prérequis de build | Correction de méthode | Comparaison JSON après build, restauration garantie des sources |

## Preuves du profilage

Le résultat du commit courant est dans les checks et le corps de la PR. Le test `scripts/test_profile_conformance.py` vérifie les dix parents, les quatre profils imposés, puis lance le validateur HL7 pour :

1. Patient positif contre le profil ILW ;
2. même Patient sans `identifier:PI.use`, contre EU seul ;
3. même mutant contre ILW, où FR Core doit provoquer un rejet ciblé.

Le Patient de test ne déclare pas de `meta.profile`, afin de vérifier l'effet de l'extension. Les OperationOutcome et journaux sont conservés dans `qa/profile-validation`. L'absence de résultat ou un arrêt de l'outil ne vaut pas rejet réussi. La vérification d'un seul mutant prouve ce mécanisme ciblé, pas l'intégralité des règles françaises.

## Limites

Les trois collections historiques restent en base R4. Le document profilé ne contient qu'un ratio de démonstration ; le contenant, les résultats complets, la consolidation documentaire et la correction ne sont pas couverts de bout en bout. L'exécution automatisée est Linux, pas un essai du poste Windows de l'utilisateur. La revue métier et terminologique, le contrat de transport et une qualification inter-SIL restent nécessaires. Rien n'est fusionné ni publié comme version officielle.
