# Modèle logique

Le modèle logique est indépendant du transport. Son implémentation en FSH produit une `StructureDefinition` de type `logical` : [FrIlwReferral](StructureDefinition-FrIlwReferral.html). Le modèle exprime les concepts métier ; les correspondances vers les ressources FHIR sont une couche distincte.

![Entités métier et relations](ilw-logical.svg)

## Objets et cardinalités proposées

| Objet | Cardinalité | Définition et justification |
| --- | --- | --- |
| Demande sous-traitée | Racine | Un transfert de responsabilité de réalisation entre A et B. |
| Identifiant demandeur | 1..* | Au moins un identifiant qualifié par son émetteur ; le numéro seul est insuffisant. |
| Identifiant exécutant | 0..* | Absent avant l'enregistrement par B, disponible ensuite. |
| Sujet | 1..1 | Une personne dans le périmètre initial ; identité locale explicite. |
| Demandeur / exécutant attendu | 1..1 chacun | Organisations portant la demande et la réalisation attendue. |
| Dossier d'origine | 0..1 | Identifiant local du dossier de A ; ne remplace pas l'identifiant d'examen. |
| Prescription d'origine | 0..1 | Peut être absente dans le cas sans ordonnance. |
| Examen demandé | 1..* | Code/libellé, priorité et contexte pertinent ; plusieurs résultats peuvent en découler. |
| Échantillon | 0..* au démarrage | Matériel associé à la demande ; un besoin ultérieur peut rendre sa présence obligatoire. |
| Identifiants d'échantillon | 1..* par échantillon connu | Identifiants A/B conservés avec leur émetteur. |
| Parent biologique | 0..* | Réservé à une dérivation effective, jamais à un simple ré-étiquetage. |
| Contenant | 0..* | Identification et description du matériel physique. |
| Événement métier | 0..* | Type, date, auteur et motif : réception, acceptation, rejet, validation, etc. |
| Compte rendu | 0..* | Préliminaire, final ou corrigé ; producteur et date de validation distincts. |
| Résultat élémentaire | 0..* par compte rendu | Mesure, constat ou interprétation ; absence de valeur explicitée. |
| Consolidation | 0..* | Référence au compte rendu source et à la restitution produite par A. |

## Règles de gestion

**RG01 — Corrélation.** Une demande, un dossier, un résultat et un tube ont chacun leur identité. Un identifiant n'est comparé qu'avec son système émetteur.

**RG02 — Temporalité.** L'identifiant exécutant et le compte rendu peuvent ne pas exister à la création. Les exigences de présence dépendent de l'étape.

**RG03 — Matériel.** La continuité du matériel biologique doit survivre au changement d'étiquette. Une dérivation crée une relation explicite avec le parent ; elle n'est pas inférée d'un numéro différent.

**RG04 — Origine.** Le laboratoire de réalisation, le biologiste validateur et le laboratoire consolidateur sont conservés séparément.

**RG05 — Valeurs.** Ne pas convertir l'absence de résultat en négativité ni réduire une interprétation à une valeur numérique. Les unités, la méthode et les bornes du producteur sont préservées.

**RG06 — Responsabilités.** La demande clinique, l'activité d'exécution et la transmission sont trois objets distincts ; leurs statuts ne sont pas synchronisés automatiquement.

**RG07 — Versions.** La consolidation cite la version source pertinente ou une autre stratégie de corrélation explicitement convenue. La détection d'une correction entraîne une décision de mise à jour traçable.

## Limites de généralisation

Le modèle peut représenter plusieurs examens et échantillons mais ne démontre pas à lui seul tous les liens plusieurs-à-plusieurs, la cascade, le regroupement de dossiers ou le pooling. Ces cas nécessitent des exemples métier supplémentaires. Les règles du modèle logique ne sont pas encore des contraintes normatives de profils de ressources.
