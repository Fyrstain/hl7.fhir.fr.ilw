// Adaptation minimale du cas GT. Toutes les identites et tous les numeros sont synthetiques.
// Les heures 17:00, 19:00 et 20:00 sont ajoutees pour le demonstrateur, pas issues de la source.
Alias: $loinc = http://loinc.org
Alias: $ucum = http://unitsofmeasure.org
Alias: $obsCategory = http://terminology.hl7.org/CodeSystem/observation-category
Alias: $aOrders = http://hl7.fr/fhir/fr/ilw/CodeSystem/ilw-example-orders-a
Alias: $bOrders = http://hl7.fr/fhir/fr/ilw/CodeSystem/ilw-example-orders-b

RuleSet: ExampleNarrative(label)
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>{label} — données fictives de conception ILW, sans usage clinique.</p></div>"

Instance: ilw-patient
InstanceOf: Patient
Usage: #example
Title: "Sujet fictif du cas ILW-01"
* insert ExampleNarrative(Sujet fictif ILW-01)
* identifier.system = "https://example.org/lab-a/patients"
* identifier.value = "PAT-ILW-001"
* name.family = "EXEMPLE"
* name.given = "Patient ILW"
* gender = #male

Instance: ilw-lab-a
InstanceOf: Organization
Usage: #example
Title: "Laboratoire A demandeur et consolidateur"
* insert ExampleNarrative(Laboratoire A fictif)
* identifier.system = "https://example.org/organizations"
* identifier.value = "LAB-A"
* name = "Laboratoire A — exemple"

Instance: ilw-lab-b
InstanceOf: Organization
Usage: #example
Title: "Laboratoire B sous-traitant"
* insert ExampleNarrative(Laboratoire B fictif)
* identifier.system = "https://example.org/organizations"
* identifier.value = "LAB-B"
* name = "Laboratoire B — exemple"

Instance: ilw-validator-b
InstanceOf: Practitioner
Usage: #example
Title: "Biologiste B fictif"
* insert ExampleNarrative(Biologiste B fictif)
* identifier.system = "https://example.org/lab-b/practitioners"
* identifier.value = "BIO-B-001"
* name.family = "VALIDATEUR"
* name.given = "Exemple"

Instance: ilw-validator-role-b
InstanceOf: PractitionerRole
Usage: #example
Title: "Rôle de validation biologique chez B"
* insert ExampleNarrative(Role de validation chez B)
* practitioner = Reference(ilw-validator-b)
* organization = Reference(ilw-lab-b)
* code.text = "Biologiste validateur — exemple"

Instance: ilw-specimen-internal
InstanceOf: Specimen
Usage: #example
Title: "Matériel des sérologies internes"
* insert ExampleNarrative(Echantillon interne distinct du tube sous-traite)
* identifier.system = "https://example.org/lab-a/specimens"
* identifier.value = "A-SPEC-INT-001"
* status = #available
* type.text = "Prélèvement sanguin pour sérologie ; préparation non précisée"
* subject = Reference(ilw-patient)
* collection.collectedDateTime = "2026-10-15T10:00:00+02:00"
* container.identifier.system = "https://example.org/lab-a/containers"
* container.identifier.value = "A-TUBE-INT-001"
* container.description = "Tube sec réfrigéré des sérologies internes"

Instance: ilw-specimen-external
InstanceOf: Specimen
Usage: #example
Title: "Même échantillon sous deux identifiants A et B"
* insert ExampleNarrative(Echantillon sous-traite re-etiquete sans derivation biologique)
* identifier[0].system = "https://example.org/lab-a/specimens"
* identifier[0].value = "A-SPEC-EXT-001"
* identifier[1].system = "https://example.org/lab-b/specimens"
* identifier[1].value = "B-SPEC-001"
* status = #available
* type.text = "Prélèvement sanguin pour sérologie ; préparation non précisée"
* subject = Reference(ilw-patient)
* receivedTime = "2026-10-15T18:00:00+02:00"
* collection.collectedDateTime = "2026-10-15T10:00:00+02:00"
* container.identifier[0].system = "https://example.org/lab-a/containers"
* container.identifier[0].value = "A-TUBE-EXT-001"
* container.identifier[1].system = "https://example.org/lab-b/containers"
* container.identifier[1].value = "B-TUBE-001"
* container.description = "Même tube sec ; étiquette B ajoutée à réception"
* note.text = "Cas source : envoi à +4 °C. Pas de parent créé pour le ré-étiquetage."

