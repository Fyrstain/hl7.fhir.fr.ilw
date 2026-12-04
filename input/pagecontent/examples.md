# Exemples et couverture

Tous les exemples sont **synthétiques, expérimentaux et sans usage clinique**. Deux familles sont distinguées : collections de workflow sur la base R4 et document de conformité aux profils ILW hérités d'Europe, avec validation FR Core des acteurs.

## Collections de workflow : base R4

Ces trois collections restent volontairement des illustrations métier. Elles ne déclarent pas les nouveaux profils ILW EU/FR et ne doivent pas être présentées comme des documents européens.

| Scénario | Taille | Contenu et limite |
| --- | --- | --- |
| [ILW-01 nominal](Bundle-ilw-case01-final.html) | 19 ressources | Demandes A/B, sous-traitance syphilis, témoin VIH interne, résultats et consolidation A. |
| [ILW-02 refus](Bundle-ilw-case02-rejected.html) | 6 ressources | Refus avant acceptation, sans résultats, réception physique ou identifiant d'échantillon attribué par B. |
| [ILW-04 préliminaire](Bundle-ilw-case04-preliminary.html) | 15 ressources | Task en cours, demande active, compte rendu et détection préliminaires ; ni ratio, ni conclusion finale, ni consolidation anticipée. |

Dans le nominal, deux échantillons distincts servent aux analyses internes et à la sous-traitance. L'échantillon externe conserve ses identifiants A/B sans `parent`. Le rapport consolidé réutilise les Observations B sans en changer le producteur ; Provenance identifie le rapport source. Un Task terminé chez B n'est pas un accusé de consolidation par A.

Le cas fictif fourni donne les valeurs VIH négatif/index 0,18 et les résultats de syphilis négatifs/ratio 0,04. **Les heures 17:00, 19:00 et 20:00 sont ajoutées au démonstrateur**, pas issues de la source. Le fuseau `+02:00` est une hypothèse explicite pour la date du scénario. `DiagnosticReport.issued` indique la mise à disposition, pas une signature biologique.

Le refus et le résultat préliminaire sont des variantes proposées, non des recommandations cliniques. Leur politique d'usage doit être validée par les biologistes.

## Document de conformité ILW EU/FR

Le [document `ilw-eu-document`](Bundle-ilw-eu-document.html) utilise le profil [FrIlwDocument](StructureDefinition-fr-ilw-document.html), dérivé du Bundle européen de laboratoire. Ses dix ressources sont : une Composition, un DiagnosticReport, un Patient, deux Organization, un Practitioner, un PractitionerRole, un Specimen, un ServiceRequest et une Observation.

La Composition est la première entrée ; son identifiant et son type correspondent au DiagnosticReport. Le lien du DiagnosticReport vers la Composition est présent. Les références cliniques pointent vers des profils ILW, et les quatre profils d'acteurs imposent en plus leurs profils FR Core.

Le résultat est limité au **ratio sérologique de démonstration à 0,04**. Il ne s'agit pas de la conversion exhaustive de la collection nominale, de la conclusion clinique complète ni d'une preuve de gestion des corrections. Le contenant n'est pas projeté ; les exigences européennes relatives au Device devront être remplies pour l'inclure.

La date de naissance inconnue est représentée explicitement par une extension `data-absent-reason`. L'identifiant patient est local et de type `PI`, avec `use`. Aucun INS, RPPS, FINESS, lieu de naissance ou contact réel n'est fabriqué.

## Limites assumées

Le VHB, les recherches urinaires/pharyngées, le transfert d'urine, le scan du questionnaire et la facturation restent dans le narratif sans exemples exhaustifs. Les corrections, annulations, filiations et cascades ne sont pas annoncées comme testées entre SIL. Les trois collections ne sont pas devenues conformes à EU/FR par le seul ajout de dépendances.

Un Bundle `collection` ne possède pas d'instructions `entry.request` : **ne pas l'envoyer comme une transaction**. Un Bundle `document` est un document clinique ; son type ne définit pas à lui seul un protocole de transport.

## Construction depuis un clone propre

Les JSON des variantes refus et préliminaire sont maintenant **versionnés dans `input/examples`**, et Publisher les trouve sans lancer Python. Le générateur reste disponible pour leur maintenance : après modification du nominal, les régénérer et committer leurs changements. La CI construit d'abord le clone propre, puis compare les fichiers versionnés à leur régénération, en restaurant les entrées après contrôle.

Le nouveau document et ses profils sont écrits en FSH et compilés par SUSHI, automatiquement appelé par Publisher. Les instructions Windows et le diagnostic du Bundle manquant sont dans `docs/build-clean-checkout.md` du dépôt.
