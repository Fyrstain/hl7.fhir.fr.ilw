# ILW — circuit inter-laboratoires de biologie médicale

Conception FHIR R4 pour le GT Bio on FHIR. **Brouillon expérimental, pas un standard approuvé ni une solution de production.** Le cas de référence est une sous-traitance partielle de sérologie, adaptée du cas fictif du GT. Les documents privés ne sont pas publiés.

## Lire et relire

Commencer par `input/pagecontent/use-case.md`, `actors.md`, `logical-model.md`, `fhir-design.md`, `examples.md` et `decisions.md`. La matrice `docs/requirements-traceability.md` relie sources, exigences, artefacts et tests. `docs/validation-report.md` conserve l'historique initial ; `docs/eu-fr-conformance-report.md` le complète et les checks de la PR décrivent le commit courant.

## Construire depuis un clone propre

Prérequis de construction : Node.js 22, SUSHI 3.21.1, Java 21, Ruby/Jekyll 4.3.4, Graphviz et PlantUML. Python 3.11+ est nécessaire aux contrôles et à la maintenance des variantes, **pas à leur chargement par Publisher**. Voir `docs/build-clean-checkout.md` pour le correctif Windows.

```sh
npm install --global fsh-sushi@3.21.1
mkdir -p input/images
plantuml -charset UTF-8 -tsvg -o ../images input/images-source/*.puml
# Installer IG Publisher 3.0.9 et Jekyll comme dans la CI, puis :
java -Xmx4g -jar publisher.jar -ig ig.ini
python3 scripts/check_publisher_qa.py
python3 scripts/test_design.py
python3 scripts/check_example_reproducibility.py
```

Publisher appelle SUSHI. Les deux variantes JSON sont versionnées dans `input/examples` : pas de génération préalable cachée. Après modification du nominal, exécuter `sushi .`, puis `python3 scripts/derive_examples.py`, relire et committer les JSON actualisés. Les dossiers `fsh-generated`, `output`, `qa` et les SVG générés ne sont pas les sources à modifier.

Sous PowerShell, créer le dossier avec `New-Item -ItemType Directory -Force input/images` et utiliser `py` au lieu de `python3` selon l'installation. Le jar peut se trouver ailleurs : conserver son chemin réel dans la commande Publisher.

## Test complémentaire de validation EU / FR

Ce test nécessite en plus le **validateur HL7 autonome 7.0.9**, distinct du Publisher. Suivre `docs/validator-regression-test.md` pour l'installer dans `input-cache/validator_cli.jar` ou utiliser `VALIDATOR_JAR`, puis lancer `python3 scripts/test_profile_conformance.py` après le build. Le script contrôle l'empreinte du jar. La CI télécharge les deux outils explicitement.

Les URL `example.org` sont autorisées pour ces données fictives avec `-allow-example-urls true`, sans désactiver les invariants. Les tests de production doivent utiliser leurs espaces d'identifiants réels.

## Workflow et conformité : deux familles explicites

Les trois collections historiques sur base R4 contiennent 19, 6 et 15 ressources : nominal, refus et préliminaire. Elles ne revendiquent pas les profils EU/FR.

Dix profils ILW héritent de `hl7.fhir.eu.laboratory#2.1.0` et `hl7.fhir.eu.base#2.0.1`. Les profils Patient, Organization, Practitioner et PractitionerRole imposent aussi FR Core 2.2.0 via `structuredefinition-imposeProfile`. Le document `ilw-eu-document` est un exemple dédié de dix ressources, limité à un ratio sérologique et distinct de la collection de workflow. La Composition est en première entrée et référence le DiagnosticReport par l'extension européenne prévue ; toutes les ressources du document sont accessibles par ses références.

Les choix Task, deux ServiceRequest, consolidation et transport restent des propositions. La validation technique des profils ne vaut ni validation clinique des codes ni certification EHDS.

## Contrôles et CI

`ILW design QA` construit d'abord un clone propre sans générateur de variantes. Il vérifie ensuite les erreurs Publisher, les 18 tests de cohérence, la reproductibilité des JSON et l'articulation EU/FR. Le test négatif enlève `PI.use` d'un Patient : attendu valide pour EU seul, invalide pour ILW via FR Core imposé. Les journaux et OperationOutcome sont conservés, et une erreur d'outillage ne compte pas comme un rejet attendu.

Les rapports et le site sont dans l'artefact `ilw-design-qa`. La publication Pages reste réservée à `main`. Les warnings restent visibles ; toute suppression doit être ciblée et justifiée. Voir `docs/qa-eu-fr-warnings.md` pour leur revue. Le succès de la CI ne prouve pas l'interopérabilité entre deux SIL.

## Contribuer

Travailler sur une branche, relier les changements aux exigences et ouvrir une PR. Ne pas publier de mail, pièce jointe privée, identifiant national réel ou secret. Marquer source, proposition et décision datée du GT. Ne pas fusionner une proposition en prétendant un consensus absent.