RuleSet: RequestBase
* status = #completed
* intent = #order
* subject = Reference(ilw-patient)
* requester = Reference(ilw-lab-a)

Instance: ilw-order-local
InstanceOf: ServiceRequest
Usage: #example
Title: "Examen local témoin : VIH"
* insert ExampleNarrative(Demande interne temoin)
* insert RequestBase
* identifier.system = "https://example.org/lab-a/orders"
* identifier.value = "A-ORDER-VIH-001"
* code = $aOrders#VIH_sero
* performer = Reference(ilw-lab-a)
* specimen = Reference(ilw-specimen-internal)
* authoredOn = "2026-10-15T09:45:00+02:00"

Instance: ilw-order-a
InstanceOf: ServiceRequest
Usage: #example
Title: "Demande de sérologie sous-traitée émise par A"
* insert ExampleNarrative(Demande A de sous-traitance)
* insert RequestBase
* identifier.system = "https://example.org/lab-a/orders"
* identifier.value = "A-ORDER-SYPH-001"
* requisition.system = "https://example.org/lab-a/dossiers"
* requisition.value = "A-DOSSIER-001"
* code = $aOrders#BW_sero_dep_EXT
* performer = Reference(ilw-lab-b)
* specimen = Reference(ilw-specimen-external)
* authoredOn = "2026-10-15T09:45:00+02:00"

Instance: ilw-order-b
InstanceOf: ServiceRequest
Usage: #example
Title: "Enregistrement B lié à la demande A"
* insert ExampleNarrative(Enregistrement B proposition a deux ServiceRequest)
* insert RequestBase
* identifier.system = "https://example.org/lab-b/orders"
* identifier.value = "B-ORDER-SYPH-001"
* basedOn = Reference(ilw-order-a)
* requisition.system = "https://example.org/lab-b/dossiers"
* requisition.value = "B-DOSSIER-001"
* code = $bOrders#Syph_dep
* performer = Reference(ilw-lab-b)
* specimen = Reference(ilw-specimen-external)
* authoredOn = "2026-10-15T18:30:00+02:00"

Instance: ilw-task
InstanceOf: Task
Usage: #example
Title: "Exécution terminée par B ; consolidation distincte"
* insert ExampleNarrative(Suivi de realisation de la demande A)
* identifier.system = "https://example.org/lab-b/tasks"
* identifier.value = "B-TASK-001"
* status = #completed
* intent = #order
* code.text = "Réaliser l'examen sous-traité"
* focus = Reference(ilw-order-a)
* for = Reference(ilw-patient)
* requester = Reference(ilw-lab-a)
* owner = Reference(ilw-lab-b)
* authoredOn = "2026-10-15T09:45:00+02:00"
* lastModified = "2026-10-15T19:00:00+02:00"
* input.type.text = "Enregistrement de la demande chez B"
* input.valueReference = Reference(ilw-order-b)
* output.type.text = "Compte rendu produit par B"
* output.valueReference = Reference(ilw-report-b)

RuleSet: ObservationBase(order, specimen, performer)
* status = #final
* category = $obsCategory#laboratory
* subject = Reference(ilw-patient)
* basedOn = Reference({order})
* specimen = Reference({specimen})
* performer = Reference({performer})
* effectiveDateTime = "2026-10-15T10:00:00+02:00"

