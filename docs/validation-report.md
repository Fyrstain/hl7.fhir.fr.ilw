# Rapport de validation — initialisation

Date de préparation : 3 décembre 2026. Branche cible : `init`. Ce rapport distingue les contrôles implémentés de leurs résultats.

## Réalisé lors de la conception

Le cas fictif transmis par le GT a été lu intégralement, avec contrôle du contenu de la pièce jointe. Les informations du scénario ont été séparées des hypothèses ajoutées. Les identités et coordonnées de la source n'ont pas été réutilisées. Les décisions non actées ont été consignées dans l'IG.

## Exécution technique

Le contexte local de préparation ne permet pas de résoudre les hôtes externes nécessaires à l'installation de SUSHI et IG Publisher. Aucun succès de compilation locale ni de validation FHIR complète n'est donc revendiqué ici.

La CI `ILW design QA` exécute SUSHI, les tests de cohérence, PlantUML puis IG Publisher. Ses logs et artefacts sont les preuves de l'exécution effective du commit concerné. Le résultat réel doit être lu dans les checks de la PR ; une étape absente, annulée ou bloquée n'est pas un succès.

## Non validé par cette contribution

Revue et approbation métier du GT ; validation terminologique indépendante ; conformité IHE ILW/extension française champ par champ ; héritage des profils européens ; transport distribué ; sécurité de production ; stratégie de correction/versionnement ; publication officielle. Ces points restent ouverts même si la CI technique réussit.

## Reproduction et revue

Les commandes se trouvent dans le README. Examiner `qa/design-tests.json`, `output/qa.json`, `output/qa.html` et les logs. Examiner ensuite visuellement le site généré et les SVG. Ne pas cocher une revue visuelle sur la seule présence des fichiers.
