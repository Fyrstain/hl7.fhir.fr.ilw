# Revue des messages du profilage EU / FR

## Première construction complète des profils

Le run `47368870915`, commit `00eeef520f27d2a61b51be401e572021fc94c08b`, a construit l'IG avec les dix profils et le document : **0 erreur, 0 lien cassé, 15 avertissements, 47 informations, aucune suppression**. Les 18 tests de cohérence et la reproductibilité des JSON ont réussi. L'étape de régression indépendante a échoué car la CLI refusait les URL fictives `example.org` par défaut, pas parce que le document échouait à la validation Publisher.

L'OperationOutcome du mutant a également signalé exactement la contrainte attendue : `Patient.identifier:PI.use: minimum required = 1`, contexte FR Core Patient 2.2.0. Le script a néanmoins refusé de compter cette exécution comme réussie, car le témoin positif comportait encore une erreur d'URL. Le correctif ajoute le mode explicite `-allow-example-urls true` pour les trois données fictives, sans supprimer les invariants ni masquer les erreurs.

## Analyse des avertissements

| Famille | Nombre dans ce premier rapport | Traitement |
| --- | --- | --- |
| Scripts Python présents dans le dépôt | 1 | Conservé ; scripts de tests et de génération lisibles et exécutés explicitement par la CI, pas par Publisher. |
| OID des catalogues de démonstration | 2 | Conservés ; aucun OID officiel fictif ajouté. |
| Édition SNOMED CT non figée | 1 | À arbitrer pour la portée terminologique française ; les dépendances introduisent des bindings SNOMED. Aucun code SNOMED inventé dans le nouveau document. |
| Cibles Composition R4 et rétroportée R5 toutes deux compatibles | 1 | Hérité du contexte cross-version ; la référence ILW est explicitement resserrée, pas transformée en alternative européenne/française. |
| Versions multiples de canoniques dans les dépendances | 9 | Conflits potentiels de résolution entre packages terminologiques/extensions transitifs ; versions retenues visibles dans QA. À stabiliser avant publication normative. |
| DiagnosticReport non accessible depuis Composition | 1 | Corrigé par l'extension européenne `composition-diagnosticReportReference`, sans ajouter un résultat fictif à la section. Un contrôle de parcours du graphe est ajouté. |

Le nombre final du commit courant est celui de `output/qa.json` et du corps de la PR. Ce document conserve la preuve de la première construction et la justification des corrections, pas un compteur supposé du prochain run.

## Portée

Zéro erreur ne signifie pas zéro avertissement, ni conformité réglementaire globale. Les incompatibilités éventuelles des dépendances sur d'autres données doivent faire l'objet d'exemples et de tests supplémentaires. Les avertissements ne sont pas supprimés globalement pour obtenir une CI verte.
