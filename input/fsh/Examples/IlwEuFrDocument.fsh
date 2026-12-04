// Separate conformance fixture: not the complete clinical report from the source.
// Unknown birth date is explicitly represented, not inferred or fabricated.
// All identities are synthetic. Timestamp 19:00 is illustrative.

Instance: ilw-eu-patient
InstanceOf: FrIlwPatient
Usage: #example
Title: "Patient synthétique — validation EU et FR"
Description: "Identifiant local de type PI ; date de naissance inconnue. Aucun INS inventé."
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Patient fictif EXEMPLE, Patient ILW. Identifiant local EU-PAT-001. Date de naissance inconnue ; aucun INS déclaré.</p></div>"
* identifier.use = #usual
* identifier.type = http://terminology.hl7.org/CodeSystem/v2-0203#PI "Patient internal identifier"
* identifier.system = "https://example.org/lab-a/patients"
* identifier.value = "EU-PAT-001"
* name.use = #official
* name.family = "EXEMPLE"
* name.given = "Patient ILW"
* gender = #male
* birthDate.extension[0].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* birthDate.extension[0].valueCode = #unknown

Instance: ilw-eu-lab-a
InstanceOf: FrIlwOrganization
Usage: #example
Title: "Organisation A — validation EU et FR"
Description: "Organisation fictive demandeuse, sans identifiant national fabriqué."
* insert ExampleNarrative(Laboratoire A demandeur du document de demonstration)
* identifier.system = "https://example.org/organizations"
* identifier.value = "EU-LAB-A"
* name = "Laboratoire A — exemple de conformité"

Instance: ilw-eu-lab-b
InstanceOf: FrIlwOrganization
Usage: #example
Title: "Organisation B — validation EU et FR"
Description: "Organisation fictive productrice du compte rendu."
* insert ExampleNarrative(Laboratoire B producteur du document de demonstration)
* identifier.system = "https://example.org/organizations"
* identifier.value = "EU-LAB-B"
* name = "Laboratoire B — exemple de conformité"

Instance: ilw-eu-practitioner
InstanceOf: FrIlwPractitioner
Usage: #example
Title: "Biologiste synthétique — validation EU et FR"
Description: "Identifiant professionnel purement local ; aucun RPPS fabriqué."
* insert ExampleNarrative(Biologiste fictif de B)
* identifier.system = "https://example.org/lab-b/practitioners"
* identifier.value = "EU-BIO-001"
* name.use = #official
* name.family = "VALIDATEUR"
* name.given = "Exemple"

Instance: ilw-eu-role
InstanceOf: FrIlwPractitionerRole
Usage: #example
Title: "Rôle de validation — validation EU et FR"
Description: "Rattachement du biologiste fictif à B ; pas de spécialité nationale inventée."
* insert ExampleNarrative(Role du biologiste de B dans le document)
* practitioner = Reference(ilw-eu-practitioner)
* organization = Reference(ilw-eu-lab-b)
* code.text = "Biologiste validateur — exemple"

Instance: ilw-eu-specimen
InstanceOf: FrIlwSpecimen
Usage: #example
Title: "Échantillon du document européen"
Description: "Projection minimale du matériel sous-traité. La logistique du contenant reste dans le scénario de workflow."
* insert ExampleNarrative(Materiel sous-traite conserve sous les identifiants A et B)
* identifier[0].system = "https://example.org/lab-a/specimens"
* identifier[0].value = "EU-A-SPEC-001"
* identifier[1].system = "https://example.org/lab-b/specimens"
* identifier[1].value = "EU-B-SPEC-001"
* status = #available
* type.text = "Prélèvement sanguin pour sérologie ; préparation non précisée"
* subject = Reference(ilw-eu-patient)
* collection.collectedDateTime = "2026-10-15T10:00:00+02:00"
* receivedTime = "2026-10-15T18:00:00+02:00"

Instance: ilw-eu-order
InstanceOf: FrIlwServiceRequest
Usage: #example
Title: "Demande biologique du document européen"
Description: "Demande locale d'exécution de la sérologie ; pas de prescription initiale inventée."
* insert ExampleNarrative(Demande de serologie syphilis de A a B)
* identifier.system = "https://example.org/lab-b/orders"
* identifier.value = "EU-B-ORDER-001"
* status = #completed
* intent = #order
* code = $bOrders#Syph_dep
* subject = Reference(ilw-eu-patient)
* requester = Reference(ilw-eu-lab-a)
* performer = Reference(ilw-eu-lab-b)
* specimen = Reference(ilw-eu-specimen)
* authoredOn = "2026-10-15T18:30:00+02:00"

