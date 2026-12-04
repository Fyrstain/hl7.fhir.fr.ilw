# Décisions de conception et questions pour le GT

**Les décisions ci-dessous sont celles du démonstrateur, pas des décisions réputées approuvées par le GT.** Une validation humaine doit être datée et attribuée dans la PR avant de transformer une proposition en exigence de conformité.

## Décisions provisoires

| ID | Choix de cette contribution | Justification et réversibilité |
| --- | --- | --- |
| D01 | Conserver FHIR R4 4.0.1 | Continuité du dépôt et des packages européens/français retenus. |
| D02 | Partir du cas fictif fourni, puis généraliser | Sépare données du scénario et exigences proposées. |
| D03 | Modèle logique expérimental et profils dérivés d'Europe | Révisé le 4 décembre : la première livraison sans profils est complétée par dix profils hérités et un document de conformité. |
| D04 | Illustrer deux ServiceRequest A/B, reliées par `basedOn` | Rend lisibles les deux enregistrements et codes locaux ; alternative à une demande partagée conservée. |
| D05 | Distinguer demande, exécution, matériel et résultat | Quatre cycles de vie, sans équivalence automatique des statuts. |
| D06 | Pas de dérivation biologique pour un simple ré-étiquetage | Identifiants A/B conservés sur le même matériel. |
| D07 | Conserver B comme producteur lors de la consolidation A | Les Observations externes ne deviennent pas des résultats A. |
| D08 | Collections pour le workflow ; document séparé pour le rapport européen | Un changement de type de Bundle ne constitue pas un choix de transport. |
| D09 | Identités synthétiques, aucune publication des pièces privées | Pas de faux INS, RPPS ou FINESS ; absence de date de naissance représentée explicitement. |
| D10 | Exemples limités à la sous-traitance et un témoin interne | Syphilis + VIH ; pas de conversion exhaustive du dossier source. |
| D11 | Héritage EU + `imposeProfile` FR Core | Demande de conception précisée le 4 décembre ; versions figées, un seul parent et validation supplémentaire des acteurs. |
| D12 | Versionner les deux JSON dérivés | Supprime le prérequis Python caché du build ; le générateur et un contrôle de reproductibilité restent fournis. |

## Arbitrages explicites

| ID | Question | Position proposée pour la discussion | Relecteur attendu |
| --- | --- | --- | --- |
| Q01 | Rôle du professionnel désigné prescripteur dans un cas sans ordonnance ? | Séparer initiateur, auteur de demande et destinataire ; ne pas inventer une prescription. | Biologistes |
| Q02 | Une demande partagée ou deux demandes liées ? | Comparer autorité d'écriture, identifiants placer/filler, codes locaux et `basedOn`. | Métier + architectes |
| Q03 | Qui fait autorité sur les ressources et statuts ? | A émet la demande ; B maîtrise ses résultats et son acceptation ; préciser les droits. | Éditeurs + architectes |
| Q04 | REST, messaging ou autre contrat ? | Choisir un contrat complet par acteur, pas une simple liste d'options. | GT |
| Q05 | Comment transporter et conserver une correction ? | Version, motif, origine et événements tardifs à tester. | Métier + éditeurs |
| Q06 | Prélèvement, préparation, transfert et aliquot ? | `parent` seulement pour une filiation démontrée ; Device pour les contenants de la projection européenne. | Biologistes |
| Q07 | Codes, unités et interprétations validés ? | Revoir index/anti-HBs et conclusion syphilis ; ConceptMap après validation. | Référents terminologiques |
| Q08 | Les versions EU/FR et contraintes héritées conviennent-elles au périmètre ? | Héritage EU Laboratory 2.1.0 / EU Base 2.0.1 et FR Core 2.2.0 implémentés ; revoir les écarts métier, sans prétendre un accord du GT. | GT |
| Q09 | Quelle responsabilité pour la consolidation ? | Séparer assemblage, validation biologique, signature et restitution documentaire. | Biologistes + éditeurs |
| Q10 | Quelles données d'identité/contexte partager ? | Minimum utile, règles de rapprochement et conflits explicites ; ne pas fabriquer une valeur pour satisfaire une cardinalité. | Métier + sécurité |
| Q11 | Quel périmètre initial de conformité ? | Collections de workflow et document profilé distingués ; corrections à spécifier avant usage opérationnel. | GT |
| Q12 | Catalogue, facturation, accréditation et cascade inclus ? | Extensions de périmètre, pas exigences cachées. | GT |
| Q13 | Canonique, package, licence et publication approuvés ? | Métadonnées techniques proposées, à confirmer avant publication officielle. | Mainteneurs Interop'Santé |

## Ordre de relecture recommandé

Lire le [cas](use-case.html), puis les [responsabilités](actors.html), le [modèle logique](logical-model.html) et les [exemples](examples.html). Revoir les contraintes européennes et françaises dans la [modélisation](fhir-design.html), puis le contrat d'échange et les tests. Une compilation réussie ne valide pas les décisions métier.
