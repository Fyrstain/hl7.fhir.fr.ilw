# Décisions de conception et questions pour le GT

**Les décisions ci-dessous sont celles du démonstrateur, pas des décisions réputées approuvées par le GT.** Une validation humaine doit être datée et attribuée dans la PR avant de transformer une proposition en exigence de conformité.

## Décisions provisoires

| ID | Choix de cette contribution | Justification et réversibilité |
| --- | --- | --- |
| D01 | Conserver FHIR R4 4.0.1 | Continuité du dépôt ; migration seulement après analyse des dépendances et impacts. |
| D02 | Partir du cas fictif fourni, puis généraliser | Sépare données observées dans le scénario et exigences proposées. |
| D03 | Publier un modèle logique expérimental, sans nouveaux profils cliniques | Les obligations des acteurs et cardinalités d'échange ne sont pas encore validées. |
| D04 | Illustrer deux ServiceRequest A/B, reliées par `basedOn` | Rend les deux enregistrements et codes locaux lisibles ; alternative à une demande partagée explicitement conservée. |
| D05 | Distinguer demande, exécution, matériel et résultat | Quatre cycles de vie différents, sans équivalence automatique de leurs statuts. |
| D06 | Ne pas dériver un échantillon lors d'un simple ré-étiquetage | Conservation des identifiants A/B du même matériel. |
| D07 | Conserver B comme producteur lors de la consolidation A | Les Observations externes ne deviennent pas des résultats produits par A. |
| D08 | Exemples sous forme de collections autonomes | Le type `collection` n'engage ni transport REST ni messaging ; aucune opération d'ingestion implicite. |
| D09 | Remplacer les identités et ne pas publier les pièces privées | Exemples synthétiques sans coordonnées, faux INS ou copie des courriels. |
| D10 | Limiter le jeu exécutable au circuit sous-traité et à un témoin interne | Syphilis + VIH ; le narratif conserve le VHB et les prélèvements moléculaires sans prétendre les instancier. |

## Arbitrages explicites

| ID | Question | Position proposée pour la discussion | Relecteur attendu |
| --- | --- | --- | --- |
| Q01 | Quel rôle joue le professionnel renseigné comme prescripteur dans un cas sans ordonnance ? | Séparer initiateur, auteur de demande et destinataire ; ne pas créer une prescription fictive. | Biologistes |
| Q02 | Une demande partagée ou deux demandes liées ? Quelle granularité pour une prescription partiellement sous-traitée ? | Comparer autorité d'écriture, identifiants placer/filler, codes locaux et relations `basedOn`. | Métier + architectes |
| Q03 | Qui fait autorité sur chaque ressource et chaque statut ? | A émet la demande ; B maîtrise ses résultats et son acceptation ; préciser les droits de modification. | Éditeurs + architectes |
| Q04 | REST, messaging ou autre contrat ? | Choisir un contrat complet par acteur, sans présenter les options comme interchangeables. | GT |
| Q05 | Comment transporter et conserver une correction ? | Conserver l'original, la version, le motif et la provenance ; tester événements tardifs et concurrence. | Métier + éditeurs |
| Q06 | Comment représenter prélèvement, préparation, transfert et aliquot ? | `parent` seulement pour une filiation biologique démontrée ; ne pas inférer une préparation absente. | Biologistes |
| Q07 | Quels codes de demande, de résultat, unités et interprétations sont validés ? | Revoir en priorité les index/anti-HBs et le code de conclusion syphilis ; ConceptMap après validation. | Référents terminologiques |
| Q08 | Quelles dépendances françaises et européennes ? | Matrice d'écart et versions figées avant tout héritage ; pas de dépendance FR Core automatique. | GT |
| Q09 | Quelle forme et quelle responsabilité pour la consolidation ? | Distinguer assemblage, validation biologique, signature et restitution documentaire. | Biologistes + éditeurs |
| Q10 | Quelles données d'identité et de contexte partager ? | Minimum utile, règles de rapprochement, gestion des conflits et politique d'accès documentées. | Métier + sécurité |
| Q11 | Quel périmètre initial de conformité ? | Nominal + refus + partiel en priorité ; correction à spécifier avant un usage opérationnel. | GT |
| Q12 | Catalogue, facturation, accréditation et cascade sont-ils inclus ? | Les traiter comme extensions de périmètre, pas comme exigences cachées. | GT |
| Q13 | Canonique, package, licence et circuit de publication sont-ils approuvés ? | Identité technique `hl7.fhir.fr.ilw` proposée ; métadonnées et licence héritée à confirmer avant publication officielle. | Mainteneurs Interop'Santé |

## Ordre de relecture recommandé

Lire le [cas](use-case.html) et les ambiguïtés, puis valider les [responsabilités](actors.html). Examiner ensuite le [modèle logique](logical-model.html) et les exemples. Arbitrer enfin le contrat d'échange, les profils et les tests de conformité. Une compilation réussie ne valide pas les décisions métier.
