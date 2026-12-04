# Rapport de validation — initialisation

Date : 3 décembre 2026. Branche : `init`. PR de conception : #1, en brouillon. Une compilation ne vaut pas validation clinique ou approbation par le GT.

## Résultat technique vérifié

La chaîne complète est passée sur le commit `c5a34eeccd102b308d95a52dd3b0361d5a95601a` : **SUSHI sans erreur ni warning ; 18 tests réussis ; 6 SVG générés ; IG Publisher à 0 erreur, 0 lien cassé et 3 warnings documentés, sans aucune suppression.** Le rapport contient également 12 messages d'information.

Preuve : [run 47126233453](https://github.com/Fyrstain/hl7.fhir.fr.ilw/actions/runs/47126233453), artefact `ilw-design-qa` (identifiant `15732721032`, SHA-256 `b45007c0f8d6a2c0ffdab1a12ac901d5c30c9725d2af0c693693d25b5d773742`). Les résultats des commits suivants sont disponibles dans les checks associés et le bilan de la PR ; ne pas leur attribuer implicitement le résultat d'un autre commit.

## Contrôles de source

Le cas fictif transmis par le GT a été lu intégralement, avec contrôle du contenu de la pièce jointe. Les informations du scénario ont été séparées des hypothèses ajoutées. Les identités et coordonnées de la source n'ont pas été réutilisées. Les décisions non actées ont été consignées dans l'IG.

## Historique des exécutions

| Commit / run | SUSHI | Tests | Publisher / liens |
| --- | --- | --- | --- |
| `e7915a0` / [47123031442](https://github.com/Fyrstain/hl7.fhir.fr.ilw/actions/runs/47123031442) | 0 erreur, 0 warning | 18 réussis | 2 erreurs, 151 warnings, 12 informations ; 1 lien cassé |
| `e775827` / [47124744719](https://github.com/Fyrstain/hl7.fhir.fr.ilw/actions/runs/47124744719) | 0 erreur, 0 warning | 18 réussis | 5 erreurs, 3 warnings, 12 informations ; 1 lien cassé |
| `c5a34ee` / [47126233453](https://github.com/Fyrstain/hl7.fhir.fr.ilw/actions/runs/47126233453) | 0 erreur, 0 warning | 18 réussis | 0 erreur, 3 warnings, 12 informations ; 0 lien cassé |

Chaque run a généré les trois collections (19, 6 et 15 ressources), les six SVG et le site HTML. Les contrôles QA ont correctement bloqué les deux premiers runs ; ils n'ont pas été déclarés validés. Les quatre tests négatifs font partie des 18 contrôles.

## Corrections issues de la QA

Retrait des six anciens scripts de lancement à la racine ; fichier d'exclusions sans règle mais avec l'en-tête requis par Publisher ; lien du package corrigé pour les pages localisées ; identifiant du modèle logique sans tirets pour les chemins d'éléments ; descriptions des ressources ; définitions des codes ; insertion des fragments de dépendances, compatibilité et propriété intellectuelle. Les dépendances de compilation sont figées sur les versions réellement utilisées. Les pipelines shell propagent les erreurs malgré `tee`.

Le code ISO FR est conservé sans forcer un libellé de juridiction. Le code de langue `fr`, présent dans les traductions du template, remplace `fr-FR`, qui provoquait des libellés de navigation vides et un onglet absent dans le dictionnaire du modèle.

## Revue visuelle et cohérence

Les six SVG ont été ouverts pour contrôle. La séquence a été élargie et le contexte réorganisé. La vue d'états précise que `Task.received` est une prise en charge pour évaluation, pas un accusé technique.

Les pages d'accueil, de cas d'usage, de modèle logique et d'exemples ont été rendues localement avec Chromium en mémoire, sans accès réseau ; styles et images provenaient des artefacts téléchargés. La surcharge CSS corrige le flottement des images du template, reste limitée aux images `ilw-*` et conserve la feuille Interop'Santé. Les interactions JavaScript et les tests entre SIL ne sont pas couverts par cette revue visuelle.

La relecture croisée a aligné la branche de refus des schémas avec ILW-02 : refus avant transfert physique, sans identifiant B du tube. Le diagramme d'activité ne termine plus l'ensemble du processus de A lors d'un refus de B ; les examens internes se poursuivent.

## Warnings conservés et revue

Les trois scripts Python de génération/test restent dans `scripts/`, pour la reproductibilité et les contrôles CI ; l'avertissement de sécurité Publisher reste visible et leur exécution doit être précédée d'une revue. Les deux catalogues locaux sont exclusivement illustratifs et n'ont pas d'OID national attribué : aucun identifiant officiel n'est inventé pour faire disparaître un warning. Les messages expérimentaux sont cohérents avec le statut de la contribution.

## Checklist de cette livraison

- [x] Cas source analysé et hypothèses distinguées.
- [x] Exemples synthétiques et traçabilité exigences / artefacts / tests fournies.
- [x] Compilation FSH et contrôles négatifs exécutés.
- [x] Génération du site et validation Publisher exécutées sur un commit identifié.
- [x] Erreurs et liens cassés corrigés ; warnings restants examinés, non supprimés.
- [x] Sources de schémas conservées et rendus inspectés.
- [ ] Approbation métier des cardinalités et responsabilités par le GT.
- [ ] Validation terminologique indépendante des correspondances cliniques.
- [ ] Contrat de transport et tests distribués entre SIL.
- [ ] Approbation des métadonnées et publication officielle.

## Limites

Le contexte local ne dispose pas d'accès réseau pour installer SUSHI/Publisher ; les preuves d'exécution viennent de GitHub Actions et les artefacts ont été récupérés pour inspection. Les tests de cohérence ne remplacent pas un validateur FHIR.

Restent non validés : approbation métier du GT ; validation terminologique indépendante ; conformité IHE ILW/extension française champ par champ ; héritage des profils européens ; transport distribué ; sécurité de production ; stratégie de correction/versionnement ; publication officielle. Le jeu ne représente pas tout le dossier clinique source.
