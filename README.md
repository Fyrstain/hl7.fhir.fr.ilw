# ILW — circuit inter-laboratoires de biologie médicale

Proposition de conception FHIR R4 pour le GT Bio on FHIR. **Brouillon expérimental, pas un standard approuvé ni une solution de production.** Le cas de référence est une sous-traitance partielle de sérologie, adaptée du cas fictif du GT. Les documents privés ne sont pas publiés.

## Lire et relire

Commencer par `input/pagecontent/use-case.md`, puis `actors.md`, `logical-model.md`, `fhir-design.md`, `examples.md` et `decisions.md`. La matrice `docs/requirements-traceability.md` relie sources, exigences, artefacts et tests. `docs/validation-report.md` décrit les preuves et limites de validation.

## Construire

Prérequis : Node.js 22, Python 3.11+, Java 21, Ruby/Jekyll, Graphviz et PlantUML. La CI documente les versions utilisées. Le template Interop'Santé du dépôt est conservé ; sa politique de publication et le canonique restent à confirmer par les mainteneurs.

```sh
npm install --global fsh-sushi@3.21.1
sushi .
python3 scripts/derive_examples.py
python3 scripts/test_design.py
mkdir -p input/images
plantuml -charset UTF-8 -tsvg -o ../images input/images-source/*.puml
# Installer IG Publisher 3.0.9 et Jekyll comme dans la CI, puis :
java -jar publisher.jar -ig ig.ini
python3 scripts/check_publisher_qa.py
```

SUSHI produit `fsh-generated/`. Le générateur produit les collections dérivées dans `input/examples/` (fichiers générés ignorés par Git). IG Publisher les charge au même titre que les exemples FSH. Les sources ne doivent pas être éditées dans les dossiers générés.

## Ce que couvre le démonstrateur

19 ressources dans la collection nominale : sous-traitance syphilis, témoin VIH interne, corrélation des demandes A/B, même échantillon ré-étiqueté, résultats B, consolidation et provenance. Deux variantes dérivées couvrent refus avant acceptation et résultats préliminaires. Le narratif garde le reste du cas (VHB, prélèvements urinaires/pharyngés) sans revendiquer des exemples exécutables pour ces parties.

Les Bundles sont de type `collection`, pas des transactions à poster sur un serveur. Les choix Task, deux ServiceRequest et consolidation sont des propositions explicites. Le code de conclusion syphilis et les ambiguïtés terminologiques restent à examiner.

## Contrôles et CI

`ILW design QA` construit et contrôle chaque push sur `init`/`main` et chaque PR vers `main`. Les rapports et le site sont conservés dans l'artefact `ilw-design-qa`. La publication GitHub Pages existante est réservée à `main` : cette branche de conception ne déclenche pas de publication officielle.

Un test de cohérence JSON n'est pas un validateur FHIR ; SUSHI n'est pas une validation métier ; une CI verte ne prouve pas l'interopérabilité entre deux SIL. Les warnings Publisher restent visibles. Toute suppression doit être ciblée et justifiée.

## Contribuer

Travailler sur une branche, relier chaque modification à une exigence et ouvrir une PR. Ne pas copier de courriel, pièce jointe privée, identifiant national, donnée patient réelle ou secret dans le dépôt. Marquer chaque ajout comme source, proposition ou décision du GT datée. Ne pas fusionner une proposition en prétendant un consensus absent.
