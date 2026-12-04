# Régression de validation FR Core

Le build standard de Publisher ne requiert pas de jar supplémentaire. Pour exécuter le test négatif `scripts/test_profile_conformance.py` du README, installer aussi le **validateur HL7 autonome 7.0.9** ; sa CLI est distincte de celle du Publisher. Le workflow `design-qa.yml` le télécharge et vérifie son SHA-256.

Fichier attendu : `input-cache/validator_cli.jar`. Un autre chemin peut être fourni par la variable d'environnement `VALIDATOR_JAR`. Empreinte attendue : `231fad8b6787b29c78d58057aec29210261c1c2c7436669fb8283e76a5b0c350`.

```powershell
New-Item -ItemType Directory -Force input-cache
Invoke-WebRequest -Uri https://github.com/hapifhir/org.hl7.fhir.core/releases/download/7.0.9/validator_cli.jar -OutFile input-cache/validator_cli.jar
# Le script refuse une empreinte différente de la version figée.
py scripts/test_profile_conformance.py
```

Exécuter ce test après un build Publisher réussi, car il charge `output/package.tgz` et les exemples FSH compilés. Le mutant est créé dans `qa/profile-validation`, jamais dans `input`. Son `meta.profile` est retiré. Le test exige un OperationOutcome contenant une erreur sur l'identifiant/use pour le cas négatif ILW ; une panne de téléchargement, un arrêt Java ou un rapport absent n'est pas accepté comme preuve.

Les tests séparés de cohérence JSON restent dans `scripts/test_design.py`. Ils ne remplacent pas cette validation par le moteur HL7.