Instance: ilw-eu-ratio
InstanceOf: FrIlwObservation
Usage: #example
Title: "Ratio sérologique — profil laboratoire européen"
Description: "Résultat illustratif à 0,04 ; code issu du cas, validation clinique indépendante toujours requise."
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Ratio sérologique de démonstration : 0,04, sans dimension (UCUM 1). Produit par B. Seuil repris du cas : négatif &lt; 0,9. Sans usage clinique.</p></div>"
* identifier.system = "https://example.org/lab-b/results"
* identifier.value = "EU-B-RATIO-001"
* status = #final
* category[laboratory] = $obsCategory#laboratory
* code = $loinc#63464-2
* code.text = "Ratio sérologique du cas de démonstration"
* subject = Reference(ilw-eu-patient)
* basedOn = Reference(ilw-eu-order)
* specimen = Reference(ilw-eu-specimen)
* performer = Reference(ilw-eu-lab-b)
* effectiveDateTime = "2026-10-15T10:00:00+02:00"
* issued = "2026-10-15T19:00:00+02:00"
* valueQuantity.value = 0.04
* valueQuantity.unit = "ratio"
* valueQuantity.system = $ucum
* valueQuantity.code = #1
* method.text = "CMIA — méthode du cas de démonstration"
* referenceRange.text = "Source : négatif < 0,9."

Instance: ilw-eu-report
InstanceOf: FrIlwDiagnosticReport
Usage: #example
Title: "Compte rendu B — profil laboratoire européen"
Description: "Compte rendu de démonstration limité à un ratio ; ne prétend pas restituer le dossier clinique complet."
* insert ExampleNarrative(Compte rendu B limite au ratio serologique de demonstration)
* identifier.system = "https://example.org/lab-b/reports"
* identifier.value = "EU-B-REPORT-001"
* status = #final
* code = $loinc#11502-2
* subject = Reference(ilw-eu-patient)
* basedOn = Reference(ilw-eu-order)
* specimen = Reference(ilw-eu-specimen)
* performer[organization] = Reference(ilw-eu-lab-b)
* resultsInterpreter[author] = Reference(ilw-eu-role)
* effectiveDateTime = "2026-10-15T10:00:00+02:00"
* issued = "2026-10-15T19:00:00+02:00"
* result = Reference(ilw-eu-ratio)
* extension[DiagnosticReportCompositionR5].valueReference = Reference(ilw-eu-composition)

Instance: ilw-eu-composition
InstanceOf: FrIlwComposition
Usage: #example
Title: "Composition du compte rendu européen"
Description: "Composition en première position du document ; identifiant et type cohérents avec DiagnosticReport."
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Compte rendu de biologie de démonstration produit par B pour le patient EXEMPLE. Un seul ratio sérologique est présenté : 0,04. Ce document fictif n'est pas le compte rendu clinique exhaustif du cas source.</p></div>"
* identifier.system = "https://example.org/lab-b/reports"
* identifier.value = "EU-B-REPORT-001"
* status = #final
* type = $loinc#11502-2
* subject = Reference(ilw-eu-patient)
* date = "2026-10-15T19:00:00+02:00"
* author = Reference(ilw-eu-role)
* title = "Compte rendu de biologie — démonstration ILW EU/FR"
* custodian = Reference(ilw-eu-lab-b)
* extension[diagnosticReport].valueReference = Reference(ilw-eu-report)
* section[0].title = "Sérologie — extrait de démonstration"
* section[0].code = $loinc#18727-8
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Ratio : 0,04 (sans dimension). Seuil du cas : négatif &lt; 0,9. Résultat produit par B. Aucune autre analyse n'est restituée dans cet exemple minimal.</p></div>"
* section[0].entry = Reference(ilw-eu-ratio)

RuleSet: IlwDocumentEntry(slice, index, type, name)
* entry[{slice}][{index}].fullUrl = "https://example.org/fhir/{type}/{name}"
* entry[{slice}][{index}].resource = {name}

Instance: ilw-eu-document
InstanceOf: FrIlwDocument
Usage: #example
Title: "Document de conformité ILW / HL7 Europe / FR Core"
Description: "Dix ressources liées ; document conforme à tester, distinct des collections de workflow et sans revendication de certification EHDS."
* identifier.system = "https://example.org/lab-b/documents"
* identifier.value = "EU-B-DOCUMENT-001"
* type = #document
* timestamp = "2026-10-15T19:00:00+02:00"
* insert IlwDocumentEntry(composition, 0, Composition, ilw-eu-composition)
* insert IlwDocumentEntry(diagnosticReport, 0, DiagnosticReport, ilw-eu-report)
* insert IlwDocumentEntry(patient, 0, Patient, ilw-eu-patient)
* insert IlwDocumentEntry(organization, 0, Organization, ilw-eu-lab-a)
* insert IlwDocumentEntry(organization, 1, Organization, ilw-eu-lab-b)
* insert IlwDocumentEntry(practitioner, 0, Practitioner, ilw-eu-practitioner)
* insert IlwDocumentEntry(practitionerRole, 0, PractitionerRole, ilw-eu-role)
* insert IlwDocumentEntry(specimen, 0, Specimen, ilw-eu-specimen)
* insert IlwDocumentEntry(serviceRequest, 0, ServiceRequest, ilw-eu-order)
* insert IlwDocumentEntry(observation, 0, Observation, ilw-eu-ratio)
