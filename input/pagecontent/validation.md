# Validation et critères de relecture

La validation comporte plusieurs niveaux indépendants. La conformité d'un exemple à ses profils ne prouve ni l'exactitude clinique, ni la conformité du workflow complet à IHE ILW, ni l'approbation du GT.

## Contrôles automatisés

| Niveau | Contrôle | Preuve attendue |
| --- | --- | --- |
| Clone propre | Les deux variantes JSON sont versionnées ; Publisher est lancé avant toute dérivation | Étapes clean checkout et build de la CI |
| Compilation | SUSHI 3.21.1, dépendances figées | Journal sans erreur |
| Cohérence du workflow | 18 contrôles de références, identifiants, temps, attribution et états, dont quatre mutations | `qa/design-tests.json` |
| Reproductibilité | Comparaison sémantique des deux JSON versionnés avec leur régénération | `scripts/check_example_reproducibility.py` |
| Héritage | Dix parents européens effectifs et quatre références FR Core imposées | `scripts/test_profile_conformance.py` |
| Validation EU/FR positive | Ressources du document validées contre leurs profils ILW | Rapports Publisher et patient positif du test ciblé |
| Validation FR Core négative | Un Patient sans `identifier:PI.use` passe EU seul, mais doit échouer contre ILW via imposeProfile | Journaux et OperationOutcome dans `qa/profile-validation/` |
| Schémas | Six sources PlantUML rendues en SVG | `input/images` ; revue visuelle distincte |
| Guide | Construction et validation complètes ; erreurs et liens cassés nuls | `output/qa.json`, `output/qa.html`, journal Publisher |

Le test de validation supplémentaire enlève les déclarations `meta.profile` du Patient avant de l'évaluer. Il ne peut donc pas réussir artificiellement parce que le mutant déclare lui-même FR Core. Une panne du validateur ou l'absence de rapport ne compte pas comme un rejet attendu.

Les collections de workflow restent validées sur la base R4 ; elles ne sont pas déclarées conformes aux nouveaux profils. Le document dédié valide la famille EU/FR, mais ne couvre qu'un extrait de résultat. Les corrections, l'idempotence, la concurrence et les échanges entre deux SIL ne sont pas déclarés testés.

## Checklist de relecture

- [ ] Cas source et ambiguïtés relus par un biologiste.
- [ ] Exigences reliées aux modèles, exemples et contrôles.
- [ ] Aucune donnée privée ou identité nationale inventée publiée.
- [ ] Cardinalités, responsabilités et autorité d'écriture validées par le GT.
- [ ] Build depuis un clone propre et reproductibilité des entrées vérifiés.
- [ ] Compilation, tests de cohérence et tests EU/FR exécutés sur le commit livré.
- [ ] Guide construit sans erreur ni lien cassé ; warnings examinés sans suppression globale.
- [ ] Rendu des pages, artefacts et schémas relu.
- [ ] Mappings terminologiques, méthodes et unités validés indépendamment.
- [ ] Transport, corrections et versionnement spécifiés avant un pilote.

L'état daté est consigné dans les rapports du dépôt et les checks de la PR, pas déduit de cette checklist générique. `docs/eu-fr-conformance-report.md` complète l'historique initial. Un contrôle non exécuté ne doit jamais être annoncé réussi.

## Avant un pilote opérationnel

Tester avec les partenaires la correction, les événements hors ordre, l'annulation concurrente, le rejeu, la résolution d'identité, la minimisation, les contrôles d'accès, l'audit et les modes dégradés. Les exemples et profils expérimentaux ne suffisent pas à autoriser une mise en production ni à revendiquer une certification EHDS.
