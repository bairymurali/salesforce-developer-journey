
trigger AccountContactUpdateTrigger on Account (after update) {

    AccountContactUpdateHandler.updateContactDescriptions(
        Trigger.new,
        Trigger.oldMap
    );

}

/**
 * 
 * Deploy
 * 
 * sf project deploy start \
  --source-dir force-app/main/default/triggers/Realtime\ Scenarios/Day03-Map-Based-Relationship/AccountContactUpdateTrigger.trigger \
  --target-org ApexPracticeOrg
 ›   Warning: @salesforce/cli update available from 2.77.6 to 2.161.16.

 ─────────────── Deploying Metadata ───────────────

 Deploying v62.0 metadata to mbairyone@gmail.com using the v68.0 SOAP API.

 ✔ Preparing 510ms
 ◯ Waiting for the org to respond - Skipped
 ✔ Deploying Metadata 413ms
   ▸ Components: 1/1 (100%)
 ◯ Running Tests - Skipped
 ◯ Updating Source Tracking - Skipped
 ✔ Done 0ms

 Status: Succeeded
 Deploy ID: 0AfgK00000dZ3fiSAC
 Target Org: mbairyone@gmail.com
 Elapsed Time: 987ms


Deployed Source
┌───────────┬─────────────────────────────┬─────────────┬────────────────────────────────────────────────────────┐
│ State     │ Name                        │ Type        │ Path                                                   │
├───────────┼─────────────────────────────┼─────────────┼────────────────────────────────────────────────────────┤
│ Unchanged │ AccountContactUpdateTrigger │ ApexTrigger │ force-app/main/default/triggers/Realtime               │
│           │                             │             │ Scenarios/Day03-Map-Based-Relationship/AccountContactU │
│           │                             │             │ pdateTrigger.trigger                                   │
│ Unchanged │ AccountContactUpdateTrigger │ ApexTrigger │ force-app/main/default/triggers/Realtime               │
│           │                             │             │ Scenarios/Day03-Map-Based-Relationship/AccountContactU │
│           │                             │             │ pdateTrigger.trigger-meta.xml                          │
└───────────┴─────────────────────────────┴─────────────┴────────────────────────────────────────────────────────┘

 */