Instance: ilw-hiv-result
InstanceOf: Observation
Usage: #example
Title: "Résultat VIH interne témoin"
* insert ExampleNarrative(Resultat interne negatif du cas source)
* insert ObservationBase(ilw-order-local, ilw-specimen-internal, ilw-lab-a)
* identifier.system = "https://example.org/lab-a/results"
* identifier.value = "A-RESULT-VIH-001"
* code = $loinc#56888-1
* code.text = "Recherche des Ac anti-VIH 1/2 et Ag P24"
* valueCodeableConcept.text = "Négatif"
* method.text = "ECLIA — méthode décrite dans le cas source"
* issued = "2026-10-15T17:00:00+02:00"

Instance: ilw-hiv-index
InstanceOf: Observation
Usage: #example
Title: "Index VIH interne témoin"
* insert ExampleNarrative(Index interne du cas source)
* insert ObservationBase(ilw-order-local, ilw-specimen-internal, ilw-lab-a)
* identifier.system = "https://example.org/lab-a/results"
* identifier.value = "A-RESULT-VIH-INDEX-001"
* code = $loinc#58900-2
* code.text = "Index de recherche VIH — codage issu de la source à confirmer"
* valueQuantity.value = 0.18
* valueQuantity.unit = "index"
* referenceRange.text = "Source : négatif < 1,0 ; positif >= 1,0."
* issued = "2026-10-15T17:00:00+02:00"

Instance: ilw-syph-result
InstanceOf: Observation
Usage: #example
Title: "Détection négative produite par B"
* insert ExampleNarrative(Detection syphilis produite par B)
* insert ObservationBase(ilw-order-b, ilw-specimen-external, ilw-lab-b)
* identifier.system = "https://example.org/lab-b/results"
* identifier.value = "B-RESULT-DETECTION-001"
* code = $loinc#24110-9
* code.text = "Détection des anticorps contre Treponema pallidum"
* valueCodeableConcept.text = "Négatif"
* method.text = "CMIA — méthode décrite dans le cas source"
* issued = "2026-10-15T19:00:00+02:00"

Instance: ilw-syph-ratio
InstanceOf: Observation
Usage: #example
Title: "Ratio produit par B : 0,04"
* insert ExampleNarrative(Ratio syphilis du cas source)
* insert ObservationBase(ilw-order-b, ilw-specimen-external, ilw-lab-b)
* identifier.system = "https://example.org/lab-b/results"
* identifier.value = "B-RESULT-RATIO-001"
* code = $loinc#63464-2
* code.text = "Ratio sérologique — codage issu de la source"
* valueQuantity.value = 0.04
* valueQuantity.unit = "ratio"
* valueQuantity.system = $ucum
* valueQuantity.code = #1
* referenceRange.text = "Source : négatif < 0,9."
* issued = "2026-10-15T19:00:00+02:00"

Instance: ilw-syph-conclusion
InstanceOf: Observation
Usage: #example
Title: "Conclusion de sérologie fournie par B"
* insert ExampleNarrative(Conclusion narrative sans conseil medical)
* insert ObservationBase(ilw-order-b, ilw-specimen-external, ilw-lab-b)
* identifier.system = "https://example.org/lab-b/results"
* identifier.value = "B-RESULT-CONCLUSION-001"
* code.text = "Conclusion de la sérologie syphilis"
* valueString = "Sérologie négative."
* note.text = "Le code 73752-8 proposé dans la source reste à examiner : aucune équivalence normative n'est affirmée ici."
* issued = "2026-10-15T19:00:00+02:00"

Instance: ilw-report-b
InstanceOf: DiagnosticReport
Usage: #example
Title: "Compte rendu du sous-traitant B"
* insert ExampleNarrative(Compte rendu externe produit et valide chez B)
* identifier.system = "https://example.org/lab-b/reports"
* identifier.value = "B-REPORT-001"
* status = #final
* code.text = "Compte rendu de sérologie syphilis"
* subject = Reference(ilw-patient)
* basedOn = Reference(ilw-order-b)
* performer = Reference(ilw-lab-b)
* resultsInterpreter = Reference(ilw-validator-role-b)
* specimen = Reference(ilw-specimen-external)
* effectiveDateTime = "2026-10-15T10:00:00+02:00"
* issued = "2026-10-15T19:00:00+02:00"
* result[0] = Reference(ilw-syph-result)
* result[1] = Reference(ilw-syph-ratio)
* result[2] = Reference(ilw-syph-conclusion)
* conclusion = "Sérologie négative."

