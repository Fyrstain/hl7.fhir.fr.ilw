# Compilation depuis un clone propre

## Incident corrigé

Le Publisher référençait `Bundle/ilw-case02-rejected` et `Bundle/ilw-case04-preliminary`, mais leurs fichiers sources n'étaient pas versionnés. La CI les créait avec `scripts/derive_examples.py` avant de lancer Publisher : son succès ne démontrait donc pas qu'un lancement direct fonctionnait sur un clone propre.

Les deux JSON sont désormais des entrées versionnées dans `input/examples`. Les chemins de ressources sont explicites dans `sushi-config.yaml`. SUSHI et Publisher peuvent les charger sans exécuter le générateur. La CI lance maintenant Publisher avant toute dérivation et vérifie ensuite la reproductibilité sémantique des deux fichiers sans les laisser modifiés.

## Windows / PowerShell

Après récupération de la branche `init`, utiliser Java 21, SUSHI 3.21.1 et Jekyll 4.3.4, puis relancer la même commande Publisher que précédemment. Aucun `py scripts/derive_examples.py` n'est nécessaire pour trouver les Bundles.

Pour le rendu des diagrammes avec PlantUML installé :

```powershell
plantuml -charset UTF-8 -tsvg -o ../images input/images-source/*.puml
# Adapter uniquement le chemin du jar à son installation :
java -Xmx4g -jar C:\outils\publisher.jar -ig ig.ini
```

La ligne `DocumentStructure ... example-composition` est émise lors du chargement d'un exemple du package de base R4 ; elle est distincte de l'exception fatale sur le Bundle manquant. Ne pas modifier le modèle logique ILW ou le cache R4 pour traiter cette exception. Les erreurs finales sont à examiner dans `output/qa.html`.

## Maintenance des variantes

Après modification du scénario nominal :

```text
sushi .
python scripts/derive_examples.py
python scripts/test_design.py
```

Relire et committer les JSON modifiés. Ne pas confondre ces collections de workflow, validées sur la base R4, avec des documents conformes aux profils européens.

Le contrôle automatisé sur clone propre s'exécute sous Linux. Il ne constitue pas un essai d'installation des outils sur le poste Windows de l'utilisateur.
