# Schémas de conception

Ces vues sont complémentaires. Elles illustrent une proposition de conception, pas des transactions déjà approuvées par le GT. Les sources PlantUML sont versionnées dans `input/images-source/` ; la CI génère les SVG utilisés ici.

## Contexte et responsabilités

![Acteurs et séparation des flux physiques et informationnels](ilw-context.svg)

Le site préleveur, le plateau associé et le rôle de consolidateur sont distingués fonctionnellement, même lorsqu'ils appartiennent à une même organisation. Les traits pleins décrivent une action ou un circuit physique ; les pointillés représentent l'information échangée. Aucun serveur central n'est imposé.

## Séquence du cas de référence

![Séquence métier du nominal ILW-01 et du refus ILW-02](ilw-sequence.svg)

Les heures 09:45, 10:00, 18:00 et 18:30 viennent du scénario source. Le protocole de transmission, l'acceptation explicite et le refus sont des éléments proposés. La branche ILW-02 intervient avant le transfert physique, conformément à sa collection d'exemples : aucun identifiant B du tube ni horodatage de réception B n'y est créé.

## Activité et décisions

![Activité proposée du circuit de sous-traitance](ilw-activity.svg)

La vue distingue les examens internes de la sous-traitance. Un refus de B ne termine pas le travail interne de A. La branche de refus rejoint donc le processus général ; A conserve ses résultats internes et décide de la suite de la demande externe. Le contrôle d'un tube non conforme après réception constitue une autre variante, non représentée ici.

## Cycle de vie de l'exécution

![États proposés pour la Task](ilw-states.svg)

`Task.received` signifie que B prend la tâche pour évaluer la demande ; ce n'est pas un simple accusé de réception technique. La réception du tube reste un autre événement, représenté ici par `Specimen.receivedTime`. Les autres cycles de vie restent décrits dans [Processus et états](workflow.html).

## Modèle métier

![Concepts et relations du modèle logique](ilw-logical.svg)

Les cardinalités sont proposées pour la discussion. Le [modèle logique publié](StructureDefinition-FrIlwReferral.html) et sa définition FSH constituent le détail des éléments ; le schéma est une vue d'ensemble.

## Graphe FHIR candidat

![Ressources et références du démonstrateur FHIR R4](ilw-fhir.svg)

La vue met en évidence les deux demandes liées, le suivi par Task et la provenance de consolidation. Elle ne prétend pas afficher toutes les références communes (subject, performer, organisations). Les choix représentés et leurs alternatives sont explicités dans [Modélisation FHIR](fhir-design.html).