Instance: ilw-report-a
InstanceOf: DiagnosticReport
Usage: #example
Title: "Consolidation A — sous-ensemble illustratif du dossier"
* insert ExampleNarrative(Consolidation illustrative VIH et syphilis uniquement)
* identifier.system = "https://example.org/lab-a/reports"
* identifier.value = "A-REPORT-DEMO-001"
* status = #final
* code.text = "Démonstrateur de consolidation : VIH et syphilis uniquement"
* subject = Reference(ilw-patient)
* basedOn[0] = Reference(ilw-order-local)
* basedOn[1] = Reference(ilw-order-a)
* performer = Reference(ilw-lab-a)
* specimen[0] = Reference(ilw-specimen-internal)
* specimen[1] = Reference(ilw-specimen-external)
* effectiveDateTime = "2026-10-15T10:00:00+02:00"
* issued = "2026-10-15T20:00:00+02:00"
* result[0] = Reference(ilw-hiv-result)
* result[1] = Reference(ilw-hiv-index)
* result[2] = Reference(ilw-syph-result)
* result[3] = Reference(ilw-syph-ratio)
* result[4] = Reference(ilw-syph-conclusion)
* conclusion = "Démonstrateur limité : les résultats externes restent attribués à B. Le VHB et la biologie moléculaire du cas source ne sont pas instanciés."

Instance: ilw-provenance-a
InstanceOf: Provenance
Usage: #example
Title: "Origine du compte rendu consolidé"
* target = Reference(ilw-report-a)
* recorded = "2026-10-15T20:00:00+02:00"
* activity.text = "Consolidation de démonstration ; horodatage synthétique"
* agent.who = Reference(ilw-lab-a)
* entity.role = #source
* entity.what = Reference(ilw-report-b)

RuleSet: BundleEntry(index, type, name)
* entry[{index}].fullUrl = "https://example.org/fhir/{type}/{name}"
* entry[{index}].resource = {name}

Instance: ilw-case01-final
InstanceOf: Bundle
Usage: #example
Title: "ILW-01 — collection finale autonome de démonstration"
Description: "Sous-traitance de sérologie avec examen interne témoin ; pas un Bundle de transaction ni un compte rendu clinique exhaustif."
* type = #collection
* identifier.system = "https://example.org/ilw/scenarios"
* identifier.value = "ILW-01-FINAL"
* timestamp = "2026-10-15T20:00:00+02:00"
* insert BundleEntry(0, Patient, ilw-patient)
* insert BundleEntry(1, Organization, ilw-lab-a)
* insert BundleEntry(2, Organization, ilw-lab-b)
* insert BundleEntry(3, Practitioner, ilw-validator-b)
* insert BundleEntry(4, PractitionerRole, ilw-validator-role-b)
* insert BundleEntry(5, Specimen, ilw-specimen-internal)
* insert BundleEntry(6, Specimen, ilw-specimen-external)
* insert BundleEntry(7, ServiceRequest, ilw-order-local)
* insert BundleEntry(8, ServiceRequest, ilw-order-a)
* insert BundleEntry(9, ServiceRequest, ilw-order-b)
* insert BundleEntry(10, Task, ilw-task)
* insert BundleEntry(11, Observation, ilw-hiv-result)
* insert BundleEntry(12, Observation, ilw-hiv-index)
* insert BundleEntry(13, Observation, ilw-syph-result)
* insert BundleEntry(14, Observation, ilw-syph-ratio)
* insert BundleEntry(15, Observation, ilw-syph-conclusion)
* insert BundleEntry(16, DiagnosticReport, ilw-report-b)
* insert BundleEntry(17, DiagnosticReport, ilw-report-a)
* insert BundleEntry(18, Provenance, ilw-provenance-a)
