# Validation et critères de relecture

La validation est organisée en niveaux indépendants. Une réussite technique ne vaut ni validation clinique, ni conformité à un profil ILW existant, ni approbation par le GT.

## Contrôles automatisés fournis

| Niveau | Contrôle | Preuve attendue |
| --- | --- | --- |
| Sources | Ancien template retiré, pages et liens de navigation renseignés | Revue du diff et test structurel |
| Compilation | FSH compilé avec SUSHI, version figée | Log SUSHI sans erreur |
| Cohérence des exemples | Références résolubles, identifiants, temps, attribution et états | `qa/design-tests.json` |
| Tests négatifs | Rejet d'une référence brisée, d'une attribution erronée ou d'une filiation fictive | Tests de mutations dans le même rapport |
| Schémas | PlantUML compilé en SVG | Fichiers dans `input/images` ; contrôle visuel distinct |
| Publication | IG Publisher construit le guide et valide les ressources | `output/qa.json`, `output/qa.html`, log Publisher |
| Qualité finale | Aucun error/fatal dans le rapport Publisher | Étape `scripts/check_publisher_qa.py` ; warnings conservés pour revue |

Les tests locaux de cohérence ne sont pas un substitut au validateur FHIR. Aucun serveur partenaire n'est lancé : idempotence, concurrence, autorisation et pertes réseau ne sont pas déclarées testées.

## Checklist de livraison de la conception

- [ ] Le cas source et ses ambiguïtés ont été relus par un biologiste.
- [ ] Chaque exigence est reliée à sa source, son modèle et son contrôle dans `docs/requirements-traceability.md`.
- [ ] Les identités et coordonnées d'illustration de la source ne sont pas publiées.
- [ ] Le modèle logique et les cardinalités ont été validés par le GT.
- [ ] Le découpage A/B, l'autorité d'écriture et le contrat de transport sont arbitrés.
- [ ] Les jeux exécutables nominal, refus et préliminaire passent les tests de cohérence.
- [ ] SUSHI compile sans erreur avec les versions documentées.
- [ ] Le site complet est construit et les erreurs Publisher sont nulles.
- [ ] Chaque warning restant a été examiné, sans suppression globale.
- [ ] Schémas, tableaux, liens et pages d'artefacts ont fait l'objet d'une revue visuelle.
- [ ] Une revue terminologique a confirmé les codes, méthodes, unités et interprétations.
- [ ] Le contenu reste marqué expérimental tant que les arbitrages ne sont pas approuvés.

Cette checklist reste volontairement non cochée dans la spécification : l'état réel et les preuves d'une exécution doivent être datés dans `docs/validation-report.md` et dans les checks de la PR. Un contrôle non exécuté doit être indiqué comme tel, jamais assimilé à une réussite.

## Avant un pilote opérationnel

Spécifier et tester au minimum la correction d'un résultat, les événements hors ordre, l'annulation concurrente, le rejeu, la résolution d'identité, les règles de minimisation, les contrôles d'accès, l'audit, la réconciliation et les modes dégradés. Les exigences de disponibilité, de délai et de responsabilité nécessitent un accord des partenaires. Les exemples de cette contribution ne suffisent pas à autoriser une mise en production.
