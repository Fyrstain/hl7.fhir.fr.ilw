# Périmètre et concepts

## Périmètre de la conception initiale

Le périmètre est le circuit inter-organisations d'une sous-traitance d'examens de biologie médicale. Il commence lorsque le laboratoire demandeur identifie un examen à confier à un laboratoire tiers et se termine lorsque les résultats reçus sont réconciliés et intégrés dans sa restitution, ou lorsqu'une exception est clôturée explicitement.

Le circuit physique et le circuit informatique sont distingués : recevoir un tube n'est pas accepter une demande ; acquitter techniquement un échange n'est pas valider un échantillon ; recevoir un résultat n'est pas encore le consolider.

| Inclus dans cette version | Hors périmètre initial |
| --- | --- |
| Sous-traitance partielle d'un dossier | Prescription électronique nationale complète |
| Identification et corrélation des demandes A/B | Qualification de l'INS et rapprochement national d'identité |
| Échantillon, contenant, ré-étiquetage et filiation éventuelle | Pilotage des automates et middleware analytique |
| Acceptation/refus, avancement et retour des résultats | Gestion exhaustive du transport et de la chaîne du froid |
| Origine, validation biologique et consolidation | Facturation, remboursement, couverture et nomenclature tarifaire |
| Erreurs, doublons, corrections et sécurité des échanges | Algorithme médical de dépistage et conseil clinique |
| Analyse de l'articulation avec IHE ILW/LTW | Déclaration de conformité IHE ou EHDS |

La sous-traitance en cascade, les examens réflexes et les ajouts après prélèvement sont décrits comme extensions du périmètre, pas comme exigences déjà approuvées.

## Vocabulaire métier

| Terme | Sens retenu pour la discussion |
| --- | --- |
| Dossier de laboratoire | Regroupement local des informations administratives, demandes, échantillons et résultats. Il n'est pas assimilé à une unique ressource FHIR. |
| Prescription | Demande clinique émanant d'un prescripteur. Elle peut être absente du cas initial. |
| Demande d'examen | Intention de réaliser un examen pour un sujet, avec contexte et identifiants. |
| Demande sous-traitée | Demande adressée à une autre organisation pour réalisation de tout ou partie des examens. |
| Examen / résultat élémentaire | Un examen commandé peut produire plusieurs résultats (détection, ratio, interprétation). Leurs codes ne sont pas interchangeables. |
| Échantillon | Matériel biologique prélevé ou dérivé, identifié indépendamment du contenant et du dossier. |
| Contenant | Tube, pot ou autre objet contenant l'échantillon ; son étiquette peut être remplacée. |
| Aliquot / dérivé | Échantillon issu d'un autre échantillon. Une nouvelle étiquette seule ne crée pas cette filiation. |
| Compte rendu du sous-traitant | Ensemble des résultats validés et contextualisés sous la responsabilité du laboratoire exécutant. |
| Consolidation | Rattachement des résultats externes au dossier demandeur avec maintien de leur origine ; elle n'implique pas que le demandeur ait réalisé l'analyse. |
| Accusé technique / acceptation métier | Le premier concerne la réception ou le traitement informatique ; la seconde engage la prise en charge d'une activité. |

## Règles de lecture

Les cardinalités du modèle logique expriment des besoins proposés pour ce cas, et non les obligations générales de FHIR. Un élément requis dans un état final peut être absent au début du processus. Les exemples et transitions ne sont pas des recommandations médicales.

Les termes DOIT/SHALL ne sont pas employés pour transformer une hypothèse non arbitrée en obligation normative. Les contrôles automatisés vérifient le démonstrateur et les règles explicitement annoncées, pas un standard ILW FHIR déjà publié.
