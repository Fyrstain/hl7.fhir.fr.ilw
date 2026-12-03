# Modélisation FHIR R4 — propositions

La version R4 4.0.1 est conservée. Le modèle logique vient avant les profils : cette contribution n'ajoute pas de profil Patient artificiel ni d'extension sans besoin établi. Les exemples utilisent les ressources de base R4 et ne déclarent pas une conformité à un profil européen ou français qui n'a pas été validée.

## Mapping et alternatives

| Concept | Représentation candidate | Décision proposée / limite |
| --- | --- | --- |
| Sujet | `Patient.identifier` | Identifiant synthétique local, jamais un INS inventé. |
| Organisations A/B | `Organization` | Rôles fonctionnels ; aucune hiérarchie nationale supposée. |
| Biologiste B | `PractitionerRole` associé à B | La responsabilité de validation est distincte du système émetteur. |
| Demande enregistrée par A | `ServiceRequest` | `intent = order`; le cas sans ordonnance n'oblige pas à inventer une prescription médicale. |
| Enregistrement d'exécution B | Deuxième `ServiceRequest`, `basedOn` vers A | Hypothèse illustrée. Alternative : une demande partagée avec identifiants placer/filler ; Q02. |
| Suivi de sous-traitance | `Task.focus` vers la demande A ; `Task.input` vers l'enregistrement B | Sépare l'activité et la demande ; ni serveur central ni transport imposé. |
| Échantillon connu sous deux numéros | Un `Specimen`, plusieurs `identifier` | Une ressource commune dans le jeu d'exemples ; les serveurs réels peuvent avoir des identités techniques distinctes. |
| Dérivation biologique | `Specimen.parent` | Seulement si un dérivé est réellement créé. |
| Contenant | `Specimen.container.identifier` | Ne pas confondre identifiant du tube et identifiant du dossier. |
| Résultat élémentaire | `Observation` | `basedOn`, `specimen`, `performer`, code, valeur, méthode, interprétation et intervalle selon disponibilité. |
| Compte rendu B | `DiagnosticReport` | `basedOn` vers la demande B et `result` vers les observations B. |
| Restitution consolidée A | `DiagnosticReport` distinct | Réutilise les observations B sans en changer `performer`; les résultats internes restent distincts. |
| Source de la consolidation | `Provenance.entity` avec rôle `source` | Cible le rapport A et désigne le rapport B ; ceci n'est pas une signature numérique. |
| Document clinique | `Composition` + `Bundle.type = document`, si retenu | Non nécessaire pour une collection de démonstration ; ne pas assimiler un DiagnosticReport seul à un document FHIR. |
| Traçabilité de sécurité | `AuditEvent` | Accès et événements de sécurité, pas remplacement de Provenance. |
| Erreur technique | `OperationOutcome` | Ne remplace pas un refus métier structuré dans le workflow. |

## Pourquoi deux demandes dans l'exemple ?

Le cas donne deux codes de demande et deux enregistrements locaux. Le démonstrateur les représente par une demande A et une demande d'exécution B liée par `basedOn`. Ce choix rend la filiation explicite mais n'est pas imposé comme modèle final. La solution alternative d'une seule demande avec plusieurs identifiants peut être préférable selon le contrat d'autorité et les modalités d'échange. Elle doit être arbitrée avant de figer des profils.

Le `Task` suit la prise en charge de la demande A. Son `input` désigne l'enregistrement B et son `output` le compte rendu B. Un `Task.completed` n'est pas l'accusé de consolidation par A.

## Résultats et consolidation

`DiagnosticReport.result` référence des Observations, pas un autre DiagnosticReport. Le rapport consolidé référence donc les observations utiles ; `Provenance.entity.what` conserve le lien vers le rapport externe. Pour une restitution documentaire, il faudra spécifier Composition, Bundle document, présentation et gestion des versions.

L'exemple utilise des références non versionnées pour sa lisibilité statique. **Ce n'est pas une stratégie suffisante pour conserver la preuve d'une version clinique en production.** Q05 doit fixer les références versionnées, identifiants de version ou copies immuables attendus.

## Terminologies

Les codes locaux de demande sont séparés des codes locaux de résultats, même lorsque leurs libellés se ressemblent. Le ratio, la détection et la conclusion ne sont pas les trois codages équivalents d'une même Observation.

Les codes LOINC de l'exemple sont ceux du cas source, sans allégation d'alignement terminologique complet. Le ratio de la sérologie est présenté comme quantité sans dimension (UCUM `1`) dans le démonstrateur ; le choix de représentation et les éventuelles unités instrumentales doivent être validés par le GT. Les intervalles sont repris en texte lorsqu'une normalisation introduirait une interprétation non validée.

Un ConceptMap pourra formaliser les correspondances après validation sémantique ; un simple rapprochement de libellés ne justifie pas une équivalence. Aucun ValueSet national, code d'accréditation ou traduction SNOMED CT n'est inventé.

## Réutilisation des standards

Voir [l'analyse des sources](references.html). Les travaux HL7 Europe Laboratory Report servent de cible d'alignement pour les résultats, pas de remplacement du workflow de sous-traitance. Une dépendance sera ajoutée avec une version précise, une matrice d'écart et des exemples effectivement validés.
