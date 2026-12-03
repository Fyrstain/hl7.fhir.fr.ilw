# Rapport de validation — initialisation

Date : 3 décembre 2026. Branche : `init`. PR de conception : #1, en brouillon. Une compilation ne vaut pas validation clinique ou approbation par le GT.

## Contrôles de source

Le cas fictif transmis par le GT a été lu intégralement, avec contrôle du contenu de la pièce jointe. Les informations du scénario ont été séparées des hypothèses ajoutées. Les identités et coordonnées de la source n'ont pas été réutilisées. Les décisions non actées ont été consignées dans l'IG.

## Première exécution — preuve conservée

Commit initial : `e7915a0174778b80784335dab89f39c7b9651d50`.
Run : [47123031442](https://github.com/Fyrstain/hl7.fhir.fr.ilw/actions/runs/47123031442).

| Contrôle | Résultat observé |
| --- | --- |
| SUSHI 3.21.1 | 0 erreur, 0 warning ; 1 modèle logique, 2 CodeSystems, 20 instances |
| Générateur | Collections dérivées de 6 et 15 ressources |
| Tests de cohérence | 18 réussis, dont 4 tests négatifs |
| PlantUML | 6 diagrammes générés |
| Publisher 3.0.9 | Site construit ; 2 erreurs QA, 151 warnings, 12 informations et 1 lien cassé |
| Contrôle bloquant | Échec attendu de la CI : les erreurs ne sont pas masquées |

## Corrections issues de cette exécution

Retrait des six anciens scripts de lancement à la racine ; fichier d'exclusions vide explicitement déclaré (aucun message supprimé) ; correction du lien package dans les pages localisées ; identifiant du modèle logique sans tirets pour les chemins d'éléments ; descriptions des ressources ; définitions des codes ; insertion des fragments de dépendances, compatibilité et propriété intellectuelle. Les dépendances de compilation sont figées sur les versions réellement utilisées. Les pipelines shell propagent désormais les erreurs malgré `tee`.

Les diagrammes ont été ouverts pour contrôle ; la séquence a été élargie pour éviter les retours à la ligne excessifs et le contexte a été réorganisé. La vue d'états précise que `Task.received` est une prise en charge pour évaluation, pas un accusé technique. La revue du rendu corrigé et le résultat du nouveau build doivent être associés au commit correspondant dans les checks et le bilan de PR.

## Warnings conservés et revue

Les trois scripts Python de génération/test restent dans `scripts/`, pour la reproductibilité et les contrôles CI ; l'avertissement de sécurité Publisher reste visible et leur exécution doit être précédée d'une revue. Les deux catalogues locaux sont exclusivement illustratifs et n'ont pas d'OID national attribué : aucun identifiant officiel n'est inventé pour faire disparaître un warning. Les messages expérimentaux sont cohérents avec le statut de la contribution.

## Limites

Le contexte local ne dispose pas d'accès réseau pour installer SUSHI/Publisher ; les preuves d'exécution viennent de GitHub Actions et les artefacts ont été récupérés pour inspection. Les tests de cohérence ne remplacent pas un validateur FHIR.

Restent non validés : approbation métier du GT ; validation terminologique indépendante ; conformité IHE ILW/extension française champ par champ ; héritage des profils européens ; transport distribué ; sécurité de production ; stratégie de correction/versionnement ; publication officielle. Le jeu ne représente pas tout le dossier clinique source.
