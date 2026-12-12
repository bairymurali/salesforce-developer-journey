trigger AccountContactQueryTrigger on Account (after insert) {

    if (Trigger.isAfter && Trigger.isInsert) {
        AccountContactQueryHandler.processAccounts(Trigger.new);
    }
}


/*
sf project deploy start \
  --source-dir force-app/main/default/triggers/AccountContactQueryTrigger.trigger \
  --target-org ApexPracticeOrg
*/

/*

// Deploy failed

murali@murali salesforce-developer-journey % sf project deploy start \
  --source-dir force-app/main/default/triggers/Realtime\ Scenarios/Day01/AccountContactQueryTrigger.trigger \
  --target-org ApexPracticeOrg
 ›   Warning: @salesforce/cli update available from 2.77.6 to 2.161.16.

 ─────────────── Deploying Metadata ───────────────

 Deploying v62.0 metadata to mbairyone@gmail.com using the v68.0 SOAP API.

 ✔ Preparing 244ms
 ✔ Waiting for the org to respond 822ms
 ✘ Deploying Metadata 840ms
   ▸ Components: 0/1 (0%)
 ◼ Running Tests
 ◼ Updating Source Tracking
 ◼ Done

 Status: In Progress
 Deploy ID: 0AfgK00000dY6CcSAK
 Target Org: mbairyone@gmail.com
 Elapsed Time: 2.03s

Error (MetadataTransferError): Metadata API request failed: 
Missing message metadata.transfer:Finalizing for locale en_US.

*/

// Alternate command to deploy the trigger

/*

sf project deploy report \
  --job-id 0AfgK00000dY6CcSAK \
  --target-org ApexPracticeOrg
  
*/

/**
 * 
 * Trigger deploy now succeeded with the following output:
 */

 /**
  * 
  murali@murali salesforce-developer-journey % 
murali@murali salesforce-developer-journey % sf project deploy report \
  --job-id 0AfgK00000dY6CcSAK \
  --target-org ApexPracticeOrg
 ›   Warning: @salesforce/cli update available from 2.77.6 to 2.161.16.
0AfgK00000dY6CcSAK... Succeeded

Deploy Info
┌──────────────────────────┬──────────────────────────┐
│ Key                      │ Value                    │
├──────────────────────────┼──────────────────────────┤
│ checkOnly                │ false                    │
│ completedDate            │ 2026-12-11T23:14:39.000Z │
│ createdBy                │ 005gK00006CfGjv          │
│ createdByName            │ Muralidhar Bairy         │
│ createdDate              │ 2026-12-11T23:14:37.000Z │
│ done                     │ true                     │
│ id                       │ 0AfgK00000dY6CcSAK       │
│ ignoreWarnings           │ false                    │
│ lastModifiedDate         │ 2026-12-11T23:14:39.000Z │
│ numberComponentErrors    │ 0                        │
│ numberComponentsDeployed │ 1                        │
│ numberComponentsTotal    │ 1                        │
│ numberFiles              │ 4                        │
│ numberTestErrors         │ 0                        │
│ numberTestsCompleted     │ 0                        │
│ numberTestsTotal         │ 0                        │
│ rollbackOnError          │ true                     │
│ runTestsEnabled          │ false                    │
│ startDate                │ 2026-12-11T23:14:38.000Z │
│ status                   │ Succeeded                │
│ success                  │ true                     │
│ zipSize                  │ 755                      │
└──────────────────────────┴──────────────────────────┘


Deploy Options
┌──────────────────┬────────────────────────────────────────────────────────┐
│ Key              │ Value                                                  │
├──────────────────┼────────────────────────────────────────────────────────┤
│ dry-run          │ false                                                  │
│ ignore-conflicts │ false                                                  │
│ ignore-errors    │ false                                                  │
│ ignore-warnings  │ false                                                  │
│ target-org       │ mbairyone@gmail.com                                    │
│ api              │ SOAP                                                   │
│ manifest         │ /Users/murali/.sf/manifestCache/0AfgK00000dY6CcSAK.xml │
│ wait             │ 33 minutes                                             │
│ isMdapi          │ false                                                  │
│ job-id           │ 0AfgK00000dY6CcSAK                                     │
└──────────────────┴────────────────────────────────────────────────────────┘


Deployed Source
┌─────────┬────────────────────────────┬─────────────┬───────────────────────────────────────────────────────────┐
│ State   │ Name                       │ Type        │ Path                                                      │
├─────────┼────────────────────────────┼─────────────┼───────────────────────────────────────────────────────────┤
│ Created │ AccountContactQueryTrigger │ ApexTrigger │ force-app/main/default/triggers/Realtime                  │
│         │                            │             │ Scenarios/Day01/AccountContactQueryTrigger.trigger        │
│ Created │ AccountContactQueryTrigger │ ApexTrigger │ force-app/main/default/triggers/Realtime Scenarios/Day01/ │
│         │                            │             │ AccountContactQueryTrigger.trigger-meta.xml               │
└─────────┴────────────────────────────┴─────────────┴───────────────────────────────────────────────────────────┘

  */

  /**
   * Here is the command with wait
   */

   /**
    * sf project deploy start \
  --source-dir "force-app/main/default/triggers/Realtime Scenarios/Day01/AccountContactQueryTrigger.trigger" \
  --target-org ApexPracticeOrg \
  --wait 10
    */

    /**
     * When ran the above, getting the below output
     */

     /**
      * 


      urali@murali salesforce-developer-journey % sf project deploy start \
  --source-dir "force-app/main/default/triggers/Realtime Scenarios/Day01/AccountContactQueryTrigger.trigger" \
  --target-org ApexPracticeOrg \
  --wait 10
 ›   Warning: @salesforce/cli update available from 2.77.6 to 2.161.16.

 ─────────────── Deploying Metadata ───────────────

 Deploying v62.0 metadata to mbairyone@gmail.com using the v68.0 SOAP API.

 ✔ Preparing 248ms
 ✔ Waiting for the org to respond 1.61s
 ✔ Deploying Metadata 668ms
   ▸ Components: 1/1 (100%)
 ◯ Running Tests - Skipped
 ◯ Updating Source Tracking - Skipped
 ✔ Done 0ms

 Status: Succeeded
 Deploy ID: 0AfgK00000dYOsfSAG
 Target Org: mbairyone@gmail.com
 Elapsed Time: 2.65s


Deployed Source
┌─────────┬────────────────────────────┬─────────────┬───────────────────────────────────────────────────────────┐
│ State   │ Name                       │ Type        │ Path                                                      │
├─────────┼────────────────────────────┼─────────────┼───────────────────────────────────────────────────────────┤
│ Changed │ AccountContactQueryTrigger │ ApexTrigger │ force-app/main/default/triggers/Realtime                  │
│         │                            │             │ Scenarios/Day01/AccountContactQueryTrigger.trigger        │
│ Changed │ AccountContactQueryTrigger │ ApexTrigger │ force-app/main/default/triggers/Realtime Scenarios/Day01/ │
│         │                            │             │ AccountContactQueryTrigger.trigger-meta.xml               │
└─────────┴────────────────────────────┴─────────────┴───────────────────────────────────────────────────────────┘

      */