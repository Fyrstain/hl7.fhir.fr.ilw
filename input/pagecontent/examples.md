# Exemples et couverture

Les exemples sont **synthétiques, expérimentaux et sans usage clinique**. Ils illustrent les choix D04 à D10, sans constituer un contrat de production ni un compte rendu exhaustif du cas source.

## ILW-01 : sous-traitance nominale

Le [Bundle final](Bundle-ilw-case01-final.html) est une collection autonome de 19 ressources. Il relie un sujet fictif, deux organisations, un biologiste et son rôle, deux échantillons distincts, trois demandes, une tâche, cinq résultats, deux comptes rendus et la provenance de consolidation.

| Étape logique | Ressource / information |
| --- | --- |
| Demande interne témoin | `ilw-order-local` : VIH, réalisé chez A. |
| Demande sous-traitée | `ilw-order-a` : code de demande A ; `ilw-order-b` : code B et lien `basedOn`. |
| Matériel | `ilw-specimen-internal` et `ilw-specimen-external` sont distincts. Le second porte des identifiants A/B, sans `parent`. |
| Résultats internes | VIH négatif ; index 0,18. |
| Résultats B | Détection négative ; ratio 0,04 ; conclusion narrative. |
| Restitution B | `ilw-report-b`, producteur B, rôle de validation B. |
| Consolidation A | `ilw-report-a` réutilise les Observations B ; `ilw-provenance-a` identifie le rapport source. |
| Exécution | `ilw-task` est terminée chez B. Cet état ne signifie pas que A a consolidé. |

Les identifiants `https://example.org/...` sont des espaces de noms fictifs. L'identité nationale, la date de naissance exacte, l'adresse, les téléphones et les coordonnées professionnelles de la pièce jointe ne sont pas repris.

**Temps ajoutés au démonstrateur :** 17:00 pour les résultats internes, 19:00 pour la disponibilité des résultats B et 20:00 pour la consolidation. La source ne donne pas ces heures. Le fuseau `+02:00` des exemples est une hypothèse explicite pour la date du scénario. `DiagnosticReport.issued` désigne la mise à disposition du compte rendu ; il ne remplace pas un horodatage de signature biologique.

## ILW-02 : refus avant acceptation métier

Le générateur `scripts/derive_examples.py` produit [une collection de refus](Bundle-ilw-case02-rejected.html) à partir des ressources du nominal. La demande A reste active dans cette hypothèse, afin que A puisse décider de la suite. La Task est `rejected`, avec motif ; aucun résultat n'est créé. Les identifiants et dates de réception B du tube sont retirés, puisqu'ils ne sont pas connus dans cette variante.

Le motif et l'heure de refus sont ajoutés pour le test : ils ne figurent pas dans le cas fourni. Un refus métier n'est pas assimilé à une erreur HTTP.

## ILW-04 : résultat préliminaire

Le même générateur produit [une collection préliminaire](Bundle-ilw-case04-preliminary.html). La Task est `in-progress`, la demande reste active, le rapport B est `preliminary` et ne contient qu'un résultat lui-même préliminaire. Le ratio, la conclusion et le rapport consolidé ne sont pas présentés comme déjà disponibles.

Il s'agit d'une variante technique proposée, pas d'une recommandation de rendu anticipé en biologie. La politique de communication des résultats préliminaires doit être validée par les biologistes.

## Limites assumées

Le VHB, les recherches urinaires/pharyngées, le transfert d'urine, le scan du questionnaire et les données de facturation restent décrits dans le narratif mais ne sont pas instanciés. Les variantes de correction, annulation, filiation biologique et cascade ne sont pas présentées comme testées de bout en bout. Le rapport consolidé du démonstrateur ne doit donc pas être confondu avec la restitution complète du cas source.

## Reproduction

Compiler avec SUSHI, lancer le générateur puis les tests avant IG Publisher ; les commandes exactes sont dans le README. Les collections dérivées sont régénérées depuis le nominal, pas maintenues à la main. Leur absence avant génération est attendue. La CI les publie dans le site et conserve les sorties comme artefacts de contrôle.

Un Bundle `collection` ne possède pas d'instructions `entry.request` : **ne pas l'envoyer à la racine d'un serveur comme une transaction**. Un futur contrat d'échange devra produire et tester ses propres payloads.
