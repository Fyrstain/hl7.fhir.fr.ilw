# Rapport de validation — initialisation

Date : 3 décembre 2026. Branche : `init`. PR de conception : #1, en brouillon. Une compilation ne vaut pas validation clinique ou approbation par le GT.

## Contrôles de source

Le cas fictif transmis par le GT a été lu intégralement, avec contrôle du contenu de la pièce jointe. Les informations du scénario ont été séparées des hypothèses ajoutées. Les identités et coordonnées de la source n'ont pas été réutilisées. Les décisions non actées ont été consignées dans l'IG.

## Exécutions et preuves

| Commit / run | SUSHI | Tests | Publisher / liens |
| --- | --- | --- | --- |
| `e7915a0` / [47123031442](https://github.com/Fyrstain/hl7.fhir.fr.ilw/actions/runs/47123031442) | 0 erreur, 0 warning | 18 réussis | 2 erreurs, 151 warnings, 12 informations ; 1 lien cassé |
| `e775827` / [47124744719](https://github.com/Fyrstain/hl7.fhir.fr.ilw/actions/runs/47124744719) | 0 erreur, 0 warning | 18 réussis | 5 erreurs, 3 warnings, 12 informations ; 1 lien cassé |

Chaque run a généré les trois collections (19, 6 et 15 ressources), les six SVG et le site HTML. Les contrôles QA ont correctement bloqué la CI : les résultats en échec ne sont pas déclarés validés. Les quatre tests négatifs font partie des 18 contrôles.

Les résultats du commit final doivent être lus dans les checks associés et le bilan de la PR #1 ; ce tableau est l'historique des corrections, pas une déclaration de succès anticipée.

## Corrections issues de la QA

Retrait des six anciens scripts de lancement à la racine ; fichier d'exclusions sans aucune règle mais avec l'en-tête désormais requis par Publisher ; lien du package corrigé pour les pages localisées ; identifiant du modèle logique sans tirets pour les chemins d'éléments ; descriptions des ressources ; définitions des codes ; insertion des fragments de dépendances, compatibilité et propriété intellectuelle. Les dépendances de compilation sont figées sur les versions réellement utilisées. Les pipelines shell propagent les erreurs malgré `tee`.

La seconde exécution a fait apparaître des contrôles de libellé de juridiction en français : le code ISO FR est conservé sans forcer un libellé. Le code de langue `fr`, présent dans les traductions du template, remplace `fr-FR`, qui provoquait des libellés de navigation vides et un onglet absent dans le dictionnaire du modèle.

## Revue visuelle

Les six SVG ont été ouverts pour contrôle. La séquence a été élargie pour éviter les retours à la ligne excessifs et le contexte a été réorganisé. La vue d'états précise que `Task.received` est une prise en charge pour évaluation, pas un accusé technique.

Les pages d'accueil, de cas d'usage, de modèle logique et d'exemples ont été rendues localement avec Chromium en mémoire, sans accès réseau ; styles et images provenaient des artefacts téléchargés. Cette revue a révélé le flottement des images du template, qui plaçait certains titres à côté des schémas. La surcharge CSS est limitée aux images `ilw-*`, conserve la feuille Interop'Santé et impose un rendu non flottant adapté à la largeur disponible. Les interactions JavaScript et les tests entre SIL ne sont pas couverts par cette revue visuelle.

## Warnings conservés et revue

Les trois scripts Python de génération/test restent dans `scripts/`, pour la reproductibilité et les contrôles CI ; l'avertissement de sécurité Publisher reste visible et leur exécution doit être précédée d'une revue. Les deux catalogues locaux sont exclusivement illustratifs et n'ont pas d'OID national attribué : aucun identifiant officiel n'est inventé pour faire disparaître un warning. Les messages expérimentaux sont cohérents avec le statut de la contribution.

## Limites

Le contexte local ne dispose pas d'accès réseau pour installer SUSHI/Publisher ; les preuves d'exécution viennent de GitHub Actions et les artefacts ont été récupérés pour inspection. Les tests de cohérence ne remplacent pas un validateur FHIR.

Restent non validés : approbation métier du GT ; validation terminologique indépendante ; conformité IHE ILW/extension française champ par champ ; héritage des profils européens ; transport distribué ; sécurité de production ; stratégie de correction/versionnement ; publication officielle. Le jeu ne représente pas tout le dossier clinique source.
