// Dependencies are pinned in sushi-config.yaml. These profiles are experimental.
// A single EU parent supplies inherited constraints; imposeProfile adds an AND
// validation against FR Core. It is not a second baseDefinition or an OR target.
RuleSet: IlwDraftProfile
* ^status = #draft
* ^experimental = true

RuleSet: IlwImposeFrCore(profileId)
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-imposeProfile"
* ^extension[=].valueCanonical = "https://hl7.fr/ig/fhir/core/StructureDefinition/{profileId}|2.2.0"

Profile: FrIlwPatient
Parent: http://hl7.eu/fhir/base/StructureDefinition/patient-eu-core
Id: fr-ilw-patient
Title: "ILW Patient — EU Core et FR Core"
Description: "Patient du périmètre humain ILW, dérivé d'EU Core et soumis également au profil FR Core Patient 2.2.0."
* insert IlwDraftProfile
* insert IlwImposeFrCore(fr-core-patient)

Profile: FrIlwOrganization
Parent: http://hl7.eu/fhir/base/StructureDefinition/organization-eu-core
Id: fr-ilw-organization
Title: "ILW Organisation — EU Core et FR Core"
Description: "Organisation ILW dérivée d'EU Core, avec validation supplémentaire FR Core ; ne présume pas un statut FINESS."
* insert IlwDraftProfile
* insert IlwImposeFrCore(fr-core-organization)

Profile: FrIlwPractitioner
Parent: http://hl7.eu/fhir/base/StructureDefinition/practitioner-eu-core
Id: fr-ilw-practitioner
Title: "ILW Professionnel — EU Core et FR Core"
Description: "Professionnel ILW dérivé d'EU Core, avec validation supplémentaire FR Core."
* insert IlwDraftProfile
* insert IlwImposeFrCore(fr-core-practitioner)

Profile: FrIlwPractitionerRole
Parent: http://hl7.eu/fhir/base/StructureDefinition/practitionerRole-eu-core
Id: fr-ilw-practitioner-role
Title: "ILW Rôle professionnel — EU Core et FR Core"
Description: "Rôle ILW dérivé d'EU Core, validé aussi contre FR Core et lié aux acteurs ILW."
* insert IlwDraftProfile
* insert IlwImposeFrCore(fr-core-practitioner-role)
* practitioner only Reference(FrIlwPractitioner)
* organization only Reference(FrIlwOrganization)

Profile: FrIlwServiceRequest
Parent: http://hl7.eu/fhir/laboratory/StructureDefinition/ServiceRequest-eu-lab
Id: fr-ilw-service-request
Title: "ILW Demande — HL7 Europe Laboratory"
Description: "Demande biologique héritant du profil européen de laboratoire ; le choix une/deux demandes dans le workflow reste distinct."
* insert IlwDraftProfile
* subject only Reference(FrIlwPatient)
* requester only Reference(FrIlwOrganization or FrIlwPractitioner or FrIlwPractitionerRole or FrIlwPatient)
* performer only Reference(FrIlwOrganization or FrIlwPractitioner or FrIlwPractitionerRole)
* specimen only Reference(FrIlwSpecimen)

Profile: FrIlwSpecimen
Parent: http://hl7.eu/fhir/laboratory/StructureDefinition/Specimen-eu-lab
Id: fr-ilw-specimen
Title: "ILW Échantillon — HL7 Europe Laboratory"
Description: "Échantillon biologique héritant du profil européen de laboratoire, avec sujet et demandes ILW."
* insert IlwDraftProfile
* subject only Reference(FrIlwPatient)
* request only Reference(FrIlwServiceRequest)
* parent only Reference(FrIlwSpecimen)

Profile: FrIlwObservation
Parent: http://hl7.eu/fhir/laboratory/StructureDefinition/Observation-resultslab-eu-lab
Id: fr-ilw-observation
Title: "ILW Résultat — HL7 Europe Laboratory"
Description: "Résultat biologique héritant du profil européen, sans imposer abusivement un profil FR Core de signes vitaux."
* insert IlwDraftProfile
* subject only Reference(FrIlwPatient)
* basedOn only Reference(FrIlwServiceRequest)
* specimen only Reference(FrIlwSpecimen)
* performer only Reference(FrIlwOrganization or FrIlwPractitioner or FrIlwPractitionerRole)
* hasMember only Reference(FrIlwObservation)

Profile: FrIlwDiagnosticReport
Parent: http://hl7.eu/fhir/laboratory/StructureDefinition/DiagnosticReport-eu-lab
Id: fr-ilw-diagnostic-report
Title: "ILW Compte rendu — HL7 Europe Laboratory"
Description: "Compte rendu biologique héritant du profil européen ; conserve le lien obligatoire vers la Composition."
* insert IlwDraftProfile
* subject only Reference(FrIlwPatient)
* basedOn only Reference(FrIlwServiceRequest)
* specimen only Reference(FrIlwSpecimen)
* result only Reference(FrIlwObservation)
* performer[organization] only Reference(FrIlwOrganization)
* resultsInterpreter[author] only Reference(FrIlwPractitionerRole)
* extension[DiagnosticReportCompositionR5].valueReference only Reference(FrIlwComposition)

Profile: FrIlwComposition
Parent: http://hl7.eu/fhir/laboratory/StructureDefinition/Composition-eu-lab
Id: fr-ilw-composition
Title: "ILW Composition — HL7 Europe Laboratory"
Description: "Structure documentaire du compte rendu, héritant du profil européen de laboratoire."
* insert IlwDraftProfile
* subject only Reference(FrIlwPatient)
* author only Reference(FrIlwPractitionerRole or FrIlwPractitioner or FrIlwOrganization)
* custodian only Reference(FrIlwOrganization)
* extension[diagnosticReport].valueReference only Reference(FrIlwDiagnosticReport)

Profile: FrIlwDocument
Parent: http://hl7.eu/fhir/laboratory/StructureDefinition/Bundle-eu-lab
Id: fr-ilw-document
Title: "ILW Document — HL7 Europe Laboratory"
Description: "Document de résultats biologiques dérivé du Bundle européen ; distinct des collections illustratives du workflow."
* insert IlwDraftProfile
* entry[composition].resource only FrIlwComposition
* entry[diagnosticReport].resource only FrIlwDiagnosticReport
* entry[patient].resource only FrIlwPatient
* entry[observation].resource only FrIlwObservation
* entry[specimen].resource only FrIlwSpecimen
* entry[serviceRequest].resource only FrIlwServiceRequest
* entry[organization].resource only FrIlwOrganization
* entry[practitioner].resource only FrIlwPractitioner
* entry[practitionerRole].resource only FrIlwPractitionerRole
