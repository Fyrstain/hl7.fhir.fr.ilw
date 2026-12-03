# Interactions candidates

**Statut : conception, transport non arbitré.** Cette page ne renomme pas les transactions IHE ILW historiques en transactions FHIR prétendument équivalentes. Les identifiants TX ci-dessous sont internes à ce projet.

| Interaction | Émetteur → destinataire | Contenu / effet métier | Retour attendu |
| --- | --- | --- | --- |
| TX01 — Adresser une demande | A → B | Identité nécessaire, demande, examen, identifiants, matériel connu et contexte utile | Accusé technique distinct de l'acceptation métier |
| TX02 — Prendre en charge | B → A | Corrélation des identifiants, acceptation/refus, auteur, date et motif | Mise à jour du suivi, sans duplication de demande |
| TX03 — Signaler un événement | B → A | Réception, difficulté, complément nécessaire ou avancement | État explicite et corrélable |
| TX04 — Restituer les résultats | B → A | Compte rendu, observations, identifiants, origine et statut de version | Réception, validation de cohérence, puis consolidation séparée |
| TX05 — Corriger ou annuler | Initiateur → partenaire | Objet concerné, version, motif et état connu | Décision et propagation contrôlée ; contrat encore ouvert |

## Options techniques à comparer

**REST sur ressources.** Lecture/création/mise à jour des demandes et tâches, règles d'autorité par ressource, gestion de concurrence, recherches convenues. Il faut définir qui héberge la ressource de référence et qui peut la modifier. Un Task n'impose pas qu'A et B partagent le même serveur.

**Messaging FHIR.** Un Bundle `message` comporte un `MessageHeader` et nécessite la définition des événements, des acteurs et des accusés. L'opération `$process-message` n'est pas un endpoint générique pour n'importe quel Bundle.

**Document FHIR.** Un Bundle `document` contient une Composition en première entrée et représente une restitution documentaire cohérente. Il ne suffit pas pour l'ensemble du cycle de prise en charge.

**Transaction FHIR.** Un Bundle `transaction`, envoyé à la base du serveur, porte des opérations dans `entry.request`; sa réponse est un `transaction-response`. Il n'est ni un document, ni un message clinique. La création d'une ressource Bundle via `POST [base]/Bundle` n'exécute pas les opérations qu'elle contient.

Les exemples publiés sont des Bundles `collection` : des jeux de ressources à étudier, **pas des payloads que l'on peut envoyer tels quels à un endpoint de transaction**.

## Contrat minimal à arrêter avant interopérabilité réelle

| Sujet | Critère d'acceptation |
| --- | --- |
| Identifiants | Systèmes émetteurs, portée, unicité et corrélation placer/filler documentés. |
| Idempotence | Un rejeu identique ne crée pas un deuxième examen ou résultat. Une correction n'est pas supprimée comme « doublon ». |
| Concurrence | Prise en compte d'ETag/If-Match ou mécanisme équivalent ; conflit explicitement traité. |
| Hors ordre | Politique définie lorsqu'un résultat arrive avant l'acceptation ou qu'une correction précède une version antérieure. |
| Références | Stratégie de résolution inter-serveurs ; aucune dépendance à des URL internes inaccessibles. |
| Erreurs | Séparer erreur d'authentification, de syntaxe, de référence, de terminologie et refus biologique. |
| Confidentialité | Minimisation, authentification des acteurs, autorisations, chiffrement et audit ; aucune clé ni donnée réelle dans les exemples. |
| Disponibilité | Reprise après incident, délais convenus et canal de traitement des anomalies. |

Un CapabilityStatement de type exigences sera introduit une fois l'option et les interactions retenues. Publier aujourd'hui des capacités REST normatives arbitraires ferait passer une hypothèse d'architecture pour une décision du GT.
