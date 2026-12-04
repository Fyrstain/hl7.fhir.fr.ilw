# Acteurs et responsabilités

![Acteurs et séparation des flux physiques et informatiques](ilw-context.svg)

Les rôles sont fonctionnels. Ils ne prescrivent ni serveur central, ni fournisseur, ni architecture Hospital On FHIR. Une organisation peut assurer plusieurs rôles ; un rôle peut être réparti sur plusieurs systèmes.

| Acteur | Responsabilité | Informations dont il est la source |
| --- | --- | --- |
| Patient | Se présente et fournit le contexte nécessaire au dépistage | Informations déclaratives ; le patient n'est pas un prescripteur inventé |
| Site préleveur du laboratoire A | Enregistre le dossier, prélève et étiquette | Identité locale, demandes, dates de prélèvement, identifiants initiaux |
| Plateau associé à A | Réalise les examens internes, prépare et route les échantillons | Résultats internes et événements de préparation |
| Laboratoire demandeur A | Adresse la demande sous-traitée, rapproche les retours, consolide | Identifiant demandeur et état de consolidation |
| Laboratoire sous-traitant B | Accepte/refuse, identifie à réception, réalise et valide | Identifiants exécutant, réception, résultats et compte rendu externe |
| Biologiste validateur | Assure la validation biologique dans son organisation | Validation et identité professionnelle du responsable |
| Transporteur | Achemine les contenants selon les modalités convenues | Événements de transport, lorsqu'ils sont disponibles et dans le périmètre |
| Professionnel destinataire | Reçoit les résultats selon les droits et modalités applicables | Ce rôle n'est pas automatiquement celui de prescripteur |

## Répartition des responsabilités proposée

A est responsable de la correspondance entre sa demande et le résultat qu'il consolide. B reste identifié comme producteur des résultats qu'il réalise. Une copie dans le système de A ne réattribue pas ces résultats à A.

B attribue ses propres identifiants de dossier et de réception sans effacer ceux de A. La table de correspondance des identités et des identifiants doit rester auditable. Le protocole doit préciser qui peut changer chaque statut et comment un désaccord est résolu.

Le prélèvement, la réception, l'acceptation et la validation biologique sont des événements distincts. Le transporteur ne peut pas déclarer une validation analytique ; le serveur receveur ne peut pas déduire une acceptation métier d'un HTTP 200.

## Points nécessitant une confirmation

Le cas mentionne un site de prélèvement et un plateau associé sans décrire précisément leur structure juridique. Le schéma les représente comme deux rôles de A, pas comme une hiérarchie FINESS supposée. Le médecin renseigné dans le dossier ne reçoit pas automatiquement le rôle de prescripteur dans les exemples, puisque le scénario précise une venue sans ordonnance.
